# Clear workspace
rm(list = ls())

library(httr2)
library(readr)

# Build API request for NOAA station 8577330 (Solomons Island, MD)
req <- request("https://api.tidesandcurrents.noaa.gov/api/prod/datagetter") |>
  req_url_query(
    begin_date  = "20240101",
    end_date    = "20240131",
    station     = "8577330",
    product     = "water_temperature",
    units       = "metric",
    time_zone   = "gmt",
    format      = "csv"
  )

# Perform request and parse CSV response
resp <- req_perform(req)
water_temp <- resp |>
  resp_body_string() |>
  I() |>
  read_csv()

head(water_temp)
