#!/bin/bash
set -eu
mc="/Library/Application Support/Adobe/Common/Plug-ins/7.0/MediaCore"
if pgrep -f '/MacOS/(Adobe Premiere Pro|After Effects|Adobe Media Encoder|aerender)' >/dev/null; then echo 'Quit Adobe video applications first.'; exit 1;fi
for n in KaptainsFilmLook04 KaptainsFilmLook; do
 path="$mc/$n.plugin"
 [[ -d "$path" && ! -L "$path" ]] || exit 1
 id=$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$path/Contents/Info.plist")
 v=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$path/Contents/Info.plist")
 [[ "$id" == "dk.kaptainen.$n" ]] || exit 1
 case "$n:$v" in KaptainsFilmLook:0.1.28|KaptainsFilmLook04:0.4.0) ;; *) exit 1;; esac
done
read -r -p "Archive 0.4 and its 0.1 compatibility renderer? Both will be unavailable. [y/N] " answer
[[ "$answer" == y || "$answer" == Y ]] || exit 0
archive="$HOME/Documents/_to_delete/$(date +%F)"
mkdir -p "$archive"
folder="$(mktemp -d "$archive/KFL04.XXXXXX")"
sudo /bin/mv -n "$mc/KaptainsFilmLook04.plugin" "$mc/KaptainsFilmLook.plugin" "$folder/"
echo "Saved in $folder"
