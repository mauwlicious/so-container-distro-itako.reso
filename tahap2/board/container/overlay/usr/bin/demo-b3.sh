#!/bin/sh
echo "=== Proses host (PID 1) ==="
test_devinfo 1

B=/tmp/bg
rm -rf "$B"
mkdir -p "$B"
cp -a /opt/bundle/rootfs "$B/rootfs"
cd "$B" && runc spec
sed -i 's/"terminal": true/"terminal": false/; s/"sh"/"sleep", "600"/' config.json

runc run -d bg < /dev/null > /dev/null 2>&1
PID=$(runc state bg | grep '"pid"' | tr -dc '0-9')
echo "=== Proses di dalam container (PID host = $PID) ==="
test_devinfo "$PID"

runc kill bg KILL
sleep 1
runc delete bg
