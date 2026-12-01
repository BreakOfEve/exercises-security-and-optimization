#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <github-repository> <dockerhub-repository>"
    exit 1
fi

github_repo="$1"
dockerhub_repo="$2"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

git clone "https://github.com/$github_repo.git" "$tmp_dir"

docker build -t "$dockerhub_repo" "$tmp_dir"

printf '%s\n' "$DOCKER_PWD" |
    docker login -u "$DOCKER_USER" --password-stdin

docker push "$dockerhub_repo"
