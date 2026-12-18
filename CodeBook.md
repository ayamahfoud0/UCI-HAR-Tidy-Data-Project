# Code Book

## Source Data
The data comes from the Human Activity Recognition Using Smartphones dataset (UCI HAR / Samsung wearable sensor data from accelerometer and gyroscope).

## Transformations & Cleaning Steps
1. **Merging**: Combined training and test datasets (`X`, `y`, `subject`) into single datasets.
2. **Extracting Measurements**: Filtered variables containing mean (`-mean()`) and standard deviation (`-std()`).
3. **Activity Labels**: Mapped numeric activity IDs to descriptive activity names (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
4. **Descriptive Variable Names**: Expanded prefixes and abbreviations (`TimeDomain`, `FrequencyDomain`, `Accelerometer`, `Gyroscope`, `Magnitude`, `Mean`, `StandardDeviation`) and removed hyphens/parentheses.
5. **Independent Tidy Dataset**: Summarized data by `Subject` and `Activity` computing the average of each variable, saved to `tidy_data.txt` (`row.names = FALSE`).

## Variables in `tidy_data.txt`
- `Subject`: Study participant ID.
- `Activity`: Physical activity name.
- **Measurement Mean Variables**: Mean values per `Subject` and `Activity` for each selected time-domain and frequency-domain mean and standard deviation measurement.
- 
