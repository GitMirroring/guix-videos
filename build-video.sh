#!/bin/sh

# Script to enter a Guix container which has all
# necessary packages to build the videos plus some
# convenient ones.

PACKAGES="paps make imagemagick guile ffmpeg inkscape coreutils findutils cairo-xcb"

echo "Entering a Guix container to build the videos."
echo "Available packages in the container: $PACKAGES"
guix environment -C --ad-hoc $PACKAGES -- ./helper.sh $1

