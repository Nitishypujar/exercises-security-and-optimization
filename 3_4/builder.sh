#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO=$1
DOCKER_IMAGE=$2
REPO_DIR=$(basename "$GITHUB_REPO")

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

git clone "https://github.com/$GITHUB_REPO.git" "$REPO_DIR"
cd "$REPO_DIR"
docker build -t "$DOCKER_IMAGE" .
docker push "$DOCKER_IMAGE"
cd ..
rm -rf "$REPO_DIR"