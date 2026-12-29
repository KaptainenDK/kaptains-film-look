#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "$(dirname "$0")"
mc='/Library/Application Support/Adobe/Common/Plug-ins/7.0/MediaCore'
pkg="$PWD/Support/FilmLook.pkg"
check(){
 if pgrep -f '/MacOS/(Adobe Premiere Pro|After Effects|Adobe Media Encoder|aerender)' >/dev/null; then echo 'Quit Premiere, After Effects and Media Encoder first.'; exit 1; fi
 shasum -a 256 -c Support/checksums
 for n in KaptainsFilmLook KaptainsFilmLook04; do
  path="$mc/$n.plugin"
  [[ ! -L "$path" ]] || exit 1
  if [[ -e "$path" ]]; then
   id=$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$path/Contents/Info.plist")
   v=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$path/Contents/Info.plist")
   [[ "$id" == "dk.kaptainen.$n" ]] || exit 1
   case "$n:$v" in KaptainsFilmLook:0.1.0|KaptainsFilmLook:0.1.27|KaptainsFilmLook:0.1.28|KaptainsFilmLook04:0.4.0) ;; *) echo "Unexpected version $v. Stopping.";exit 1;; esac
  fi
 done
}
check
echo 'Install Kaptains Film Look 0.4 for all users. Enter your Mac password if prompted.'
sudo -v
check
base="$HOME/Documents/_to_delete/$(date +%F)"
mkdir -p "$base"
folder=$(mktemp -d "$base/KFL-upgrade.XXXXXX")
echo "Backup: $folder"
moved=()
started=0
rollback(){
 status=$?
 trap - EXIT
 set +e
 if [[ $started == 1 ]]; then
  mkdir "$folder/incomplete"
  for n in KaptainsFilmLook KaptainsFilmLook04; do
   if [[ -d "$mc/$n.plugin" ]]; then sudo /bin/mv -n "$mc/$n.plugin" "$folder/incomplete/"; fi
  done
 fi
 for n in "${moved[@]:-}"; do
  if [[ -n "$n" && ! -e "$mc/$n.plugin" ]]; then sudo /bin/mv -n "$folder/$n.plugin" "$mc/"; fi
 done
 echo "Installation failed. Check $folder and MediaCore."
 exit "$status"
}
trap rollback EXIT
for n in KaptainsFilmLook KaptainsFilmLook04; do
 if [[ -d "$mc/$n.plugin" ]]; then
  sudo /bin/mv -n "$mc/$n.plugin" "$folder/"
  moved+=("$n")
 fi
done
started=1
sudo /usr/sbin/installer -pkg "$pkg" -target /
for n in KaptainsFilmLook KaptainsFilmLook04; do
 codesign --verify --strict --deep "$mc/$n.plugin"
done
(cd "$mc" && shasum -a 256 -c "${pkg%/*}/installed")
trap - EXIT
echo 'Installed. Select Kaptains Film Look 0.4 for new clips.'
