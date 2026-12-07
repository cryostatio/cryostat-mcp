#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

echo "📦 Staging artifacts..."
./mvnw --batch-mode --no-transfer-progress -U -Ppublication,snapshots -DskipTests=true -Dspotless.check.skip=true clean deploy

echo "🚀 Releasing..."
./mvnw --batch-mode --no-transfer-progress -N -Prelease,snapshots jreleaser:deploy

echo "🎉 Done!"
