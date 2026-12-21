#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd $SCRIPT_DIR

set -e

. ./setup_storage_env.sh
pushd server

# Migrate and prepare the database
# yarn && npx prisma generate --schema=./prisma/schema.prisma
# npx prisma migrate deploy --schema=./prisma/schema.prisma

NODE_ENV=production node index.js
