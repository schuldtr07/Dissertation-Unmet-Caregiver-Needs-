/* cap input rows for the captured run */
options obs=100;
/* stand-ins for the restricted inputs: the %sort helper that Dissertation Code.sas pulls in with %include,
   the CMS provider-of-services file, and a 10-patient version of dis.full_set */
%macro sort(ds, by);
  proc sort data = &ds; by &by; run;
%mend sort;
libname pos ".";
libname dis ".";
data pos.pos_2015;
  length prvdr_num $6 PRVDR_CTGRY_SBTYP_CD GNRL_CNTL_TYPE_CD FIPS_STATE_CD FIPS_CNTY_CD $2;
  input prvdr_num $ PRVDR_CTGRY_SBTYP_CD $ GNRL_CNTL_TYPE_CD $ FIPS_STATE_CD $ FIPS_CNTY_CD $ BED_CNT CRTFCTN_DT : date9.;
  format CRTFCTN_DT date9.;
datalines;
317001 01 01 34 01 0 01JAN2005
317002 01 04 34 02 0 01JAN2008
317003 01 05 05 03 0 01JAN2010
317004 01 08 36 05 0 01JAN2012
317005 01 02 10 06 0 01JAN2000
317006 02 04 12 09 0 01JAN2001
;
run;
data dis.full_set;
  length bene_id $6 M0010_MEDICARE_ID $6 SS_LS_SNF_IND_CD $1;
  input bene_id $ M0010_MEDICARE_ID $ hosp_stay snf_stay long_stay death community_pat post_acute_pat psc_other;
datalines;
B00001 317001 1 0 0 0 1 0 0
B00002 317002 0 1 0 0 0 1 0
B00003 317003 0 0 1 0 1 0 0
B00004 317004 0 0 0 1 0 0 1
B00005 317005 0 0 0 0 1 0 0
B00006 317001 1 0 0 0 0 1 0
B00007 000000 0 0 0 0 1 0 0
B00008 999999 0 0 0 0 0 0 1
B00009 317002 0 0 0 0 1 0 0
B00010 317003 0 1 0 0 0 1 0
;
run;
