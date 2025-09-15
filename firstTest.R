library(tidyverse)

x <- 5 # variable assignment
y <- x*x
name <- c("Hadi", "Bob") # create list
age <- c(20, 19)
gender <- c("M","M")

friends <- data.frame(name, age, gender)
View(friends)

friends$name

friends[1,1]

mean(X2020_2025$`2020`)
mean(X2020_2025$`2021`, na.rm = TRUE) # remove NA values

data
View(women)
?women
women[women$weight >= 160, ] # filters from a feature

women > require(graphics)
plot(women[women$weight >= 120, ], xlab = "Height (in)", ylab = "Weight (lb)",
            main = "women data: American women aged 30-39")

