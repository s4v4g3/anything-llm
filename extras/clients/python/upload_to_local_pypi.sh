#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd $SCRIPT_DIR
set -e

export $(grep -v '^#' .env | xargs)

source .venv/bin/activate

PACKAGES=(anythingllm_client anythingllm_client_asyncio)

for PACKAGE in "${PACKAGES[@]}"; do
  pushd $PACKAGE
  echo "Building and uploading $PACKAGE to Nexus at $TWINE_REPOSITORY_URL"
  rm -rf dist
  python -m build
  python -m twine upload --repository-url $TWINE_REPOSITORY_URL -u $TWINE_USERNAME -p $TWINE_PASSWORD dist/*
  popd
done
