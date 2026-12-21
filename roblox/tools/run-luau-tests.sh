#!/usr/bin/env bash
# Usage: LUAU=/path/to/luau bash roblox/tools/run-luau-tests.sh   (needs node for the plane data)
set -euo pipefail
cd "$(dirname "$0")"
node gen-test-data.mjs >/dev/null
{ echo 'local Vector3 = require("./mock_vector3")'; cat ../src/shared/Movement.lua; } > _movement_test.lua
"${LUAU:-luau}" test-movement.lua
