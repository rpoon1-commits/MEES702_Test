# we have a sample dataset given to us
set.seed(100)
oysters <- rnorm(100, mean = 78, sd = 14)

# Detect logical CPU cores on the machine
parallel::detectCores()
parallelly::availableCores()

# Set the number of workers
workers <- 2L


boot_mean_psock <- function(x, n_boot = 1000, workers = 2L, seed = 702) {
  cl <- parallel::makeCluster(workers, type = "PSOCK")
  on.exit(parallel::stopCluster(cl), add = TRUE)
  parallel::clusterExport(cl, "x", envir = environment())
  parallel::clusterSetRNGStream(cl, iseed = seed)
  
  results <- parallel::parLapply(cl, seq_len(n_boot), function(i) {
    n <- length(x)
    # Draw indices and calculate one bootstrap mean, as in Exercise 2.
    indices <- sample.int(n, size = n, replace = TRUE)
    mean(x[indices])
    
  })
  
  # parLapply() returns a list; turn it into a numeric vector
  unlist(results, use.names = FALSE)
}


#2 
#not the same af boot_means from exercise 3
boot_means1 = boot_mean_psock(oysters, workers = workers, n_boot = 10000)
boot_means2 = boot_mean_psock(oysters, workers = workers)
identical(boot_means1, boot_means2)

alpha = 0.05
quantile(boot_means1, probs = c(alpha / 2, 1 - alpha / 2))

quantile(boot_means, probs = c(alpha / 2, 1 - alpha / 2))


# 3
# Serial job

boot_mean_loop <- function(x, n_boot = 1000) {
  n <- length(x)
  boot_means <- numeric(n_boot)
  for (i in seq_len(n_boot)) {
    indices <- sample.int(n, size = n, replace = TRUE)
    boot_means[i] <- mean(x[indices])
  }
  return(boot_means)
}
system.time({
  boot_means = boot_mean_loop(oysters, n_boot = 10000)
})

# Parallel
system.time({
  boot_means1 = boot_mean_psock(oysters, workers = workers, n_boot = 10000)
})

system.time({
  boot_means1 = boot_mean_psock(oysters, workers = 10, n_boot = 10000)
})




# 4

boot_means_3 <- boot_mean_psock(oysters, workers = 4)

identical(boot_means_3, boot_means2)










