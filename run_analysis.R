# Download and unzip the data
download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "data.zip")
unzip("data.zip")
setwd("UCI HAR Dataset")

library(dplyr)

# Read the data
features <- read.table("features.txt")
activities <- read.table("activity_labels.txt")
x_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")
x_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

# 1. Merge train and test
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)
names(x_all) <- features$V2
names(y_all) <- "activity"
names(subject_all) <- "subject"
all_data <- cbind(subject_all, y_all, x_all)

# 2. Keep only mean and std columns
keep <- grep("mean\\(\\)|std\\(\\)", names(all_data))
small_data <- all_data[, c(1, 2, keep)]

# 3. Use descriptive activity names
small_data$activity <- activities$V2[small_data$activity]

# 4. Label variables descriptively
names(small_data) <- gsub("\\(\\)", "", names(small_data))
names(small_data) <- gsub("-mean", "Mean", names(small_data))
names(small_data) <- gsub("-std", "Std", names(small_data))
names(small_data) <- gsub("-", "", names(small_data))
names(small_data) <- gsub("^t", "time", names(small_data))
names(small_data) <- gsub("^f", "frequency", names(small_data))
names(small_data) <- gsub("Acc", "Accelerometer", names(small_data))
names(small_data) <- gsub("Gyro", "Gyroscope", names(small_data))
names(small_data) <- gsub("Mag", "Magnitude", names(small_data))
names(small_data) <- gsub("BodyBody", "Body", names(small_data))

# 5. Tidy data set with averages
tidy_data <- small_data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

write.table(tidy_data, "tidy_data.txt", row.name=FALSE)
