



# load the funciton
source("hw_speed/match_spatial_points.R")






# Example datasets
Aa <- data.frame(
  id = c("fish1", "fish2", "fish3"),
  lat = c(40.7128, 40.7228, 40.7328),
  lon = c(-74.0060, -74.0160, -74.0260)
)
Bb <- data.frame(
  id = c("grid1", "grid2"),
  lat = c(40.7000, 40.7500),
  lon = c(-74.0000, -74.0200)
)

#' # Fast matching (Euclidean-based)
match_spatial_points(Aa, Bb, fast = TRUE)
#'
#' # Accurate matching (geodesic-based)
match_spatial_points(Aa, Bb, fast = FALSE)
#'
#' # Apply maximum distance threshold
match_spatial_points(Aa, Bb, max_dist = 2000)



# Should error
Cc <- data.frame(
  ids = c("fish1", "fish2", "fish3"),
  lat = c(40.7128, 40.7228, 40.7328),
  lon = c(-74.0060, -74.0160, -74.0260)
)
Dd <- data.frame(
  id = c("grid1", "grid2"),
  lat = c(40.7000, 40.7500),
  lon = c(-74.0000, -74.0200)
)

match_spatial_points(Cc, Dd, fast = TRUE)





Ee <- data.frame(
  ids = c("fish1", "fish2", "fish3"),
  lat = c(140.7128, 40.7228, 40.7328),
  lon = c(-74.0060, -74.0160, -74.0260)
)
Ff <- data.frame(
  id = c("grid1", "grid2"),
  lat = c(40.7000, 40.7500),
  lon = c(-74.0000, -74.0200)
)

match_spatial_points(Ee, Ff, fast = TRUE)



Gg <- data.frame(
  ids = c(),
  lat = c(),
  lon = c()
)
Hh <- data.frame(
  id = c("grid1", "grid2"),
  lat = c(40.7000, 40.7500),
  lon = c(-74.0000, -74.0200)
)

match_spatial_points(Gg, Hh, fast = TRUE)



Ii <- data.frame(
  ids = c("fish1", "fish2", "fish3"),
  lat = c(40.7128, 40.7228, 40.7328),
  lon = c(-74.0060, -74.0160, -74.0260)
)
Jj <- data.frame(
  id = c("grid1", "grid2"),
  lat = c(40.7000, 40.7500),
  lon = c(-74.0000, -74.0200)
)

match_spatial_points(Ii, Jj, fast = TRUE)





















