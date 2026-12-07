#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

echo "📦 Staging artifacts..."
./mvnw --batch-mode --no-transfer-progress -U -Ppublication -DskipTests=true -Dspotless.check.skip=true clean deploy

echo "🚀 Releasing..."
./mvnw --batch-mode --no-transfer-progress -N -Prelease jreleaser:full-release

echo "🎉 Done!"
