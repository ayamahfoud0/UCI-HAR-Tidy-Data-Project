# Getting and Cleaning Data Course Project - UCI HAR Tidy Dataset

This repository contains the `run_analysis.R` script and documentation for creating a tidy dataset from the Human Activity Recognition Using Smartphones dataset (Samsung / UCI HAR data).

## How `run_analysis.R` Works
1. **Merges Training and Test Data**: Combines `X`, `y`, and `subject` datasets from `train/` and `test/`, along with `features.txt` and `activity_labels.txt`.
2. **Extracts Mean and Standard Deviation**: Selects only columns corresponding to `-mean()` and `-std()` measurements.
3. **Uses Descriptive Activity Names**: Replaces numeric activity codes with clear activity labels (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
4. **Labels Variables Descriptively**: Expands abbreviations (`TimeDomain`, `FrequencyDomain`, `Accelerometer`, `Gyroscope`, `Magnitude`, `Mean`, `StandardDeviation`) and removes extra symbols.
5. **Creates Tidy Averaged Dataset**: Groups the data by `Subject` and `Activity`, calculates the mean of each variable, and saves the output to `tidy_data.txt` using `write.table(..., row.names = FALSE)`.

## How to Run
- Place `run_analysis.R` in your working directory containing the dataset files (`train/`, `test/`, `features.txt`, `activity_labels.txt`).
- Make sure the `dplyr` package is installed.
- Run `source("run_analysis.R")` in R to generate `tidy_data.txt`.
- 
