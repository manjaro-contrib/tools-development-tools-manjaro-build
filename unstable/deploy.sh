#!/bin/bash
DOCKER_USER=philmmjr
DOCKER_ORGANIZATION=manjarolinux
DOCKER_IMAGE=build-unstable

# deploy to docker hub
docker login -u ${DOCKER_USER}
docker push ${DOCKER_ORGANIZATION}/${DOCKER_IMAGE}
