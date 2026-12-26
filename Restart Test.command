#!/bin/bash
set -eu
cd "$(dirname "$0")/../work"
if [[ "$(sysctl -n kern.bootsessionuuid)" == "$(cat boot.before)" ]]; then
 echo "This Mac has not restarted yet. No page sent."
 exit 0
fi
if [[ -e restart.id ]]; then
 echo "Test already attempted. No duplicate sent."
 cat restart.id
else
 codesign --verify --deep /Library/Printers/hp/laserjet/hplaserjetzjs.bundle
 lpoptions -p HP_LaserJet_P1007 -l | grep '^PageSize/.*\*A4'
 bash check.sh restart
fi
