#!/usr/bin/env bash
# Rsync only gdas.t??z.cnvstat files, keeping the directory tree from v16.3 down.
#
# Usage: sync_cnvstat.sh [DEST] [DATE_GLOB]
#   DEST       default: Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/usky_sondes/gdas/
#   DATE_GLOB  optional, e.g. 20261214 or '202612*'   (default: all dates)
#
# Result on DEST: v16.3/gdas.YYYYMMDD/HH/atmos/gdas.tHHz.cnvstat

set -euo pipefail

SRC_BASE=${SRC_BASE:-/lfs/h1/ops/prod/com/gfs}   # parent of the version dir
VER=${VER:-v16.3}

DEST=${1:-Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/usky_sondes/gdas/}
DATES=${2:-*}

# Never sit waiting for a password inside a batch job; fail instead.
export RSYNC_RSH=${RSYNC_RSH:-"ssh -o BatchMode=yes"}

# No trailing slash on the source, so rsync creates DEST/v16.3/...
# Filters are anchored at the transfer root (SRC_BASE). Only the needed
# directories are included, so rsync never descends into gfs.*, enkfgdas.*, etc.
rsync -av --prune-empty-dirs \
  --include="/${VER}/" \
  --include="/${VER}/gdas.${DATES}/" \
  --include="/${VER}/gdas.${DATES}/??/" \
  --include="/${VER}/gdas.${DATES}/??/atmos/" \
  --include="/${VER}/gdas.${DATES}/??/atmos/gdas.t??z.cnvstat" \
  --exclude='*' \
  "${SRC_BASE}/${VER}" "${DEST}"
