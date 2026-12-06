# Getting and Cleaning Data Course Project

This repo contains my work for the Getting and Cleaning Data course project. The data comes from the accelerometers of a Samsung Galaxy S smartphone (UCI HAR Dataset).

## Files

- `run_analysis.R`: the script that cleans the data and creates the tidy data set.
- `CodeBook.md`: describes the variables, the data, and the transformations.
- `tidy_data.txt`: the final tidy data set (created by the script).

## How to run

1. Put `run_analysis.R` in your working directory.
2. Run it in R. It downloads and unzips the Samsung data if needed.
3. The script needs the `dplyr` package.
4. The output file `tidy_data.txt` is created inside the `UCI HAR Dataset` folder.

## What the script does

1. Downloads and unzips the data, then reads the training and test files.
2. Merges the training and test sets into one data set.
3. Keeps only the measurements on the mean and standard deviation.
4. Replaces the activity numbers with descriptive activity names.
5. Renames the variables with clear, descriptive names.
6. Creates a second tidy data set with the average of each variable for each activity and each subject.
7. Saves it with `write.table()` using `row.name=FALSE`.

## Reading the output

Use `read.table("tidy_data.txt", header = TRUE)` to load the tidy data set into R.
