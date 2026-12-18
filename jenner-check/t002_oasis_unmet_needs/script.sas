/*** Now to start working on the identfying variables for unmet caregiver needs**/
data measures;
	set dis.mbsf_oasis;
		/** Array do loop to work through the variables all at once. Increase efficiency **/
		array unor(7) M2102_CARE_TYPE_SRC_ADL M2102_CARE_TYPE_SRC_IADL M2102_CARE_TYPE_SRC_MDCTN M2102_CARE_TYPE_SRC_PRCDR M2102_CARE_ASTNC_EQUIP_CD M2102_CARE_TYPE_SRC_SPRVSN M2102_CARE_TYPE_SRC_ADVCY;
	array un(7) un_adl un_iadl un_mdctn un_equip un_prcdr un_sprvsn un_advcy;
		do index = 1 to 7;
			if unor(index) = "02" | unor(index) = "03" | unor(index) = "04" | unor(index) = "05" then un(index) = 1;
				else un(index) = 0;
			if unor(index) = "." then un(index) = .;
		end;
			run;
/*** check to make sure the array system worked correctly**/
title 'Check Management Variables for Any Values';
proc freq data = measures ;
table un_adl un_iadl un_mdctn un_equip un_prcdr un_sprvsn un_advcy;
run;
/* Insure I have only start of care assessments*/
proc freq;
title 'Check the M0100 variable values';
table M0100_ASSMT_REASON;
run;
/* Identify where patient is sourced from whether they are post-acute or a community based patient*/
data p5;
	set measures;
		if M1000_DC_IPPS_14_DA = "1" then post_acute_pat = 1; 
			else post_acute_pat = 0;
		if M1000_DC_NON_14_DA = "1" then community_pat = 1;
			else community_pat = 0;
		
		psc_other = 0;
		if M1000_DC_IRF_14_DA = "1" then psc_other = 1;
        if M1000_DC_LTC_14_DA = "1" then psc_other = 1;
		if M1000_DC_LTCH_14_DA = "1" then psc_other = 1;
		if M1000_DC_OTH_14_DA = "1" then psc_other = 1;
		if M1000_DC_PSYCH_14_DA = "1" then psc_other = 1; 
		if M1000_DC_SNF_14_DA = "1" then psc_other = 1;
			run;
		
proc freq; 
title "Check what kind of data in Severity Diag";
table M1022_OTH_DGN1_SEV M1100_PTNT_LVG_STUTN;
run;

/* Diagnosis Severity variable*/
data p5_2;
	set p5;
		if M1020_PRI_DGN_SEV = "02" then p_sever_mid = 1;
			else p_sever_mid = 0;
		if M1020_PRI_DGN_SEV = "03" or M1020_PRI_DGN_SEV = "04" then p_sever_high = 1;
			else p_sever_high = 0;
	
	 	nd_sever_high = 0;
	 		if M1022_OTH_DGN1_SEV = "03" then nd_sever_high = 1;
			if M1022_OTH_DGN2_SEV = "03" then nd_sever_high = 1;
			if M1022_OTH_DGN3_SEV = "03" then nd_sever_high = 1;
			if M1022_OTH_DGN4_SEV = "03" then nd_sever_high = 1;
			if M1022_OTH_DGN5_SEV = "03" then nd_sever_high = 1;
	 		
			if M1022_OTH_DGN1_SEV = "04" then nd_sever_high = 1;
			if M1022_OTH_DGN2_SEV = "04" then nd_sever_high = 1;
			if M1022_OTH_DGN3_SEV = "04" then nd_sever_high = 1;
			if M1022_OTH_DGN4_SEV = "04" then nd_sever_high = 1;
			if M1022_OTH_DGN5_SEV = "04" then nd_sever_high = 1;

		nutrition = 0;
		if M1030_THH_ENT_NUTR = "1" then nutrition = 1;
		if M1030_THH_IV_INFUS  = "1" then nutrition = 1;
		if M1030_THH_NONE_ABV  = "1" then nutrition = 1;
		if M1030_THH_PAR_NUTR  = "1" then nutrition = 1;

		stable = 0;
		if M1034_PTNT_OVRAL_STUS = '00' then stable = 1;
		if M1034_PTNT_OVRAL_STUS = '01' then stable = 1;
		if M1034_PTNT_OVRAL_STUS = '.' then stable = .;

		 
		risk = 0;
		if M1036_RSK_Alcohol = '1' then risk = 1;
		if M1036_RSK_drugs = '1' then risk = 1; 
		if M1036_RSK_obesity =  '1' then risk = 1;
		if M1036_RSK_smoking = '1' then risk = 1;
		if M1036_RSK_uk = '1' then risk = .;
		
		lives_with = 0;
		if M1100_PTNT_LVG_STUTN = "06" or "07" or "08" or "09" or "10" then lives_with = 1; 

		alone_ass = 0;
		if M1100_PTNT_LVG_STUTN = "01" then alone_ass = 1;
		if M1100_PTNT_LVG_STUTN = "02" then alone_ass = 1;
		if M1100_PTNT_LVG_STUTN = "03" then alone_ass = 1;
		if M1100_PTNT_LVG_STUTN = "04" then alone_ass = 1;

		pain1 = 0;
		if M1242_PAIN_FREQ_ACTVTY_MVMT = '02' then pain1 = 1;
		if M1242_PAIN_FREQ_ACTVTY_MVMT = '03' then pain1 = 1;

		pain2 = 0;
		if M1242_PAIN_FREQ_ACTVTY_MVMT = '04' then pain2 = 1;

			run;
