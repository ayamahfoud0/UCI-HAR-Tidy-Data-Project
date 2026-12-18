library(dplyr)

x_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

x_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

features <- read.table("features.txt", stringsAsFactors = FALSE)
activity_labels <- read.table("activity_labels.txt", stringsAsFactors = FALSE)

x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)

selected_cols <- grep("-(mean|std)\\(\\)", features[, 2])
x_selected <- x_all[, selected_cols]
colnames(x_selected) <- features[selected_cols, 2]

activity <- factor(y_all[, 1],
                   levels = activity_labels[, 1],
                   labels = activity_labels[, 2])

names(x_selected) <- gsub("^t", "TimeDomain", names(x_selected))
names(x_selected) <- gsub("^f", "FrequencyDomain", names(x_selected))
names(x_selected) <- gsub("Acc", "Accelerometer", names(x_selected))
names(x_selected) <- gsub("Gyro", "Gyroscope", names(x_selected))
names(x_selected) <- gsub("Mag", "Magnitude", names(x_selected))
names(x_selected) <- gsub("BodyBody", "Body", names(x_selected))
names(x_selected) <- gsub("-mean\\(\\)", "Mean", names(x_selected))
names(x_selected) <- gsub("-std\\(\\)", "StandardDeviation", names(x_selected))
names(x_selected) <- gsub("-", "", names(x_selected))

subject <- subject_all[, 1]
merged_data <- cbind(Subject = subject, Activity = activity, x_selected)

tidy_data <- merged_data %>%
  group_by(Subject, Activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(tidy_data, file = "tidy_data.txt", row.names = FALSE)
