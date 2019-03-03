#!/bin/sh

# Script to build all video steps (CLI and non-CLI)
# and glue them together to the final video.

cd ..
./create-cli-video.sh 04-packaging1 en_US firstCli 1
make videoNoCli VIDEO=04-packaging1 LOCALE_LANG=en_US NUMBER=1
make videoNoCli VIDEO=04-packaging1 LOCALE_LANG=en_US NUMBER=2
make finalVideo VIDEO=04-packaging1 LOCALE_LANG=en_US
