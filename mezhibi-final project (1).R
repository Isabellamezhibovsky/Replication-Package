library(readr)
data <- read_csv("data.csv")
dim(data)
names(data)
summary(data)

#What is the relationship between an 
# individual's military service and their 
# political party affiliation.

#Descriptive statistics 
#Military service  
table(data$military_service)
8/70 # 11.43 percent of candidates served in the military 
62/70 # 88.57 percent of candidates have not served in the military  
# Political party affiliation
table(data$party)
32/70 # 45.71 percent of candidates are democrat
29/70 # 41.43 percent of candidates are republican
3/70 # 4.29 percent of candidates are independent

# Cross tabulation of gender and abortion opinion 
table(data$military_service , data$party)

# Chi squared
chisq.test(table(data$military_service,data$party))
           

