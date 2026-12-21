#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd $SCRIPT_DIR

set -e

# Build the frontend
pushd frontend
yarn && yarn build
cp -R dist ../server/public
popd

# Migrate and prepare the database
export STORAGE_DIR=/Users/jasavage/.config/anything-llm/storage
export DATABASE_URL="file:$STORAGE_DIR/anythingllm.db"
pushd server
yarn && npx prisma generate --schema=./prisma/schema.prisma
npx prisma migrate deploy --schema=./prisma/schema.prisma
NODE_ENV=production node index.js &
popd

cd collector
NODE_ENV=production node index.js &
