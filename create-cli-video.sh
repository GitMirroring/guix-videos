#! /bin/sh

#TODO: check order of variables, check that video name exists, check that locale is right, check that scriptFile exists, check that directories exist, 

errors()
{
	numberOfArgs=$1
	if [ $numberOfArgs -ne 4 ]
	then 
		usage
		exit 1
	fi
}

usage()
{
	echo "You need to pass arguments in the following order: video name, locale, session filename and number of video to create."
	echo "Example ./createCliVideo.sh  1-installationScript en_US firstCli 1" 
}

#variables
videoName=$1
locale=$2
sessionFile=$3
videoNumber=$4
sessionDirectory="${videoName}/${locale}/sessions/${sessionFile}"
outDirectory="${videoName}/${locale}/out/"

errors $#
rm -rf $outDirectory
mkdir $outDirectory
guile -e main -s ./screen $sessionDirectory $outDirectory
BACK_PID=$!
wait $BACK_PID
make videoCli VIDEO=${videoName} LOCALE_LANG=${locale} NUMBER=${videoNumber}
exit 0
