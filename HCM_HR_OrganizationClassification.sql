SELECT
    to_char(hoc.effective_start_date, 'yyyy/mm/dd')                                                   "EffectiveStartDate",
    to_char(hoc.effective_end_date, 'yyyy/mm/dd')                                                     "EffectiveEndDate",
    pd.name                                                                                           "OrganizationName",
    hoc.classification_code                                                                           "ClassificationCode",
    fss.set_code                                                                                      "SetCode",
    decode(hoc.status, 'A', 'Active', 'I', 'Inactive',
           pd.status)                                                                                 "Status",
    hoi.org_information1                                                                              "CostCenter",
    ffvs.flex_value_set_name                                                                          "CostCenterValueSet",
    trunc(from_tz(TO_TIMESTAMP(hoc.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    hoc.last_updated_by
FROM
    hr_org_unit_classifications_f hoc,
    per_departments               pd,
    fnd_setid_sets                fss,
    hr_organization_information_f hoi,
    fnd_flex_values_vl            ffv,
    fnd_flex_value_sets           ffvs
WHERE
        hoc.organization_id = pd.organization_id
    AND hoc.set_id = fss.set_id
    AND hoi.organization_id = hoc.organization_id
    AND hoi.org_information_context = 'PER_GL_COST_CENTER_INFO'
    AND ffv.flex_value (+) = hoi.org_information1
    AND ffv.flex_value_set_id (+) = ffvs.flex_value_set_id
    AND trunc(from_tz(TO_TIMESTAMP(hoc.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (hoc.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND hoc.last_updated_by = nvl(:p_updby, hoc.last_updated_by)