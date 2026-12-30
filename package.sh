#!/bin/sh
# sh package.sh <version>: builds the add-in and makes the zip for the OpenMPC catalog in dist/.
# MPC_VST = a checkout of open-mpc/mpc-vst-plugins.
set -e
cd "$(dirname "$0")"
V=${1:?version}; : "${MPC_VST:?a checkout of open-mpc/mpc-vst-plugins}"
grep -q "^ADDIN_VERSION=$V\$" addin.manifest || { echo "error: addin.manifest has another version than $V" >&2; exit 1; }
sh build.sh arm64
rm -rf dist package; mkdir package
cp addin.manifest LICENSE remove.sh web/* build/arm64/live-web-e16.so package/
# the log page compares the files on the MPC with these
sum() { echo "$(sha256sum "$1" | cut -d' ' -f1) $2"; }
{
    echo "$V"
    for f in live-web-e16.so $(cd web && ls); do sum "package/$f" "/data/mpc-addins/e16layout/$f"; done
} > package/build.txt
python3 "$MPC_VST/tools/release_addin.py" --dir package --version "$V" --repo JoeKays/mpc-live-web-e16 --license MIT -o dist \
    --depends "live-web-server>=0.2.0" \
    --about "The layout editor for the OXI E16 on the MPC, in a browser. No password; closed for the network until you allow it on the MPC." \
    --requires "An MPC with 64-bit software (Gen2); tested on the MPC Live III with MPC OS 3.11. The scripts of JoeKays/mpc-oxi-e16 use what it saves"
python3 "$MPC_VST/tools/catalog_check.py" dist/*.zip --catalog --expect-id e16layout --expect-repo JoeKays/mpc-live-web-e16
