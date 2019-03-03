#!/bin/sh

# Script to build all video steps (CLI and non-CLI)
# and glue them together to the final video.

cd ..
make videoNoCli VIDEO=03-help LOCALE_LANG=en_US NUMBER=1
make videoNoCli VIDEO=03-help LOCALE_LANG=en_US NUMBER=2
make finalVideo VIDEO=03-help LOCALE_LANG=en_US

