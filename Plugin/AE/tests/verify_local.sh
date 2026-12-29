#!/bin/bash
# Local Apple silicon verification. No installation, signing service or uploads.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${KF_SDK_ROOT:?Set KF_SDK_ROOT to the Adobe SDK directory}"
export SDK="$KF_SDK_ROOT/unpacked/AfterEffectsSDK/Examples"
export KF_BUILD_DIR=$(mktemp -d /private/tmp/kfl04-check.XXXXXX)
b="$KF_BUILD_DIR"
export TMPDIR="$b/"
echo "Test files in $b"
unset KF_APP_IDENTITY KF_INSTALLER_IDENTITY KFL_EXERCISE KFL_STOCK
sh build_ae.sh
incs=(-std=c++17 -I. -I"$SDK/Headers" -I"$SDK/Util" -I"$SDK/Headers/SP" -I"$SDK/Resources")
clang++ -O1 -DMAC_ENV "${incs[@]}" tests/mock_host_test.cpp "$SDK/Util/AEGP_SuiteHandler.cpp" "$SDK/Util/MissingSuiteError.cpp" -framework CoreFoundation -o "$b/mock"
"$b/mock"
sh tests/run_gpu_kernel_test.sh
clang++ -O2 "${incs[@]}" tests/binary_host.cpp -o "$b/host"
for mode in normal profiles;do
 if [[ "$mode" == profiles ]]; then export KFL_EXERCISE=1; fi
 "${PYTHON:-python3}" -B tests/check_binary.py "$b/host" "$b/KaptainsFilmLook04.plugin/Contents/MacOS/KaptainsFilmLook04" gpu
done
clang++ -O2 -std=c++17 -fobjc-arc -I. tests/metal_bench.mm "$b"/obj/*.o -framework Cocoa -framework Metal -framework CoreFoundation -o "$b/bench"
KFL_QUEUE_CHECK=1 KFL_CHECK_PITCH=1 "$b/bench" 3840 2160 8
KFL_TIMES=1 KFL_STOCK=1 "$b/bench" 3840 2160 150 > "$b/stock.log" 2> "$b/frames.log"
