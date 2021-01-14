#!/bin/bash
export OUTER_UID=$UID
docker build --compress -t manjarolinux/chrootbuild-unstable .
