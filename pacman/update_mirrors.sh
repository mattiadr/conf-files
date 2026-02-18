#!/bin/bash

rm /etc/pacman.d/mirrorlist.bak 2> /dev/null
mv /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak

reflector --country Italy --country France --country Switzerland --country Germany --protocol https --latest 50 --sort rate --number 20 > /etc/pacman.d/mirrorlist
