## EXPERIMENT 5:Disease Classification Using Biomedical Datasets

## AIM:
To classify biomedical observations into disease classes using supervised machine learning.

## INPUT:
A CSV dataset with rows as samples, numerical biomedical predictors and one categorical class column named Disease. Example: biomedical_dataset.csv.

## INPUT FILE/PARAMETERS:
File name/model:eeg_sample.mat

## THEORY/PRINCIPLE:
Biomedical classification uses measured features to predict predefined classes.
This experiment demonstrates data cleaning, missing-value imputation, train/test separation,
decision-tree training, prediction and performance evaluation.

## PROCESSSING FLOWCHART:

<img width="998" height="257" alt="image" src="https://github.com/user-attachments/assets/964cefc5-5ca9-478e-9db7-9d03c0461558" />



## PROCEDURE:
1. Load and inspect the dataset.
2. Separate the disease label from predictors. 3
3. Select numerical predictors.
4. Impute missing values using the median.
5. Partition data into training and test sets.
6. Train a decision tree.
7. Predict the test set.
8. Calculate accuracy and class-wise metrics. 9. Display the confusion matrix and tree.
## OBSERVATIONS:
No.	Observation	Recorded value
1.	Total samples:	300.
2.  Number of predictors:	5.
3.	Training / Testing samples:240 / 60.
4.	Correct predictions:	57 / 60.
5.	Test accuracy:	95.00%.


## RESULT:
The experiment was performed successfully using MATLAB.
The input was processed according to the stated method and the expected biomedical output was obtained.




## FINAL RESULT/VALUE:
The Decision Tree Classifier achieved 95.00% accuracy by correctly classifying 57 out of 60 test samples.
