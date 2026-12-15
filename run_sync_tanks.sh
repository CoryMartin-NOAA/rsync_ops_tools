#!/bin/bash
#PBS -N tank_xfer
## Join error and output. Log goes to the directory qsub was run from.
#PBS -j oe
#PBS -A GFS-DEV
## Transfers need little memory: 1 vnode, 1 core, 4GB
#PBS -l select=1:ncpus=1:mem=4GB
#PBS -q dev_transfer
#PBS -l walltime=01:00:00

cd "$PBS_O_WORKDIR"

# sync tanks between dcom on wcoss and on ursa
# To limit it to recent days instead, pass a date glob as the 2nd argument, e.g.
#   ./sync_tanks.sh "" "$(date -u +%Y%m%d)"

./sync_tanks.sh

