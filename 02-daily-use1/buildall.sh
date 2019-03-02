#!/bin/sh

# Script to build all video steps (CLI and non-CLI)
# and glue them together to the final video.

cd ..
./create-cli-video.sh 02-daily-use1 en_US firstCli 1
./create-cli-video.sh 02-daily-use1 en_US secondCli 2
make videoNoCli VIDEO=02-daily-use1 LOCALE_LANG=en_US NUMBER=1
make videoNoCli VIDEO=02-daily-use1 LOCALE_LANG=en_US NUMBER=2
make videoNoCli VIDEO=02-daily-use1 LOCALE_LANG=en_US NUMBER=3
make finalVideo VIDEO=02-daily-use1 LOCALE_LANG=en_US
