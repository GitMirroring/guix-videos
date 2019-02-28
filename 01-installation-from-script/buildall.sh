#!/bin/sh

# Script to build all video steps (CLI and non-CLI)
# and glue them together to the final video.

cd ..
./create-cli-video.sh 01-installation-from-script en_US firstCli 1
./create-cli-video.sh 01-installation-from-script en_US secondCli 2
make videoNoCli VIDEO=01-installation-from-script LOCALE_LANG=en_US NUMBER=1
make videoNoCli VIDEO=01-installation-from-script LOCALE_LANG=en_US NUMBER=2
make videoNoCli VIDEO=01-installation-from-script LOCALE_LANG=en_US NUMBER=3
make finalVideo VIDEO=01-installation-from-script LOCALE_LANG=en_US
