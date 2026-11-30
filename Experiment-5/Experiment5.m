
%% EXPERIMENT 5: DISEASE CLASSIFICATION USING BIOMEDICAL DATASETS
% Complete program:
% 1. Generate a simulated biomedical input dataset
% 2. Save and load the CSV dataset
% 3. Select numerical biomedical predictors
% 4. Handle missing values
% 5. Divide data into training and testing sets
% 6. Train a Decision Tree classifier
% 7. Predict disease classes
% 8. Calculate classification accuracy
% 9. Generate confusion matrix
% 10. Calculate class-wise performance metrics
% 11. Visualize the trained decision tree
% 12. Plot biomedical feature distributions
%
% This program uses synthetic biomedical data for demonstration.

clear;
close all;
clc;

%% STEP 1: CREATE A SIMULATED BIOMEDICAL INPUT DATASET

rng(10);

nPerClass = 100;
n = 3*nPerClass;

Age = zeros(n,1);
Glucose = zeros(n,1);
Cholesterol = zeros(n,1);
BMI = zeros(n,1);
BloodPressure = zeros(n,1);
Disease = cell(n,1);

% Healthy class
idx1 = 1:nPerClass;

Age(idx1) = 25 + 10*randn(nPerClass,1);
Glucose(idx1) = 85 + 8*randn(nPerClass,1);
Cholesterol(idx1) = 170 + 18*randn(nPerClass,1);
BMI(idx1) = 22 + 2.5*randn(nPerClass,1);
BloodPressure(idx1) = 112 + 8*randn(nPerClass,1);

Disease(idx1) = {'Healthy'};

% Moderate risk class
idx2 = nPerClass+1:2*nPerClass;

Age(idx2) = 45 + 10*randn(nPerClass,1);
Glucose(idx2) = 120 + 12*randn(nPerClass,1);
Cholesterol(idx2) = 205 + 20*randn(nPerClass,1);
BMI(idx2) = 28 + 3*randn(nPerClass,1);
BloodPressure(idx2) = 130 + 10*randn(nPerClass,1);

Disease(idx2) = {'ModerateRisk'};

% High risk class
idx3 = 2*nPerClass+1:3*nPerClass;

Age(idx3) = 58 + 9*randn(nPerClass,1);
Glucose(idx3) = 165 + 18*randn(nPerClass,1);
Cholesterol(idx3) = 240 + 22*randn(nPerClass,1);
BMI(idx3) = 34 + 4*randn(nPerClass,1);
BloodPressure(idx3) = 150 + 12*randn(nPerClass,1);

Disease(idx3) = {'HighRisk'};

% Limit values to reasonable simulated ranges
Age = min(max(Age,18),85);
Glucose = min(max(Glucose,60),250);
Cholesterol = min(max(Cholesterol,100),350);
BMI = min(max(BMI,15),50);
BloodPressure = min(max(BloodPressure,80),220);

% Create biomedical table
T = table(Age,Glucose,Cholesterol,BMI,BloodPressure, ...
    categorical(Disease),'VariableNames', ...
    {'Age','Glucose','Cholesterol','BMI', ...
    'BloodPressure','Disease'});

% Introduce a few missing values
T.Glucose([12 145 278]) = NaN;
T.BMI([45 198]) = NaN;

%% STEP 2: SAVE AND LOAD THE BIOMEDICAL DATASET

filename = 'biomedical_dataset.csv';

writetable(T,filename);

fprintf('STEP 1: Biomedical dataset created successfully.\n');
fprintf('File name: %s\n',filename);

T = readtable(filename);

fprintf('\nSTEP 2: Biomedical dataset loaded successfully.\n');
fprintf('Total samples = %d\n',height(T));
fprintf('Total columns = %d\n',width(T));

%% STEP 3: SELECT NUMERICAL BIOMEDICAL PREDICTORS

labelName = 'Disease';

Y = categorical(T.(labelName));

T.(labelName) = [];

isNumeric = varfun(@isnumeric,T,'OutputFormat','uniform');

if ~any(isNumeric)
    error('No numerical predictors found.');
end

X = table2array(T(:,isNumeric));

featureNames = T.Properties.VariableNames(isNumeric);

fprintf('\nSTEP 3: Numerical predictors selected successfully.\n');
fprintf('Number of predictors = %d\n',size(X,2));

%% STEP 4: HANDLE MISSING VALUES

for j = 1:size(X,2)

    column = X(:,j);

    validValues = column(~isnan(column));

    if isempty(validValues)
        error('A predictor column contains only missing values.');
    end

    column(isnan(column)) = median(validValues);

    X(:,j) = column;

end

