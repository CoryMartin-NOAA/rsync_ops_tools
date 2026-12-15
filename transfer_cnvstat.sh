#!/bin/bash
#PBS -N cnvstat_xfer
## Join error and output. Log goes to the directory qsub was run from.
#PBS -j oe
#PBS -A GFS-DEV
## Transfers need little memory: 1 vnode, 1 core, 4GB
#PBS -l select=1:ncpus=1:mem=4GB
#PBS -q dev_transfer
#PBS -l walltime=01:00:00

cd "$PBS_O_WORKDIR"

# Copies every gdas.t??z.cnvstat still on disk under v16.3. rsync only sends
# files that are new or changed, so later runs move just the latest cycles.
# To limit it to recent days instead, pass a date glob as the 2nd argument, e.g.
#   ./sync_cnvstat.sh "" "$(date -u +%Y%m%d)"
./sync_cnvstat.sh


# rsync the webpage, will be delayed by 6 hours
./relay_usky_web.sh
