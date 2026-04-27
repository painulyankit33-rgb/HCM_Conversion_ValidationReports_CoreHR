SELECT
    to_char(hoi.effective_start_date, 'yyyy/mm/dd')                                                   "EffectiveStartDate",
    to_char(hoi.effective_end_date, 'yyyy/mm/dd')                                                     "EffectiveEndDate",
    fss.set_code                                                                                      "SetCode",
    pd.name                                                                                           "OrganizationName",
    hoc.classification_code                                                                           "ClassificationCode",
--null "CostCenter(PER_ORGANIZATION_INFORMATION_EFF=Cost Center Information)",
    hoi.org_information1                                                                              "DepartmentGroup(PER_ORGANIZATION_INFORMATION_EFF=Cost Center Information)"
    ,
    hoi.org_information3                                                                              "Magnet Categories(PER_ORGANIZATION_INFORMATION_EFF=Cost Center Information)"
    ,
    hoi.org_information4                                                                              "Magnet Unit Group Name(PER_ORGANIZATION_INFORMATION_EFF=Cost Center Information)"
    ,
--hoi.org_information2 "Inpatient/Outpatient(PER_ORGANIZATION_INFORMATION_EFF=Cost Center Information)",
    trunc(from_tz(TO_TIMESTAMP(hoi.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    hoi.last_updated_by
FROM
    hr_organization_information_f hoi,
    per_departments               pd,
    hr_org_unit_classifications_f hoc,
    fnd_setid_sets                fss
WHERE
        hoi.organization_id = pd.organization_id
    AND pd.organization_id = hoc.organization_id
    AND pd.set_id = fss.set_id
    AND hoi.org_information_context = 'Cost Center Information'-- 'PER_GL_COST_CENTER_INFO'--'Cost Center Information'
    AND pd.effective_start_date BETWEEN hoi.effective_start_date AND hoi.effective_end_date
    AND hoc.effective_start_date BETWEEN hoi.effective_start_date AND hoi.effective_end_date
    AND hoc.classification_code = 'DEPARTMENT'
    AND trunc(from_tz(TO_TIMESTAMP(hoi.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (hoi.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND hoi.last_updated_by = nvl(:p_updby, hoi.last_updated_by)