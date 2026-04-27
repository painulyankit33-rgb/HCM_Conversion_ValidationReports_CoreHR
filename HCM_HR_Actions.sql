SELECT
    a.action_code                                                                                   "ActionCode",
    a.action_name                                                                                   "ActionName",
    a.action_type_code                                                                              "ActionTypeCode",
    ty.meaning                                                                                      "TypeName",
    to_char(a.start_date, 'mm/dd/yyyy')                                                             "StartDate",
    to_char(a.end_date, 'mm/dd/yyyy')                                                               "EndDate",
    trunc(from_tz(TO_TIMESTAMP(a.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    a.last_updated_by
FROM
    per_actions_vl      a,
    per_action_types_vl ty
WHERE
        trunc(from_tz(TO_TIMESTAMP(a.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                              trunc(from_tz(TO_TIMESTAMP
                                                                                                              (a.last_update_date), dbtimezone
                                                                                                              ) AT TIME ZONE 'America/Los_Angeles'
                                                                                                              ))
    AND a.action_type_id = ty.action_type_id
    AND a.last_updated_by = nvl(:p_updby, a.last_updated_by)