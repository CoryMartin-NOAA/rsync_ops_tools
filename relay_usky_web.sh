#!/usr/bin/env bash
# Pull the usky_sondes web directory from Ursa, then push it to emcrzdm.
#
#   Ursa:    Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/usky_sondes/web
#   local:   $STAGE_DIR (kept between runs so both rsyncs only move what changed)
#   emcrzdm: cmartin@emcrzdm.ncep.noaa.gov:/home/www/emc/htdocs/users/cmartin/usky_sondes
#
# Nothing is ever deleted on either end (no --delete).
# Any of the variables below can be overridden from the environment.

set -euo pipefail

SRC=${SRC:-Cory.R.Martin@dtn-ursa.fairmont.rdhpcs.noaa.gov:/scratch4/NCEPDEV/stmp/Cory.R.Martin/usky_sondes/web/}
DEST=${DEST:-cmartin@emcrzdm.ncep.noaa.gov:/home/www/emc/htdocs/users/cmartin/usky_sondes/}
STAGE_DIR=${STAGE_DIR:-$HOME/usky_sondes_web}

# Never wait for a password (e.g. inside cron or a batch job); fail instead.
export RSYNC_RSH=${RSYNC_RSH:-"ssh -o BatchMode=yes"}

mkdir -p "$STAGE_DIR"

echo "$(date -u '+%F %T') UTC  Step 1: Ursa -> $STAGE_DIR"
# Trailing slash on SRC: copy the *contents* of web/ into STAGE_DIR.
rsync -av "$SRC" "$STAGE_DIR/"

echo "$(date -u '+%F %T') UTC  Step 2: $STAGE_DIR -> emcrzdm"
# --chmod makes everything world-readable so the web server can serve it.
rsync -av --chmod=Du=rwx,Dgo=rx,Fu=rw,Fgo=r "$STAGE_DIR/" "$DEST"

echo "$(date -u '+%F %T') UTC  Done"
