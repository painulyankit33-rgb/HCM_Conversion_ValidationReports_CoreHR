SELECT
    to_char(pjf.effective_start_date, 'yyyy/mm/dd')                                                   "EffectiveStartDate",
    to_char(pjf.effective_end_date, 'yyyy/mm/dd')                                                     "EffectiveEndDate",
    job_family_name                                                                                   "JobFamilyName",
    active_status                                                                                     "ActiveStatus",
    job_family_code                                                                                   "JobFamilyCode",
    trunc(from_tz(TO_TIMESTAMP(pjf.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    pjf.last_updated_by
FROM
    per_job_family_f_vl pjf
WHERE
        trunc(from_tz(TO_TIMESTAMP(pjf.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (pjf.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND pjf.last_updated_by = nvl(:p_updby, pjf.last_updated_by)