SELECT
  *
FROM
  "HOSPITAL_READMISSION"."PATIENT_READMISSION"."READMISSION_ANALYSIS"
LIMIT
  10;

  SELECT 
    column_name,
    data_type
FROM HOSPITAL_READMISSION.INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'READMISSION_ANALYSIS'
  AND table_schema = 'PATIENT_READMISSION'
ORDER BY ordinal_position;

--Overall Patient Profile
SELECT
    COUNT(*) AS total_patients,
    AVG(age) AS avg_age,
    MEDIAN(age) AS median_age,
    MIN(age) AS youngest,
    MAX(age) AS oldest,
    AVG(length_of_stay) AS avg_los,
    AVG(number_of_diagnoses) AS avg_diagnoses
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS;

--Overall Readmission Rate
SELECT
    COUNT(*) AS total_admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmission_count,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate_pct
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS;

--Readmission by Gender
SELECT
    gender,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY gender
ORDER BY readmission_rate DESC;

--Readmission by Admission Type (Emergency vs Elective)
SELECT
    admission_type,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY admission_type
ORDER BY readmission_rate DESC;

--Length of Stay Buckets
SELECT
  CASE
    WHEN length_of_stay <= 3 THEN '0–3 days'
    WHEN length_of_stay BETWEEN 4 AND 7 THEN '4–7 days'
    WHEN length_of_stay BETWEEN 8 AND 14 THEN '8–14 days'
    ELSE '15+ days'
  END AS los_bucket,
  COUNT(*) AS admissions,
  SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
  ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY los_bucket
ORDER BY los_bucket;

--Effect of Previous Admissions
SELECT
    previous_admissions,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY previous_admissions
ORDER BY previous_admissions;

--Influence of Number of Diagnoses
SELECT
    number_of_diagnoses,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY number_of_diagnoses
ORDER BY number_of_diagnoses;

--Vitals Impact — Blood Pressure
SELECT
    blood_pressure,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY blood_pressure
ORDER BY blood_pressure;

--Vitals Impact — Blood Sugar Levels
SELECT
    blood_sugar_levels,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY blood_sugar_levels
ORDER BY blood_sugar_levels;

--Multi-Factor Heatmap Table (for Excel Pivot)
--Gender × Admission Type × Readmission Rate
SELECT
    gender,
    admission_type,
    COUNT(*) AS admissions,
    SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) AS readmissions,
    ROUND(100 * SUM(CASE WHEN readmission = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmission_rate
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
GROUP BY gender, admission_type
ORDER BY readmission_rate DESC;

--High-Risk Patient Profile (Top Predictors Combined)
SELECT
    patient_id,
    age,
    gender,
    admission_type,
    length_of_stay,
    number_of_diagnoses,
    blood_pressure,
    blood_sugar_levels,
    previous_admissions
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS
WHERE readmission = TRUE
ORDER BY previous_admissions DESC, number_of_diagnoses DESC, length_of_stay DESC;

--Correlation-Like Insight
SELECT
    age,
    length_of_stay,
    number_of_diagnoses,
    blood_pressure,
    blood_sugar_levels,
    previous_admissions,
    IFF(readmission = TRUE, 1, 0) AS readmission_flag
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS;

--cleaned table
SELECT
    PATIENT_ID,
    AGE,
    GENDER,
    ADMISSION_TYPE,
    LENGTH_OF_STAY,
    NUMBER_OF_DIAGNOSES,
    BLOOD_PRESSURE,
    BLOOD_SUGAR_LEVELS,
    PREVIOUS_ADMISSIONS,
    
    -- convert 'Yes/No' to boolean if needed
    IFF(READMISSION = 'Yes' OR READMISSION = TRUE, TRUE, FALSE) 
        AS READMISSION_FLAG
    
FROM HOSPITAL_READMISSION.PATIENT_READMISSION.READMISSION_ANALYSIS;


















