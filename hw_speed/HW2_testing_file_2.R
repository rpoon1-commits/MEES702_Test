
rm(list = ls())

# load the function
source("hw_speed/match_spatial_points.R")


# make n length list of random names for data frame
set.seed(702)
n_list = 10000
name_list <- randomNames::randomNames(n_list, name.order = "first.last", name.sep = "")
lat_list <- runif(n = n_list, min = 40.6500, max = 40.8000)
lon_list <- runif(n = n_list, min = -74.0300, max = -73.9900)

# Example datasets
Aa <- data.frame(
  id = c(name_list),
  lat = c(lat_list),
  lon = c(lon_list)
)
Bb <- data.frame(
  id = c("grid1", "grid2", "grid3"),
  lat = c(40.7000, 40.7500, 40.7500),
  lon = c(-74.0000, -74.0200, -74.0000)
)

system.time({
  function_means1 = match_spatial_points(Aa, Bb, fast = TRUE)
})

system.time({
  function_means2 = match_spatial_points(Aa, Bb, fast = FALSE)
})

system.time({
  function_means3 = match_spatial_points(Aa, Bb, max_dist = 2000)
})



# boot_mean_loop <- function(x, n_boot = 1000) {
#   n <- length(x)
#   boot_means <- numeric(n_boot)
#   for (i in seq_len(n_boot)) {
#     indices <- sample.int(n, size = n, replace = TRUE)
#     boot_means[i] <- mean(x[indices])
#   }
#   return(boot_means)
# }
# system.time({
#   boot_means = boot_mean_loop(oysters, n_boot = 10000)
# })
