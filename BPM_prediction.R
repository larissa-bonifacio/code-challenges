############################################################
# Script:     BPM_prediction.R
# Author:     Larissa Bonifacio
# Date:       2025-09-15
# Purpose:    Entry for the Kaggle Playground Prediction Competition: https://www.kaggle.com/competitions/playground-series-s5e9/data
# Input:      train.csv, test.csv
# Goal:       Predict the BPM of a given song using  known (numerical) characteristics: rhythm score, audio loudness, vocal content, acoustic quality, instrumental score, live performance likelihood, mood score, track duration in milliseconds, and energy.

############################################################

# load training and validation datasets 
train <- read.csv("train.csv")
valid <- read.csv("test.csv")

# create a linear regression model with training data
BPM_fit <- lm(BeatsPerMinute ~ RhythmScore + AudioLoudness + VocalContent + AcousticQuality 
          + InstrumentalScore + LivePerformanceLikelihood + MoodScore + TrackDurationMs 
          + Energy, data = train)

# Check the significance of each variable
# Findings: RhythmScore, VocalContent, MoodScore, TrackDurationMs are highly positively significant with BPM
summary(BPM_fit)

# Make predictions on the validation set
valid$BPM_prediction <- predict(BPM_fit, newdata = valid)

# Compare predicted vs observed values
head(valid$BPM_prediction)

write.csv(valid, "BPM_predictions.csv", row.names=FALSE)

