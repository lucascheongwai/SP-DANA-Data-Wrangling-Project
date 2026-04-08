library(randomForest)
library(readxl)
#library(writexl)
train <-read_excel("c:/Data_Analytics_Project/training.xlsx")
test <-read_excel("c:/Data_Analytics_Project/testing1.xlsx")
train$Survived <- as.factor(train$Survived)
train$Pclass <- as.factor(train$Pclass)
test$Pclass <- as.factor(test$Pclass)
#Set random seed so the outcome will be repeatable
set.seed(1234)
#Creating a Random Forest model with the same variables as decision tree model 'EnhancedTree'
RF_model1 <- randomForest(Survived ~ Sex + Pclass +  Fare +Age ,data=train, importance=TRUE)
#Show error rate which you can use to calculate the accuracy of the model = 100 - error rate
RF_model1
#Predict Survival status of passengers using the random forest model
RF_prediction1 <- predict(RF_model1, train)
#Create confusion matrix for predicted data
conMat<- confusionMatrix(RF_prediction1, train$Survived)
conMat$table
#Display accuracy of the predicted data
paste('Accuracy =', round(conMat$overall["Accuracy"],2))
paste('Error =', round(mean(train$Survived != RF_prediction1), 2))




#RF_prediction <- predict(RF_model1, test)
#submit <- data.frame(Survived = RF_prediction)
#test['Survived'] <- submit
#write.csv(test, file = "c:/Data_Analytics_Project/submission.csv", row.names = FALSE)