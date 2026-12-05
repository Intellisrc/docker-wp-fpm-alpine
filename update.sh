#!/bin/bash
set -e
ver=$(grep "FROM" ./Dockerfile | awk -F':' '{ print $2 }')
if [[ $ver == "" ]]; then
	echo "Version not found"
	exit 1
fi
echo "VERSION: $ver"
# Push with `docker push` rather than `buildx --push`: with the default builder,
# --push adds a registry digest lookup after the push, which is subject to the
# Docker Hub pull rate limit and fails with "toomanyrequests" when it is empty.
docker buildx build --load -t intellisrc/wp-fpm-alpine:$ver .
docker push intellisrc/wp-fpm-alpine:$ver
echo "Updated: intellisrc/wp-fpm-alpine:$ver"
