SELECT
    to_char(dep.effective_start_date, 'yyyy/mm/dd')                                                   "EffectiveStartDate",
    to_char(dep.effective_end_date, 'yyyy/mm/dd')                                                     "EffectiveEndDate",
    fss.set_code                                                                                      "SetCode",
    dep.name                                                                                          "Name",
    trunc(from_tz(TO_TIMESTAMP(dep.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    dep.last_updated_by
FROM
    per_departments dep,
    fnd_setid_sets  fss
WHERE
        dep.set_id = fss.set_id
    AND trunc(from_tz(TO_TIMESTAMP(dep.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (dep.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND dep.last_updated_by = nvl(:p_updby, dep.last_updated_by)