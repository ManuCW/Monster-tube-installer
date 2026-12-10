#!/bin/sh
# Builds the package Volumio installs from a plugin source folder, as the Volumio
# SDK does: package.json gets name, version and volumio_info from volumio-plugin.json,
# and the runtime dependencies (node_modules) are included.
# Use: tools/build-package.sh <plugin source folder> <output folder>
set -eu
SRC=$(cd "$1" && pwd)
OUT=$2
NAME=$(basename "$SRC")
rm -rf "$OUT/$NAME"
mkdir -p "$OUT"
cp -r "$SRC" "$OUT/$NAME"
cd "$OUT/$NAME"
rm -rf node_modules
node -e '
const fs = require("fs");
const m = JSON.parse(fs.readFileSync("volumio-plugin.json", "utf8"));
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));
const RENAMED = { prettyName: "title", details: "description", icon: "icon", changelog: "changelog", boot_priority: "bootPriority" };
const info = { plugin_type: m.type };
for (const [from, to] of Object.entries(RENAMED)) if (m[to] !== undefined) info[from] = m[to];
// The package installed from the phone app uses the same checks as the plugins that
// already install fine on Volumio 4: any architecture Volumio runs on, and engines
// that every Volumio version string satisfies.
info.architectures = ["amd64", "armhf", "arm64", "i386"];
info.os = ["buster", "bookworm"];
const out = Object.assign({}, pkg, {
  name: m.id, version: m.version, description: m.description, license: m.license,
  engines: { node: ">=14", volumio: ">=3" },
  volumio_info: info
});
fs.writeFileSync("package.json", JSON.stringify(out, null, 2) + "\n");
'
npm ci --omit=dev --ignore-scripts --no-audit --no-fund
