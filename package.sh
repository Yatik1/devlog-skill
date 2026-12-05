#!/usr/bin/env bash
# Build devlog.zip for uploading to claude.ai (Settings → Capabilities → Skills).
set -euo pipefail
cd "$(dirname "$0")/skills"
rm -f ../devlog.zip
zip -rq ../devlog.zip devlog -x '*.DS_Store'
echo "Built $(cd .. && pwd)/devlog.zip"
