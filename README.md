# rsync_ops_tools

## crontab as of 2026-12-15 on dogwood

```
45 2,8,14,20 * * * cd $HOME && /opt/pbs/bin/qsub transfer_cnvstat.sh >> $HOME/cnvstat_sync_cron.log 2>&1
45 10,22 * * * cd $HOME && /opt/pbs/bin/qsub run_sync_tanks.sh >> $HOME/tank_sync_cron.log 2>&1
0 3 * * * find $HOME -maxdepth 1 -type f -name '*_xfer*' -mmin +2880 -delete
```
