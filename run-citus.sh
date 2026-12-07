#!/usr/bin/env bash
# Start a CITUS tester run (Android only; CITUS has no iOS build). Prebuilt x86_64 APK from this repo's release.
# Usage: bash run-citus.sh [personas]   default: anna,malik,grace,layla (English x3 incl. accessibility, Arabic RTL)
set -euo pipefail
TAG=${CITUS_TAG:-citus-1.0.17}
gh workflow run agent-testers.yml \
  -f android_personas="${1:-anna,malik,grace,layla}" -f ios_personas=none \
  -f app_dir=. -f app_id=com.logistics.fleet \
  -f android_build="curl -fsSL -o citus.apk https://github.com/BrianGigz1/citus-testers/releases/download/$TAG/citus-x86_64.apk" \
  -f apk_path=citus.apk -f brief=briefs/citus.md
sleep 5; gh run list --workflow agent-testers.yml -L 1
