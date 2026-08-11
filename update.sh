#!/usr/bin/bash
SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
export PROJECT_ROOT=$(readlink -f "${SCRIPT_DIR}")
UPDATE_GAWK=$(readlink -f $PROJECT_ROOT/update.gawk)
OUTPUT_FILE=$PROJECT_ROOT/_end_camerasettings.xml

cd ~/.local/share/Steam/steamapps/common/X4\ Foundations/

$UPDATE_GAWK \
    ./unpacked/libraries/camerasettings.xml \
    ./extensions/ego_dlc_boron/ext_03.dat \
    ./extensions/ego_dlc_mini_01/ext_03.dat \
    ./extensions/ego_dlc_mini_02/ext_03.dat \
    ./extensions/ego_dlc_pirate/ext_03.dat \
    ./extensions/ego_dlc_split/ext_03.dat \
    ./extensions/ego_dlc_terran/ext_03.dat \
    ./extensions/ego_dlc_timelines/ext_03.dat \
    > $OUTPUT_FILE

printf '</diff>\n' >> $OUTPUT_FILE

cd $PROJECT_ROOT

cat _start_camerasettings.xml _end_camerasettings.xml > $PROJECT_ROOT/fixed_follow_camera/libraries/camerasettings.xml


