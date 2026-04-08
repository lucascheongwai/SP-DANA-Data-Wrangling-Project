install.packages("writexl")
library(readxl)
library(writexl)
titanic <-read_excel("c:/Data_Analytics_Project/wrangled_original.xlsx")
dt = sort(sample(nrow(titanic), nrow(titanic)*.75))
train<-titanic[dt,]
validate<-titanic[-dt,]
write_xlsx(train,"c:/Data_Analytics_Project/training.xlsx")
write_xlsx(validate,"c:/Data_Analytics_Project/validation.xlsx")
