#!/bin/sh

echo "Settign up fonts..."

./install-fonts.sh

echo "Starting video builds..."

if [ "$#" -ge 2 ]; then
    exit 1
fi

if [ "$#" -eq 1 ]; then #we are building a single video
    if [ ! -d "$1" ]; then
	exit 1
    fi
    cd $1
    ./buildall.sh
    cd ..
    exit 0
fi

VIDEOS=$(find . -maxdepth 1\
	      \( -path ./fonts -o -path ./.git -o -path ./common \) \
	      -prune -o -type d  ! -name . -print)

echo "The following videos will be built:"
echo $VIDEOS

for fn in $VIDEOS;do
    if [ ! -d $fn ]; then
	exit 1
    fi
    cd $fn
    ./buildall.sh
    cd ..
done
exit 0
