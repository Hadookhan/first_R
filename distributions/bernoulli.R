library(ggplot2)

set.seed(123) # creates a reproducible random number

# 20 results, 1 trial per result (fail or success (0 or 1)), 50% probability of success
flips <- rbinom(20, size = 1, prob = 0.5)
flips
mean(flips)

# Larger simulation to see distribution
flips_big <- rbinom(10000, size = 1, prob = 0.3)

# table(flips_big) counts amount of 0's and 1's
# divide by length of flips_big, turning counts into proportions
dist <- table(flips_big) / length(flips_big)

dist_df <- as.data.frame(dist)
colnames(dist_df) <- c("Result","Odds")
View(dist_df)

ggplot(dist_df, aes(x = as.factor(Result), y = Odds)) +
  geom_col(fill = "skyblue") +
  labs(title = "Bernoulli Simulation (p = 0.3)",
       x = "Result",
       y = "Proportion"
       )