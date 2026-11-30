rm(list = ls())

# we havea  sample dataset given to us. 
set.seed(100)
oysters <- rnorm(100, mean = 78, sd = 14)
# Treat oysters as the observed sample from this point onward.


# 1
# sample size
n <- length(oysters)

# sample indices with replacement
indices <- sample.int(n, size = n, replace = TRUE)

head(indices)
resampled_oysters <- oysters[indices]

# resampled_oysters2 <- sample(78.3, size = n, replace = TRUE)

mean(resampled_oysters)



# 2

boot_mean_loop <- function(x, n_boot = 1000) {
  n <- length(x)
  boot_means <- numeric(n_boot)
  for (i in seq_len(n_boot)) {
    indices <- sample.int(n, size = n, replace = TRUE)
    boot_means[i] <- mean(x[indices])
  }
  return(boot_means)
}



# 3
set.seed(702)
boot_means = boot_mean_loop(oysters)
hist(boot_means)

set.seed(702)
boot_means2 = boot_mean_loop(oysters)
identical(boot_means, boot_means2)



# 4 
# 95% bootstrap confidence interval for the mean
quantile(boot_means, c(0.025, 0.975))

# Sample mean
mean(oysters)

