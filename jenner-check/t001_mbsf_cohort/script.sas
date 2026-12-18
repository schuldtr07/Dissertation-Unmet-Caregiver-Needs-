/** Compiling the dataset for the CMS caregiver dissertation project**/
/** Robert Schuldt**/

data mbsf;
	set mbsf.mbsf_abcd_summary;

		if state_cnty_fips_cd_01 = state_cnty_fips_cd_01 then fips_check = 1;
			else fips_cnty = 0;
	run;

proc freq data = mbsf;
title 'Check on discrepencies in the Jan to Dec Fips code';
title2 'By patient';
table fips_check;
run;

data mbsf_fips;
	set mbsf;
	if STATE_CODE in ('54', '55','56', '57','58','59','60','61','62','63','97','98','99') then delete;

	/*** There is no change amongst the Fips County Code from Jan to December for all patients, so we can just use this. Do not need
	to merge in the SSA to FIPS crosswalk, because we already have it***/
	fips = substr(STATE_CNTY_FIPS_CD_01, 1, 2);
	if fips = 99 then delete;
	fips_state = fipstate(fips);
	fips_cnty = state_cnty_fips_cd_01;
	** Age market **;
	
	if AGE_AT_END_REF_YR >= 65 then age_mark = 1;
		else age_mark = 0;
	 
	**Generating female variable**;
	female = 0;
	if SEX_IDENT_CD = '2' then female = 1;
	if SEX_IDENT_CD = '0' then female = .;
	
	white = 0;
	if rti_race_cd = '1' then white = 1;
	if rti_race_cd = '0' then white = .;

	black = 0;
	if rti_race_cd = '2' then black = 1;
	if rti_race_cd = '0' then black = .;

	hispanic = 0;
	if rti_race_cd = '5' then hispanic = 1;
	if rti_race_cd = '0' then hispanic = .;

	other_race = 0;
	if rti_race_cd = '3' then other_race = 1;
	if rti_race_cd = '4' then other_race = 1;
	if rti_race_cd = '6' then other_race = 1;
	if rti_race_cd = '0' then other_race = .;

	if DUAL_ELGBL_MONS = 12 then dual = 1;
		else dual = 0;
	if 1 <= DUAL_ELGBL_MONS <12 then part_dual = 1;
		else part_dual = 0;

	if BENE_HMO_CVRAGE_TOT_MONS = 0 then ffs= 1;
		else ffs = 0;

		run;
proc freq;
table MDCR_ENTLMT_BUYIN_IND_01;
run;
data part_ab;
	set mbsf_fips;
	array ab(12) MDCR_ENTLMT_BUYIN_IND_01 -- MDCR_ENTLMT_BUYIN_IND_12;
	array partab(12) ab_month1 - ab_month12;
		do index = 1 to 12;
			if ab(index) = "3" | ab(index) = "C" then partab(index) = 1;
				else partab(index) = 0;
		end;
	total_ab = sum(of ab_month1 - ab_month12);
		run;

proc freq;
table total_ab;
run;

data mbsf.mbsf_crit;
	set part_ab;
	where age_mark = 1 and ffs ne 0;
	part_ab_full = 1;
	keep bene_id state_code county_cd zip_cd fips_cnty DUAL_ELGBL_MONS  BENE_HMO_CVRAGE_TOT_MONS age_mark age_at_end_ref_yr bene_death_dt SEX_IDENT_CD female rti_race_cd white 
	black hispanic other_race dual part_dual ffs ab_month1 - ab_month12 MDCR_ENTLMT_BUYIN_IND_01 MDCR_ENTLMT_BUYIN_IND_12 fips fips_state;
		run;
