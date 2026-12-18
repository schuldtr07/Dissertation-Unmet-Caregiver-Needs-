data pos;
	set pos.pos_2015 ;
		where PRVDR_CTGRY_SBTYP_CD = "01";

		keep GNRL_CNTL_TYPE_CD FIPS_STATE_CD FIPS_CNTY_CD BED_CNT  CRTFCTN_DT prvdr_num M0010_MEDICARE_ID ;
		rename prvdr_num = M0010_MEDICARE_ID;
					run;

%sort(pos, M0010_MEDICARE_ID)
%sort(dis.full_set, M0010_MEDICARE_ID)

data agency_type;
	merge dis.full_set (in = a) pos (in = b);
	by M0010_MEDICARE_ID;
	if a;
	run;

data agency_check;
	set agency_type;
	 if M0010_MEDICARE_ID = "000000" then delete;

	if GNRL_CNTL_TYPE_CD = '01' or GNRL_CNTL_TYPE_CD = '02' or GNRL_CNTL_TYPE_CD = '03' then nfp = 2;
		else nfp = 0;
	if GNRL_CNTL_TYPE_CD = '04' then fp = 1;
		else fp = 0;
	if GNRL_CNTL_TYPE_CD = '05'  or GNRL_CNTL_TYPE_CD = '06' or GNRL_CNTL_TYPE_CD = '07' then gov = 3;
		else gov = 0;
	if GNRL_CNTL_TYPE_CD = '08' or GNRL_CNTL_TYPE_CD = '09' or GNRL_CNTL_TYPE_CD = '10' then other = 4;
		else other = 0;

	if GNRL_CNTL_TYPE_CD = ' ' then missing = 1;

	outcomes = 'None';
	if hosp_stay = 1 then outcomes = "Hospital";
	if snf_stay= 1 then outcomes = "SNF";
	if long_stay = 1 then outcomes = "Long Stay";
	if death = 1 then outcomes = "Death";
run;

proc freq;
table nfp fp gov other;
run;
/*I Have some medicare agencies that do not match up to the POS file. Do I want to eliminate these observations?*/
proc freq;
title ' check to see what types of patients have negative outcome';
table hosp_stay snf_stay long_stay death;
where community_pat = 1;
run;

proc freq;
title ' check to see what types of patients have negative outcome';
table hosp_stay snf_stay long_stay death;
where post_acute_pat = 1;
run;

title 'Patient Outcomes by Type of Patient';
proc tabulate data = agency_check;
class outcomes;
var  post_acute_pat community_pat psc_other;
table outcomes, (post_acute_pat community_pat psc_other)*(N PCTSUM);
run;
