SELECT
    to_char(loc.effective_start_date, 'yyyy/mm/dd')                                                   "EffectiveStartDate",
    to_char(loc.effective_end_date, 'yyyy/mm/dd')                                                     "EffectiveEndDate",
    loc.internal_location_code                                                                        "LocationCode",
    fss.set_code                                                                                      "SetCode",
    loc.active_status                                                                                 "ActiveStatus",
    loc.official_language_code                                                                        "OfficialLanguageCode",
    loc.location_name                                                                                 "LocationName",
    loc.description                                                                                   "Description",
    loc.address_line_1                                                                                "AddressLine1",
    loc.address_line_2                                                                                "AddressLine2",
    loc.region_1                                                                                      "Region1",
    loc.country                                                                                       "Country",
    loc.postal_code                                                                                   "PostalCode",
    loc.region_2                                                                                      "Region2",
    loc.town_or_city                                                                                  "TownOrCity",
    trunc(from_tz(TO_TIMESTAMP(loc.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') last_update_date,
    loc.last_updated_by,
    hikm.source_system_owner,
    hikm.source_system_id
FROM
    hr_locations_all_f_vl   loc,
    hrc_integration_key_map hikm,
--PER_LOCATION_SECURED_LIST_V locsec,
    fnd_setid_sets          fss
WHERE
        loc.location_id = hikm.surrogate_id (+)
--and loc.location_id = locsec.location_id
    AND loc.set_id = fss.set_id
    AND ( hikm.source_system_owner IN ( :p_source_system_owner )
          OR coalesce(:p_source_system_owner, 'ALL') = 'ALL' )
    AND trunc(from_tz(TO_TIMESTAMP(loc.last_update_date), dbtimezone) AT TIME ZONE 'America/Los_Angeles') = nvl(:p_upddate,
                                                                                                                trunc(from_tz(TO_TIMESTAMP
                                                                                                                (loc.last_update_date
                                                                                                                ), dbtimezone) AT TIME
                                                                                                                ZONE 'America/Los_Angeles'
                                                                                                                ))
    AND loc.last_updated_by = nvl(:p_updby, loc.last_updated_by)