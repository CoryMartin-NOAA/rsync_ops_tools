#!/usr/bin/env bash
# Rsync BUFR tank directories (bNNN, e.g. b000, b255) from dcom to Ursa.
#
# Usage: sync_dcom_bufr.sh [DATE_GLOB] [DEST]
#   DATE_GLOB  optional, e.g. 20261215 or '202612*'  (default: every YYYYMMDD dir)
#   DEST       default: Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/dcom/
#
# Result on DEST: YYYYMMDD/bNNN/...   (everything inside each bNNN is copied)
# Nothing is ever deleted on the remote side (no --delete).

set -euo pipefail

SRC=${SRC:-/lfs/h1/ops/prod/dcom/}
D8='[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
DATES=${1:-$D8}
DEST=${2:-Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/dcom/}

# Never wait for a password (cron / batch job); fail instead.
export RSYNC_RSH=${RSYNC_RSH:-"ssh -o BatchMode=yes"}

# Filters are anchored at SRC. Only YYYYMMDD dirs and their b### subdirs are
# entered; everything else in dcom (and in each day) is skipped.
# the --delete ensures that ursa disk does not fill up too much
rsync -av --delete --prune-empty-dirs \
  --include="/${DATES}/" \
  --include="/${DATES}/b[0-9][0-9][0-9]/" \
  --include="/${DATES}/b[0-9][0-9][0-9]/**" \
  --exclude='*' \
  "${SRC}" "${DEST}"
