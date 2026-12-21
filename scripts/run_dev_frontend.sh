#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd $SCRIPT_DIR

# import environment variables from .env file
export $(grep -v '^#' .env | xargs)

set -e

export STORAGE_DIR=/Users/jasavage/.config/anything-llm/storage
export DATABASE_URL="file:$STORAGE_DIR/anythingllm.db"

yarn dev:frontend
