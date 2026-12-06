# Code Book

## Source data

The data comes from the UCI Human Activity Recognition Using Smartphones Dataset. It was collected from the accelerometer and gyroscope of a Samsung Galaxy S smartphone, worn by 30 volunteers while doing 6 activities.

## Identifiers

- `subject`: the volunteer, a number from 1 to 30.
- `activity`: the activity performed. One of WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING.

## Measurements

The tidy data set has 66 measurement variables. Each is the average of that measurement for one subject and one activity.

The names are built from these parts:

- Starts with `time` (time domain signal) or `frequency` (frequency domain signal, from a Fast Fourier Transform).
- `Body` or `Gravity`: the body motion part or the gravity part of the acceleration signal.
- `Accelerometer` or `Gyroscope`: the sensor used.
- `Jerk`: a jerk signal, derived from body motion.
- `Magnitude`: the magnitude of the 3D signal, calculated with the Euclidean norm.
- `Mean` or `Std`: the mean or the standard deviation of the measurement.
- `X`, `Y` or `Z`: the axis of the signal (not present for Magnitude variables).

Example: `timeBodyAccelerometerMeanX` is the average of the mean body acceleration in the X direction, in the time domain.

Units: the accelerometer values are in standard gravity units (g). The gyroscope values are in radians per second. All values were normalized and bounded within -1 and 1, so they have no units in the final data.

## Transformations

1. Read the training and test sets (measurements, activities, subjects).
2. Merged them into one data set of 10299 rows.
3. Kept only the columns with `mean()` or `std()` in the original name (66 columns).
4. Replaced the activity numbers with the names from `activity_labels.txt`.
5. Cleaned the variable names: removed `()` and `-`, expanded `t` to `time`, `f` to `frequency`, `Acc` to `Accelerometer`, `Gyro` to `Gyroscope`, `Mag` to `Magnitude`, and fixed `BodyBody` to `Body`.
6. Grouped by `subject` and `activity` and took the mean of every variable.
7. The result, `tidy_data.txt`, has 180 rows (30 subjects x 6 activities) and 68 columns.
