SELECT
    action_reason_code                                                                              "ActionReasonCode",
    action_reason                                                                                   "ActionReason",
    to_char(start_date, 'mm/dd/yyyy')                                                               "StartDate",
    to_char(end_date, 'mm/dd/yyyy')                                                                 "EndDate",
    trunc(from_tz(TO_TIMESTAMP(a.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    a.last_updated_by
FROM
    per_action_reasons_vl a
WHERE
        trunc(from_tz(TO_TIMESTAMP(a.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                              trunc(from_tz(TO_TIMESTAMP
                                                                                                              (a.last_update_date), dbtimezone
                                                                                                              ) AT TIME ZONE 'America/Los_Angeles'
                                                                                                              ))
    AND a.last_updated_by = nvl(:p_updby, a.last_updated_by)