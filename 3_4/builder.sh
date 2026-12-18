#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
    printf '%s\n' 'Usage: ./builder.sh <github-repo> <dockerhub-repo>' >&2
    exit 1
fi

github_repo="$1"
dockerhub_repo="$2"

work_dir=$(mktemp -d)
trap 'rm -rf -- "$work_dir"' EXIT

cd "$work_dir"
git clone "https://github.com/$github_repo.git" source
docker build -t "$dockerhub_repo" source
printf '%s\n' "$DOCKER_PWD" | docker login --username "$DOCKER_USER" --password-stdin
docker push "$dockerhub_repo"
