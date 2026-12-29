#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail
main=$1
legacy=$2
cd "$(dirname "$0")"
work=$(mktemp -d /private/tmp/KFL04.XXXXXX)
root="$work/payload"
out="${KF_PACKAGE_DIR:-$PWD/../../Local/Release}/KaptainsFilmLook-0.4.0-mac-arm64"
[[ ! -e "$out" ]] || exit 1
mkdir -p "$root" "$out/Support"
for src in "$main" "$legacy";do
 ditto --noextattr --noqtn --norsrc "$src" "$root/$(basename "$src")"
done
chmod -R a+rX "$root"
for name in KaptainsFilmLook KaptainsFilmLook04; do
 codesign --verify --deep --strict "$root/$name.plugin"
 (cd "$root"; shasum -a 256 "$name.plugin/Contents/MacOS/$name" "$name.plugin/Contents/Resources/$name.rsrc") >>"$out/Support/installed"
done
pkgbuild --analyze --root "$root" "$work/components.plist"
for i in 0 1; do
 /usr/libexec/PlistBuddy -c "Add :$i:BundleIsRelocatable bool false" "$work/components.plist"
done
pkgbuild --root "$root" --component-plist "$work/components.plist" --install-location '/Library/Application Support/Adobe/Common/Plug-ins/7.0/MediaCore' --identifier dk.kaptainen.KaptainsFilmLook04.pkg --version 0.4.0.33 --scripts Installer/Scripts "$out/Support/FilmLook.pkg"
pkgutil --expand-full "$out/Support/FilmLook.pkg" "$work/check"
diff -r "$root" "$work/check/Payload"
cp Installer/Install.command "$out/Install Kaptains Film Look.command"
cp Installer/Uninstall*.command ../../LICENSE* "$out/"
cp Installer/welcome.txt "$out/READ ME.txt"
(cd "$out"; shasum -a 256 Support/FilmLook.pkg Support/installed >Support/checksums)
echo "$work"
