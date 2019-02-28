#!/bin/bash

# Script to enter a Guix container which has all
# necessary packages to build the videos plus some
# convenient ones.

NECESSARY="paps make imagemagick guile ffmpeg inkscape"
USEFUL="coreutils which less grep findutils git fontconfig"
NICE_TO_HAVE="emacs vim"

PACKAGES="$NECESSARY $USEFUL $NICE_TO_HAVE"

echo "Entering a Guix container to work with the videos."
echo "Available packages in the container: $PACKAGES"
guix environment -C --ad-hoc $PACKAGES

