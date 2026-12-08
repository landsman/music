-- Last.fm answers read methods only for keys whose owner has Pro (error 33).
-- Paused, not unscheduled: re-enable with active := true.
select cron.alter_job(jobid, active := false)
from cron.job
where jobname like 'lastfm\_%';
