/* Reproduces the two-sample t-test step of Portfolio.sas on the Global columns of Input_File.csv
   (one row per cause: all ages, and 0-4 years). The data step below stands in for the PROC IMPORT. */
data work.csv1;
  infile datalines dsd truncover;
  length Cause $60;
  input Cause $ All_age_groups _0_4_years_Total;
datalines;
Tuberculosis,166687,8279
Sexually-transmitted diseases (STDs) excluding HIV,761,0
HIV/AIDS,137985,0
Diarrhoeal diseases,845810,360751
Acute hepatitis B,2828,0
Malaria,258702,199623
Chagas disease,4371,2
Schistosomiasis,17871,875
Leishmaniasis,12952,2190
Lymphatic filariasis,1,0
Onchocerciasis,0,0
Dengue,27249,3392
Trachoma,0,0
Intestinal nematode infections,3299,1132
Other infectious diseases,160234,28906
Lower respiratory infections,566361,566361
Upper respiratory infections and otitis,1190,426
Neonatal conditions,270087,270048
Protein-energy malnutrition,27291,27291
Trachea  bronchus  lung cancers,568632,0
Other cancers,1097144,5476
Unipolar depressive disorders,536,0
Bipolar disorder,30,0
Schizophrenia,839,0
Alcohol use disorders,17104,0
Drug use disorders,10213,0
Anxiety disorders,13,0
Eating disorders,636,0
Pervasive developmental disorders,0,0
Childhood behavioural disorders,0,1
Idiopathic intellectual disability,106,0
Alzheimer's disease and other dementias,41936,13
Parkinson's disease,8293,0
Epilepsy,30031,2866
Multiple sclerosis,1141,0
Migraine,1,0
Non-migraine headache,0,0
Other mental  behavioural and neurological conditions,43297,2266
Cataracts,0,0
Other hearing loss,0,0
Cardiovascular diseases,0,0
Rheumatic heart disease,6934,0
Hypertensive heart disease,93652,0
Ischaemic heart disease,2273811,0
Stroke,2476553,0
Other circulatory diseases,49291,0
Chronic obstructive pulmonary disease,1193590,0
Asthma,169449,2943
Kidney diseases,27143,0
Rheumatoid arthritis,10928,0
Osteoarthritis,829,0
Back and neck pain,158,0
Other musculoskeletal disorders,20666,0
Congenital anomalies,27770,22471
Road injury,497079,21091
Poisonings,137339,19837
Falls,208469,10162
Fire  heat and hot substances,199776,49974
Drowning,268166,48565
Other unintentional injuries,393136,51813
Self-harm,164394,0
Interpersonal violence,81730,3103
;
run;

DATA WORK.SAS;
	SET WORK.CSV1;

	/*Create SAS dataset*/
	KEEP Flag count cause;

	/* Copy only these varaibles in to the SAS dataset*/
	/* Cleanse and manipulate data , create Flag to differentiate child and adult records*/
	IF All_age_groups > 0 THEN
		DO Flag='Adult';
			count=All_age_groups - _0_4_years_Total;
		END;
	ELSE
		DO;
			Flag='Adult';
			count=0;
		END;
	OUTPUT;

	IF _0_4_years_Total  >=0 THEN
		DO Flag='Child';
			count=_0_4_years_Total;
		END;
	OUTPUT;
RUN;

proc ttest DATA=WORK.SAS H0=0 SIDES=2 ALPHA=.05;
	CLASS Flag;
	VAR Count;
RUN;
