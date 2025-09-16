set.seed(123)

# Simulate: 1000 experiments of flipping a fair coin 10 times
heads <- rbinom(1000, size = 10, prob = 0.5)

# Histogram of number of heads
hist(heads, breaks = 20, col = "skyblue",
     main = "Binomial(10, 0.5)",
     xlab = "Number of Heads")

# Check mean and variance
mean(heads)    # ~ 5
var(heads)     # ~ 2.5
