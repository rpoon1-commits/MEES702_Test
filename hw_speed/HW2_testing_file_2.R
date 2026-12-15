
rm(list = ls())

# load the function
source("hw_speed/match_spatial_points.R")

#### Test 1 ----
# make n length list of random names, latitudes, and longitudes for data frame
set.seed(702)
n_list = 1000
name_list_A <- randomNames::randomNames(n_list, name.order = "first.last", name.sep = "")
lat_list_A <- runif(n = n_list, min = 40.6500, max = 40.8000)
lon_list_A <- runif(n = n_list, min = -74.0300, max = -73.9900)

set.seed(702)
n_list = 10000
name_list_C <- randomNames::randomNames(n_list, name.order = "first.last", name.sep = "")
lat_list_C <- runif(n = n_list, min = 40.6500, max = 40.8000)
lon_list_C <- runif(n = n_list, min = -74.0300, max = -73.9900)

set.seed(702)
n_list = 20000
name_list_D <- randomNames::randomNames(n_list, name.order = "first.last", name.sep = "")
lat_list_D <- runif(n = n_list, min = 40.6500, max = 40.8000)
lon_list_D <- runif(n = n_list, min = -74.0300, max = -73.9900)




# Example datasets
Aa <- data.frame(
  id = c(name_list_A),
  lat = c(lat_list_A),
  lon = c(lon_list_A)
)
Bb <- data.frame(
  id = c("grid1", "grid2", "grid3"),
  lat = c(40.7000, 40.7500, 40.7500),
  lon = c(-74.0000, -74.0200, -74.0000)
)
Cc <- data.frame(
  id = c(name_list_C),
  lat = c(lat_list_C),
  lon = c(lon_list_C)
)
Dd <- data.frame(
  id = c(name_list_D),
  lat = c(lat_list_D),
  lon = c(lon_list_D)
)

system.time({
  function_means1 = match_spatial_points(Aa, Bb, fast = TRUE)
})
system.time({
  function_means2 = match_spatial_points(Aa, Bb, fast = FALSE)
})
system.time({
  function_means3 = match_spatial_points(Aa, Bb, fast = TRUE, max_dist = 2000)
})
system.time({
  function_means2 = match_spatial_points(Aa, Bb, fast = FALSE, max_dist = 2000)
})

system.time({
  function_means1 = match_spatial_points(Cc, Bb, fast = TRUE)
})
system.time({
  function_means2 = match_spatial_points(Cc, Bb, fast = FALSE)
})
system.time({
  function_means3 = match_spatial_points(Cc, Bb, fast = TRUE, max_dist = 2000)
})
system.time({
  function_means2 = match_spatial_points(Cc, Bb, fast = FALSE, max_dist = 2000)
})


system.time({
  function_means1 = match_spatial_points(Dd, Bb, fast = TRUE)
})
system.time({
  function_means2 = match_spatial_points(Dd, Bb, fast = FALSE)
})
system.time({
  function_means3 = match_spatial_points(Dd, Bb, fast = TRUE, max_dist = 2000)
})
system.time({
  function_means2 = match_spatial_points(Dd, Bb, fast = FALSE, max_dist = 2000)
})


















#### Test 2 ----
rm(list = ls())
# load the function
source("hw_speed/match_spatial_points.R")
# make n length list of random names, latitudes, and longitudes for data frame
set.seed(702)
n_list_B = 20000
name_list_B <- randomNames::randomNames(n_list_B, name.order = "first.last", name.sep = "")
lat_list_B <- runif(n = n_list_B, min = 40.6500, max = 40.8000)
lon_list_B <- runif(n = n_list_B, min = -74.0300, max = -73.9900)

set.seed(702)
n_list_E = 100000
name_list_E <- randomNames::randomNames(n_list_E, name.order = "first.last", name.sep = "")
lat_list_E <- runif(n = n_list_E, min = 40.6500, max = 40.8000)
lon_list_E <- runif(n = n_list_E, min = -74.0300, max = -73.9900)


# Example datasets
Cc <- data.frame(
  id = c(name_list_B),
  lat = c(lat_list_B),
  lon = c(lon_list_B)
)
Dd <- data.frame(
  id = c("grid1", "grid2", "grid3"),
  lat = c(40.7000, 40.7500, 40.7500),
  lon = c(-74.0000, -74.0200, -74.0000)
)
Ee <- data.frame(
  id = c(name_list_E),
  lat = c(lat_list_E),
  lon = c(lon_list_E)
)

system.time({
  function_means1B = match_spatial_points(Cc, Dd, fast = TRUE)
})

system.time({
  function_means2B = match_spatial_points(Cc, Dd, fast = FALSE)
})

system.time({
  function_means3B = match_spatial_points(Cc, Dd, max_dist = 2000)
})


profvis::profvis(match_spatial_points(Cc, Dd, fast = TRUE))
profvis::profvis(match_spatial_points(Cc, Dd, fast = FALSE))
profvis::profvis(match_spatial_points(Cc, Dd, fast = TRUE, max_dist = 2000))
profvis::profvis(match_spatial_points(Cc, Dd, fast = FALSE, max_dist = 2000))
profvis::profvis(match_spatial_points(Cc, Dd, fast = TRUE, searchtype = "priority"))


profvis::profvis(match_spatial_points(Ee, Dd, fast = TRUE))
profvis::profvis(match_spatial_points(Ee, Dd, fast = TRUE, max_dist = 2000))
profvis::profvis(match_spatial_points(Ee, Dd, fast = TRUE, searchtype = "priority"))




results <- bench::mark(
  v1B = match_spatial_points(Cc, Dd, fast = TRUE),
  v2B = match_spatial_points(Cc, Dd, fast = FALSE),
  v3B = match_spatial_points(Cc, Dd, max_dist = 2000)
  )






sessionInfo()



microbenchmark::microbenchmark(
  v1_mb = match_spatial_points(Cc, Dd, fast = TRUE),
  iterations = 5
)



set.seed(702)
n_list_X = 2000
name_list_X <- randomNames::randomNames(n_list_X, name.order = "first.last", name.sep = "")
lat_list_X <- runif(n = n_list_X, min = 40.6500, max = 40.8000)
lon_list_X <- runif(n = n_list_X, min = -74.0300, max = -73.9900)


n_list_Z = 1000
name_list_Z <- randomNames::randomNames(n_list_Z, name.order = "first.last", name.sep = "")
lat_list_Z <- runif(n = n_list_Z, min = 40.6500, max = 40.8000)
lon_list_Z <- runif(n = n_list_Z, min = -74.0300, max = -73.9900)


Xx <- data.frame(
  id = c(name_list_X),
  lat = c(lat_list_X),
  lon = c(lon_list_X)
)
Zz <- data.frame(
  id = c(name_list_Z),
  lat = c(lat_list_Z),
  lon = c(lon_list_Z)
)


profvis::profvis(match_spatial_points(Xx, Zz, fast = TRUE))
profvis::profvis(match_spatial_points(Xx, Zz, fast = FALSE))
profvis::profvis(match_spatial_points(Xx, Zz, fast = TRUE, max_dist = 2000))
profvis::profvis(match_spatial_points(Xx, Zz, fast = FALSE, max_dist = 2000))


