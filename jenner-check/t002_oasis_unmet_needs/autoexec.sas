/* cap input rows for the captured run */
options obs=100;
/* stand-in for the restricted OASIS extract that Dissertation Code.sas reads from dis.mbsf_oasis:
   same column names, 10 made-up start-of-care assessments with deterministic code values */
libname dis ".";
data dis.mbsf_oasis;
  length bene_id $6 M0100_ASSMT_REASON M1000_DC_IPPS_14_DA M1000_DC_IRF_14_DA M1000_DC_LTC_14_DA M1000_DC_LTCH_14_DA M1000_DC_NON_14_DA M1000_DC_OTH_14_DA M1000_DC_PSYCH_14_DA M1000_DC_SNF_14_DA M1020_PRI_DGN_SEV M1022_OTH_DGN1_SEV M1022_OTH_DGN2_SEV M1022_OTH_DGN3_SEV M1022_OTH_DGN4_SEV M1022_OTH_DGN5_SEV M1030_THH_ENT_NUTR M1030_THH_IV_INFUS M1030_THH_NONE_ABV M1030_THH_PAR_NUTR M1034_PTNT_OVRAL_STUS M1036_RSK_Alcohol M1036_RSK_drugs M1036_RSK_obesity M1036_RSK_smoking M1036_RSK_uk M1100_PTNT_LVG_STUTN M1242_PAIN_FREQ_ACTVTY_MVMT M1306_UNHLD_stg2_prsr_ulcr m1340_srgcl_wnd_prsnt m1350_lesion_open_wnd m1400_when_dyspnic m1410_resptx_airpr m1410_resptx_oxygn m1410_resptx_vent M1600_uti m1615_incntnt_timing m1620_bwl_incont m1700_cog_function m1730_phq2_dprsn m1740_bd_delusions m1740_bd_imp_dcsn m1740_bd_mem_dfict m1740_bd_physical m1740_bd_soc_inapp m1740_bd_verbal m1800_cu_grooming m1810_cu_dress_upr m1820_cu_dress_low m1830_crnt_bathg m1840_cur_toiltg m1845_cur_toiltg_hygn m1850_cur_trnsfrng m1860_crnt_ambltn m1870_cu_feeding m1910_mlt_fctr_fall_risk_asmt M2102_CARE_ASTNC_EQUIP_CD M2102_CARE_TYPE_SRC_ADL M2102_CARE_TYPE_SRC_ADVCY M2102_CARE_TYPE_SRC_IADL M2102_CARE_TYPE_SRC_MDCTN M2102_CARE_TYPE_SRC_PRCDR M2102_CARE_TYPE_SRC_SPRVSN $2;
  array flg(*) M1000_DC_IPPS_14_DA M1000_DC_IRF_14_DA M1000_DC_LTC_14_DA M1000_DC_LTCH_14_DA M1000_DC_NON_14_DA M1000_DC_OTH_14_DA M1000_DC_PSYCH_14_DA M1000_DC_SNF_14_DA M1030_THH_ENT_NUTR M1030_THH_IV_INFUS M1030_THH_NONE_ABV M1030_THH_PAR_NUTR M1036_RSK_Alcohol M1036_RSK_drugs M1036_RSK_obesity M1036_RSK_smoking M1036_RSK_uk M1306_UNHLD_stg2_prsr_ulcr m1410_resptx_airpr m1410_resptx_oxygn m1410_resptx_vent m1740_bd_delusions m1740_bd_imp_dcsn m1740_bd_mem_dfict m1740_bd_physical m1740_bd_soc_inapp m1740_bd_verbal;
  array cod(*) M0100_ASSMT_REASON M1020_PRI_DGN_SEV M1022_OTH_DGN1_SEV M1022_OTH_DGN2_SEV M1022_OTH_DGN3_SEV M1022_OTH_DGN4_SEV M1022_OTH_DGN5_SEV M1034_PTNT_OVRAL_STUS M1100_PTNT_LVG_STUTN M1242_PAIN_FREQ_ACTVTY_MVMT m1340_srgcl_wnd_prsnt m1350_lesion_open_wnd m1400_when_dyspnic M1600_uti m1615_incntnt_timing m1620_bwl_incont m1700_cog_function m1730_phq2_dprsn m1800_cu_grooming m1810_cu_dress_upr m1820_cu_dress_low m1830_crnt_bathg m1840_cur_toiltg m1845_cur_toiltg_hygn m1850_cur_trnsfrng m1860_crnt_ambltn m1870_cu_feeding m1910_mlt_fctr_fall_risk_asmt M2102_CARE_ASTNC_EQUIP_CD M2102_CARE_TYPE_SRC_ADL M2102_CARE_TYPE_SRC_ADVCY M2102_CARE_TYPE_SRC_IADL M2102_CARE_TYPE_SRC_MDCTN M2102_CARE_TYPE_SRC_PRCDR M2102_CARE_TYPE_SRC_SPRVSN;
  do n = 1 to 10;
    bene_id = cats("B", put(n, z5.));
    do i = 1 to dim(flg); flg(i) = cats(mod(n + i, 2)); end;
    do i = 1 to dim(cod); cod(i) = put(mod(n * 2 + i, 6), z2.); end;
    M0100_ASSMT_REASON = "01";
    M0030_SOC_DT = '15JAN2015'd + n * 30;
    output;
  end;
  format M0030_SOC_DT date9.;
  drop n i;
run;