/** moving on to variables on page 6 of the paper */
data p6;
	set p5_2;


		if M1306_UNHLD_stg2_prsr_ulcr = "1" then ulcer2_up = 1;
			else ulcer2_up = 0;

		surg_wd_lesion = 0;
		if m1340_srgcl_wnd_prsnt = "01" or m1340_srgcl_wnd_prsnt = "02" then surg_wd_lesion = 1;
		if m1350_lesion_open_wnd = "01" then surg_wd_lesion = 1;

		dyspenic = 0;
		if m1400_when_dyspnic = "02" or m1400_when_dyspnic = "03" or m1400_when_dyspnic = "04" then dyspenic = 1;
		
		respritory = 0;
		if m1410_resptx_airpr = "1" then respritory = 1;
 		if m1410_resptx_oxygn  = "1" then respritory = 1;
		if m1410_resptx_vent = "1" then respritory = 1;

		uti = 0;
		if  M1600_uti = "01" then uti = 1;
		if   M1600_uti   = "." or  M1600_uti  = "UK" then uti = .;
		
	
		if m1615_incntnt_timing = "02" or m1615_incntnt_timing = "03" or m1615_incntnt_timing = "04" then u_incntn = 1;
			else u_incntn = 0;
		if m1620_bwl_incont = "02" or m1620_bwl_incont = "03" or m1620_bwl_incont ="04" or m1620_bwl_incont = "05" then bwl_incntn = 1;
			else bwl_incntn = 0;

		if m1700_cog_function = "01" or m1700_cog_function = "02" then cog_fun_mild = 1;
			else cog_fun_mild = 0;

		if m1700_cog_function = "03" or m1700_cog_function = "04" then cog_fun_high = 1;
			else cog_fun_high = 0;

		if  m1730_phq2_dprsn = "01" THEN depression_mid = 1;
			else depression_mid = 0;
		if  m1730_phq2_dprsn = "NA" THEN depression_mid = .;

		if  m1730_phq2_dprsn = "02" or  m1730_phq2_dprsn = "03" THEN depression_high = 1;
			else depression_high = 0;
		if  m1730_phq2_dprsn = "NA" THEN depression_high = .;
		
		d_impaired = 0; 
		if m1740_bd_delusions = "1" then bd_impaired = 1;
		if m1740_bd_imp_dcsn  = "1" then bd_impaired = 1;
		if m1740_bd_mem_dfict   = "1" then bd_impaired = 1;
		if m1740_bd_physical  = "1" then bd_impaired = 1;
		if m1740_bd_soc_inapp = "1" then bd_impaired = 1;
		if m1740_bd_delusions = "1" then bd_impaired = 1;
		if m1740_bd_verbal = "1" then bd_impaired = 1;

		run;
/* Page 7 of the packet variables */
data p7;
	set p6;

	if m1800_cu_grooming = "01" or m1800_cu_grooming = "02" or m1800_cu_grooming = "03" then groom = 1;
		else groom = 0;

	if m1810_cu_dress_upr = "01" or m1810_cu_dress_upr = "02" or m1810_cu_dress_upr = "03" then dress_up = 1;
		else dress_up = 0;

	if m1820_cu_dress_low = "01" or m1820_cu_dress_low = "02" or m1820_cu_dress_low = "03" then dress_down = 1;
		else dress_down = 0;

	if m1830_crnt_bathg = "02" or m1830_crnt_bathg = "03" or m1830_crnt_bathg = "04" or m1830_crnt_bathg = "05" then bath = 1;
		else bath = 0;

	if m1840_cur_toiltg = "01" or m1840_cur_toiltg = "02" or m1840_cur_toiltg = "03" or m1840_cur_toiltg = "04" then toliet = 1;
		else toliet = 0;

	if m1845_cur_toiltg_hygn = "01" or m1845_cur_toiltg_hygn = "02"  or m1845_cur_toiltg_hygn = "03" then hygiene = 1;
		else hygiene = 0;
 
	if m1850_cur_trnsfrng = "02" or m1850_cur_trnsfrng = "03" or m1850_cur_trnsfrng= "04" or m1850_cur_trnsfrng = "05" then transfer = 1;
		else transfer = 0;

	if m1860_crnt_ambltn = "02" or m1860_crnt_ambltn = "03" or m1860_crnt_ambltn = "04" or m1860_crnt_ambltn = "05" or m1860_crnt_ambltn = "06" then ambu = 1;
		else ambu = 0;

	if m1870_cu_feeding = "01" or m1870_cu_feeding = "02" or m1870_cu_feeding = "03" or m1870_cu_feeding = "04" or m1870_cu_feeding = "05" then feeding = 1;
		else feeding = 0;

	if m1910_mlt_fctr_fall_risk_asmt = "02" then fall_risk = 1;
		else fall_risk = 0;

			run;
/* Completed building of the OASIS data set now I need to drop observations in december or from prior year*/
data dis.mbsf_oasis_comp;
	set p7;
	if M0030_SOC_DT lt '01JAN2015'd or M0030_SOC_DT gt '01DEC2015'd then delete;
	run;
