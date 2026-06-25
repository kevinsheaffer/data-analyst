library(ISLR)
library(MASS)
?Boston
lm.fit=lm(medv~., data=Boston)
summary(lm.fit)
nullmodel=lm(medv~1, data = Boston)
fwdmodel = step(nullmodel, scope = list(lower=nullmodel, upper=lm.fit), 
                direction = "forward")
bwdmodel = step(lm.fit, direction = "backward")
