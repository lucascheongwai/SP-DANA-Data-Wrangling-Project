library(readxl)
library(rpart)
library(rpart.plot)
train <-read_excel("c:/Data_Analytics_Project/training.xlsx")
EnhancedTree <- rpart(Survived ~ Sex + Pclass +  Fare + Age , data = train, method = "class",
                       control = rpart.control(cp = 0))
printcp(EnhancedTree)
plotcp(EnhancedTree)