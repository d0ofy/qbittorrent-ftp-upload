#!/bin/bash

#############################################################################
#                             qbittorrent-lftp                              #
#                               Coder: d0ofy                                #
#############################################################################
#                      * Requires qbittorrent & lftp *                      #
#############################################################################
# Changelog
# v1 - Hardcoded remote folders

#!/bin/bash
torrentid=$1
torrentname=$2
torrentpath=$3
torrentcategory=$4
torrentsavepath=$5
torrentinfohash=$6

# Changelog
# v1
# v2 added more categories
# Copy the downloaded material to the correct category

curl -XPOST http://127.0.0.1:2468/api/webhook?apikey=xxxxxxxxxxxxxxxx -d "infoHash="$6"" -d "includeSingleEpisodes=true"

if [ "$4" = "iSO/LINUX" ] ; then
        /usr/bin/lftp -u <user>,<password> ftp://xxx.xxx.xxx.xxx:21 -e "mirror -R "$5"/"$2" "/\!Today_LINUX/"; bye" 2>&1
fi

fi