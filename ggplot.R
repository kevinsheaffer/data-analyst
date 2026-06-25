library(tidyverse)
summary(train)
summarise(train, survival=sum(Survived)/nrow(train)*100)

ggplot(train, aes(x = Survived)) +
  geom_bar(width=0.5, fill = "blue") +
  geom_text(stat='count', aes(label=stat(count)), vjust=-0.5) +
  theme_classic()

ggplot(train, aes(x=Survived, fill=Sex))+
  geom_bar(position = position_dodge())+ 
  geom_text(stat ='count', aes(label=stat(count)), position = position_dodge((width=0.5), vjust=-0.5)+
 theme_classic()
            
            