fprintf('\nSTEP 4: Missing values handled successfully.\n');

%% STEP 5: DIVIDE DATA INTO TRAINING AND TESTING SETS

rng(1);

classes = categories(Y);

trainIdx = false(length(Y),1);
testIdx = false(length(Y),1);

for k = 1:numel(classes)

    classIdx = find(Y == classes{k});

    classIdx = classIdx(randperm(numel(classIdx)));

    nTrain = floor(0.80*numel(classIdx));

    trainIdx(classIdx(1:nTrain)) = true;

    testIdx(classIdx(nTrain+1:end)) = true;

end

Xtrain = X(trainIdx,:);
Ytrain = Y(trainIdx);

Xtest = X(testIdx,:);
Ytest = Y(testIdx);

fprintf('\nSTEP 5: Training and testing partition completed.\n');
fprintf('Training samples = %d\n',size(Xtrain,1));
fprintf('Testing samples = %d\n',size(Xtest,1));

%% STEP 6: TRAIN DECISION TREE CLASSIFIER

model = fitctree(Xtrain,Ytrain, ...
    'MaxNumSplits',20, ...
    'MinLeafSize',5);

fprintf('\nSTEP 6: Decision Tree training completed.\n');

%% STEP 7: PREDICT TEST DATA

Ypred = predict(model,Xtest);

fprintf('\nSTEP 7: Disease prediction completed.\n');

%% STEP 8: CALCULATE CLASSIFICATION ACCURACY

correctCount = sum(Ypred == Ytest);

totalTest = numel(Ytest);

accuracy = 100*correctCount/totalTest;

fprintf('\nSTEP 8: CLASSIFICATION OBSERVATIONS\n');

fprintf('Correct predictions = %d\n',correctCount);
fprintf('Total test samples = %d\n',totalTest);
fprintf('Test accuracy = %.2f %%\n',accuracy);

%% STEP 9: GENERATE CONFUSION MATRIX

figure('Name','Confusion Matrix');

confusionchart(Ytest,Ypred);

title('Disease Classification Confusion Matrix');

%% STEP 10: CALCULATE CLASS-WISE PERFORMANCE METRICS

classes = categories(Ytest);

numClasses = numel(classes);

precision = zeros(numClasses,1);
recall = zeros(numClasses,1);
F1 = zeros(numClasses,1);

for k = 1:numClasses

    c = classes{k};

    TP = sum(Ytest == c & Ypred == c);

    FP = sum(Ytest ~= c & Ypred == c);

    FN = sum(Ytest == c & Ypred ~= c);

    precision(k) = TP/max(TP+FP,1);

    recall(k) = TP/max(TP+FN,1);

    F1(k) = 2*precision(k)*recall(k)/ ...
        max(precision(k)+recall(k),eps);

end

Metrics = table(classes,precision,recall,F1);

fprintf('\nSTEP 10: CLASS-WISE PERFORMANCE METRICS\n');

disp(Metrics);

%% STEP 11: VISUALIZE THE TRAINED DECISION TREE

figure('Name','Decision Tree');

view(model,'Mode','graph');

title('Trained Decision Tree Classifier');

%% STEP 12: PLOT BIOMEDICAL FEATURE DISTRIBUTIONS

figure('Name','Biomedical Feature Distributions');

subplot(2,2,1);
histogram(T.Age);
title('Age Distribution');
xlabel('Age');
ylabel('Count');
grid on;

subplot(2,2,2);
histogram(T.Glucose);
title('Glucose Distribution');
xlabel('Glucose');
ylabel('Count');
grid on;

subplot(2,2,3);
histogram(T.Cholesterol);
title('Cholesterol Distribution');
xlabel('Cholesterol');
ylabel('Count');
grid on;

subplot(2,2,4);
histogram(T.BMI);
title('BMI Distribution');
xlabel('BMI');
ylabel('Count');
grid on;

%% STEP 13: DISPLAY FINAL RESULTS

fprintf('\n========================================\n');
fprintf('     EXPERIMENT 5: FINAL RESULTS\n');
fprintf('========================================\n');

fprintf('Input file = %s\n',filename);
fprintf('Total samples = %d\n',height(T));
fprintf('Number of predictors = %d\n',size(X,2));
fprintf('Training samples = %d\n',size(Xtrain,1));
fprintf('Testing samples = %d\n',size(Xtest,1));
fprintf('Correct predictions = %d\n',correctCount);
fprintf('Classification accuracy = %.2f %%\n',accuracy);

fprintf('\nDisease classes:\n');

for k = 1:numClasses
    fprintf('%s\n',classes{k});
end

fprintf('========================================\n');
fprintf('Experiment 5 completed successfully.\n');
