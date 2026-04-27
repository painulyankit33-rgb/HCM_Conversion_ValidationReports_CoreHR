SELECT DISTINCT
		--(select distinct PAPF.PERSON_NUMBER from PER_ALL_PEOPLE_F PAPF where paam.person_id = papf.person_id
		--  AND TRUNC(SYSDATE) BETWEEN PAPF.EFFECTIVE_START_DATE AND PAPF.EFFECTIVE_END_DATE ) as "PERSONNUMBER"
				--,TO_CHAR(PAAM.EFFECTIVE_START_DATE,'YYYY/MM/DD') "PAAMEFFECTIVESTARTDATE"
	--	,''					                            "ASSIGNWORKMEASUREID"
	--	,''              								 "ACTIONCODE"
	--	,'' 				            				 "REASONCODE"		
    paam.assignment_number                           "ASSIGNMENTNUMBER",
    pawm.unit                                        "UNIT",
    to_char(pawm.effective_start_date, 'YYYY/MM/DD') "EFFECTIVESTARTDATE",
    pawm.value                                       "VALUE",
    paam.action_code                                 "ACTIONCODE",
    paam.reason_code                                 "REASONCODE",
    pawm.calculate_workmeasure_flag                  "CALCULATEWORKMEASUREFLAG",
    pawm.assign_work_measure_id                      "ASSIGNWORKMEASUREID",
    h.source_system_owner                            "SOURCESYSTEMOWNER",
    h.source_system_id                               "SOURCESYSTEMID",
    pawm.created_by,
    to_char(pawm.creation_date, 'YYYY/MM/DD')        creation_date,
    pawm.last_updated_by,
    to_char(pawm.last_update_date, 'YYYY/MM/DD')     last_update_date
FROM
    per_all_assignments_m      paam,
    per_assign_work_measures_f pawm,
    hrc_integration_key_map    h
		/*(SELECT NAME, ORGANIZATION_ID 
			FROM HR_ORGANIZATION_UNITS_F_TL 
			WHERE SYSDATE BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE)  
										HOUFT_DEPT,

		(SELECT NAME, ORGANIZATION_ID 
			FROM HR_ORGANIZATION_UNITS_F_TL 
			WHERE SYSDATE BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE)  
										HOUFT_BU,
		
	
		PER_PERSON_TYPES_TL 				PPTT */

WHERE
        1 = 1
    AND paam.assignment_id = pawm.assignment_id (+)
--AND 	PAAM.ASSIGNMENT_TYPE IN('E','C')
--AND     PAAM.PRIMARY_FLAG = 'Y'
--AND 	TRUNC(SYSDATE) BETWEEN PAPF.EFFECTIVE_START_DATE AND PAPF.EFFECTIVE_END_DATE
--AND PAAM.EFFECTIVE_START_DATE BETWEEN PAWM.EFFECTIVE_START_DATE (+) AND PAWM.EFFECTIVE_END_DATE (+)
    AND pawm.effective_start_date (+) BETWEEN paam.effective_start_date AND paam.effective_end_date
    AND trunc(sysdate) BETWEEN pawm.effective_start_date AND pawm.effective_end_date 
---AND     PAWM.EFFECTIVE_START_DATE = (SELECT MAX(A1.EFFECTIVE_START_DATE) FROM PER_ASSIGN_WORK_MEASURES_F  A1 WHERE PAWM.ASSIGNMENT_ID = A1.ASSIGNMENT_ID)  --Commented by Udit
    AND pawm.effective_start_date = (
        SELECT
            MAX(a1.effective_start_date)
        FROM
            per_assign_work_measures_f a1
        WHERE
                pawm.assignment_id = a1.assignment_id
            AND pawm.unit = a1.unit
    ) 
 

--AND 	TRUNC(SYSDATE) BETWEEN PAWM.EFFECTIVE_START_DATE AND PAWM.EFFECTIVE_END_DATE
--AND 	TRUNC(SYSDATE) BETWEEN PAAM.EFFECTIVE_START_DATE AND PAAM.EFFECTIVE_END_DATE
    AND pawm.assign_work_measure_id = h.surrogate_id (+)
    AND trunc(from_tz(TO_TIMESTAMP(pawm.last_update_date), dbtimezone) AT TIME ZONE 'AMERICA/NEW_YORK') = nvl(:p_lst_up_dte,
                                                                                                              trunc(from_tz(TO_TIMESTAMP
                                                                                                              (pawm.last_update_date)
                                                                                                              , dbtimezone) AT TIME ZONE
                                                                                                              'AMERICA/NEW_YORK'))
    AND pawm.last_updated_by = nvl(:p_lst_up_by, pawm.last_updated_by) 

/*AND 	PAAM.ORGANIZATION_ID  = HOUFT_DEPT.ORGANIZATION_ID(+)
AND 	PAAM.BUSINESS_UNIT_ID = HOUFT_BU.ORGANIZATION_ID(+)
AND		PAAM.PERSON_TYPE_ID   = PPTT.PERSON_TYPE_ID(+)

----PARAMETERS------------------------
AND	    (HOUFT_BU.NAME IN (:P_BUSINESS_UNIT) OR COALESCE(:P_BUSINESS_UNIT,'ALL')='ALL')
AND     (HOUFT_DEPT.NAME IN (:P_DEPARTMENT) OR COALESCE (:P_DEPARTMENT ,'ALL') = 'ALL') 
AND     (PPTT.USER_PERSON_TYPE  IN (:P_PERSON_TYPE) OR COALESCE(:P_PERSON_TYPE,'ALL')='ALL')  
AND 	TRUNC(FROM_TZ(TO_TIMESTAMP(PAAM.LAST_UPDATE_DATE), DBTIMEZONE) AT TIME ZONE 'AMERICA/NEW_YORK') 
= NVL(:P_LST_UP_DTE,TRUNC(FROM_TZ(TO_TIMESTAMP(PAAM.LAST_UPDATE_DATE), DBTIMEZONE) AT TIME ZONE 'AMERICA/NEW_YORK'))
AND       PAAM.LAST_UPDATED_BY = NVL(:P_LST_UP_BY, PAAM.LAST_UPDATED_BY) */

--ORDER BY  "PERSONNUMBER","EFFECTIVESTARTDATE"

/* 		AND TRUNC(PAWM.EFFECTIVE_START_DATE)= nvl(:P_EFF_ST_DT,TRUNC(PAWM.EFFECTIVE_START_DATE))

		AND H.SOURCE_SYSTEM_OWNER = nvl(:P_SSO,H.SOURCE_SYSTEM_OWNER)
		
		AND H.SOURCE_SYSTEM_ID = nvl(:P_SSID,H.SOURCE_SYSTEM_ID)
		
		AND PAAM.REASON_CODE = nvl(:P_REASONCODE,PAAM.REASON_CODE) */

ORDER BY
    "ASSIGNMENTNUMBER",
    "EFFECTIVESTARTDATE"