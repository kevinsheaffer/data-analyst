glimpse(train)
dim(train)
train ->traintitanic
glimpse(traintitanic)

sum(is.na(traintitanic$Survived))
sum(is.na(traintitanic$Fare))
sum(is.na(traintitanic$Age))

traintitanic= na.omit(traintitanic)

train <- mutate(train, Title = str_sub(Name, str_locate(Name, ",")[ , 1] + 2, str_locate(Name, "\\.")[ , 1] - 1))

train %>% group_by(Title) %>%
  summarise(count = n())  %>%
  arrange(desc(count))  

