#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd $SCRIPT_DIR

# import environment variables from .env file
export $(grep -v '^#' .env | xargs)

export STORAGE_DIR=/Users/jasavage/.config/anything-llm/storage
#export DATABASE_URL="file:$STORAGE_DIR/anythingllm.db"
export DATABASE_URL="postgresql://postgres:postgres@127.0.0.1:5432/anythingllm"
