# Clear workspace
rm(list = ls())

# Load required packages (for testing only; do not include in your function file)
library(httr2)
library(readr)
library(dplyr)
library(ggplot2)

# Source your function file (should not attach any packages to the search path)
source("code/fetch_recent_noaa_RaymondPoon.R")

# --- 1. Default Behavior (Solomons Island Water Temp, Last 30 Days) ---
# Should print a ggplot time series and return a data frame
solomons_water <- fetch_recent_noaa()
head(solomons_water)

# --- 2. Custom Product, Station & Date Window ---
# Fetch 10 days of air temperature at Annapolis, MD (Station 8575512) without plotting
annapolis_air <- fetch_recent_noaa(
  station    = "8575512",
  product    = "air_temperature",
  start_date = "2026-10-01",
  end_date   = "2026-10-10",
  plot       = FALSE
)
head(annapolis_air)

# --- 3. Parameter Forwarding (...) to ggplot2 or base R ---
# Pass custom line aesthetics through ...
solomons_styled <- fetch_recent_noaa(
  days_back = 14,
  plot      = TRUE,
  col     = "firebrick",
  lty   = "dashed"
)

# --- 4. Defensive Error Checks (Each line should halt with a clear error) ---
fetch_recent_noaa(station = "0000000")                  # Invalid NOAA station ID
fetch_recent_noaa(product = "salinity")                 # Invalid product option via match.arg()
fetch_recent_noaa(days_back = 45)                       # Exceeds 31-day API limit
fetch_recent_noaa(start_date = "2026-10-15", end_date = "2026-10-01") # Start after end
fetch_recent_noaa(plot = "yes")                         # Non-logical plot argument



