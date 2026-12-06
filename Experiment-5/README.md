## EXPERIMENT 5: Disease Classification Using Biomedical Datasets

## AIM:
   To classify biomedical observations into disease classes using supervised machine learning.

## INPUT:
   A CSV dataset with rows as samples, numerical biomedical predictors and one categorical class column
   named Disease. Example: biomedical_dataset.csv.

## INPUT FILE / PARAMETERS:
   File name / model: biomedical_dataset.csv

## THEORY / PRINCIPLE:
   Biomedical classification uses measured features to predict predefined classes. This experiment demonstrates data 
   cleaning, missing-value imputation, train/test separation, decision-tree training,prediction 
   and performance evaluation.

## PROCESSING FLOWCHART:
<img width="1900" height="532" alt="image" src="https://github.com/user-attachments/assets/73859021-a4d6-4766-a219-36056da48ce4" />

## PROCEDURE:
1. Load and inspect the dataset.
2. Separate the disease label from predictors.
3. Select numerical predictors.
4. Impute missing values using the median.
5. Partition data into training and test sets.
6. Train a decision tree.
7. Predict the test set.
8. Calculate accuracy and class-wise metrics.
9. Display the confusion matrix and tree.

##   OBSERVATIONS:
1.Number of samples: 300
2.Number of variables: 6

## First five rows of the dataset:

 ----------------------------------------------------------------------------------
| Age    |  Glucose  | Cholesterol  | BMI         | Blood Pressure  |    Disease   | 
|------- | --------- | -----------  | ---------   | --------------- | ------------ |
| 31.458 |   76.296  |     146.79   |    21.861   |    118.62       |  {'Healthy'} |
|     18 |   84.017  |     183.69   |    22.122   |    122.42       |  {'Healthy'} |
| 28.852 |   88.579  |     182.32   |    23.039   |    109.58       |  {'Healthy'} |
| 36.183 |   90.658  |     170.48   |    19.422   |    102.73       |  {'Healthy'} |
|  24.95 |   87.701  |     176.76   |    23.777   |    115.1        |  {'Healthy'} |
------------------------------------------------------------------------------------

1. Training samples: 240
2. Testing samples: 60

Missing values handled using training medians.
Decision tree training completed.

## CLASSIFICATION RESULTS
1. Correct predictions: 57
2. Total test samples: 60
3. Test accuracy: 95.00%

## CLASS-WISE METRICS
1. Healthy: Precision = 0.952, Recall = 1.000, F1 = 0.976
2. HighRisk: Precision = 0.950, Recall = 0.950, F1 = 0.950
3. ModerateRisk: Precision = 0.947, Recall = 0.900, F1 = 0.923
