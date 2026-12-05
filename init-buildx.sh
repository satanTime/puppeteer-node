#!/bin/bash

set -e

# https://stuffivelearned.org/doku.php?id=misc:docker_x_compile_crash
# https://github.com/docker/buildx/issues/1170
# Errors were encountered while processing: libc-bin

# Broke Mac Docker Desktop
#docker run --privileged --rm tonistiigi/binfmt --uninstall 'qemu-*' && \
#docker run --privileged --rm tonistiigi/binfmt --install all && \
#docker run --privileged --rm multiarch/qemu-user-static --reset -p yes -c yes && \

docker --context kiri run --privileged --rm \
  tonistiigi/binfmt --install 386,arm,mips64,ppc64le,riscv64,s390x

if docker buildx inspect puppeteer-node >/dev/null 2>&1; then
  docker buildx rm --keep-state puppeteer-node
fi

docker buildx create --use --bootstrap \
  --name puppeteer-node \
  --driver docker-container \
  --driver-opt default-load=true \
  --buildkitd-config ./init-buildx.toml \
  kiri
