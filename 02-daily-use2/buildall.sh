#!/bin/sh

# Script to build all video steps (CLI and non-CLI)
# and glue them together to the final video.

cd ..
./create-cli-video.sh 02-daily-use2 en_US thirdCli 1
make videoNoCli VIDEO=02-daily-use2  LOCALE_LANG=en_US NUMBER=1
make videoNoCli VIDEO=02-daily-use2  LOCALE_LANG=en_US NUMBER=2
make finalVideo VIDEO=02-daily-use2  LOCALE_LANG=en_US
