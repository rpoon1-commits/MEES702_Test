# Raymond Poon
# MEES 702 Homework: NOAA API Data Retrieval and Visualization Function.


# Checks if needed packages are installed. 
if (!requireNamespace("httr2", quietly = TRUE)) {
  stop("The 'httr2' package is required for this function", call. = FALSE)
}
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("The 'ggplot2' package is required for this function", call. = FALSE)
}


### Function to fetch data from NOAA Tides & Currents REST API.
fetch_recent_noaa <- function(station = "8577330",
                              product = c("water_temperature",
                                          "air_temperature",
                                          "wind"),
                              days_back = 30,
                              start_date = NULL,
                              end_date = NULL,
                              plot = TRUE,
                              ...) {
  
  ## Check that the product argument is in the specified list.
  product <- tryCatch(
    match.arg(product),
    error = function(e) 
      stop("Message: Please enter either 'water_temperature',
      'air_temperature', or 'wind' for the product argument.", call. = FALSE)
  )
  
  ## Set product information for fetching parameters.
  product_info <- as.character(match.arg(product))

  # Check that the station is a single non-empty character string.
  if (!is.character(station) || 
      !length(station) == 1 || 
      is.na(station) ||
      !nzchar(station)
  ) {
    stop("Message: Please enter a single non-empty character string 
         for the station ID argument.", call. = FALSE)
  }
  
  ## Set station information for fetching parameters.
  station_ID <- as.character(station)
  
  # Check that plot is a single non-missing logical value (TRUE or FALSE).
  if (!is.logical(plot) ||
      !length(plot) == 1 ||
      is.na(plot)
  ) {
    stop("Message: Please enter a single non-missing logical value
         for the plot argument.", call. = FALSE)
  }
  
  # Check that start_date is either NULL or a valid date.
  if (!is.null(start_date)) {
    # Attempt to convert to Date; returns NA if the format is invalid.
    start_date_catch <- tryCatch(
      as.Date(start_date, format = "%Y-%m-%d"),
      error = function(e) NA
    )
    if (length(start_date_catch) != 1 || is.na(start_date_catch)) {
      stop("Message: Please use a valid date or NULL for the
           start date argument.", call. = FALSE)
    }
  }
  
  # Check that end_date is either NULL or a valid date.
  if (!is.null(end_date)) {
    # Attempt to convert to Date; returns NA if the format is invalid
    end_date_catch <- tryCatch(
      as.Date(end_date, format = "%Y-%m-%d"),
      error = function(e) NA
    )
    if (length(end_date_catch) != 1 || is.na(end_date_catch)) {
      stop("Message: Please use a valid date or NULL for the
           end date argument.", call. = FALSE)
    }
  }
  
  ## Setting the ending date information for fetching parameters.
  if (is.null(end_date)) {
    ending_date <- as.Date(Sys.Date(), format = "%Y-%m-%d")
  } else {
    ending_date <- as.Date(end_date, format = "%Y-%m-%d")
  }
  
  ## Setting the starting date  information for fetching parameters.
  if (!is.null(start_date)) {
    starting_date <- start_date
  } else {
    starting_date <- as.Date(Sys.Date()-days_back, format = "%Y-%m-%d")
  }
  
  # Check that start_date <= end_date and that the requested date span 
  # does not exceed 31 days (the NOAA API limit for 6-minute observations).
  date_span <- as.numeric(
    difftime(
      as.Date(ending_date, format = "%Y-%m-%d"), 
      as.Date(starting_date, format = "%Y-%m-%d"),
      units = "days"))
  
  # Error if end_date is before the start_date
  if (date_span <= 0) {
    stop("Message: Please specify an end date that is after 
         the start date.", call. = FALSE)
  }
  # Error if end_date is over 31 days after the start_date
  if (date_span > 31) {
    stop("Message: Please specify a date time gap of no more 
         than 31 days.", call. = FALSE)
  }
  

  # Setting up AIP fetch request.
  API_reqest <- httr2::request(
    "https://api.tidesandcurrents.noaa.gov/api/prod/datagetter") |>
    req_url_query(
      begin_date  = starting_date,
      end_date    = ending_date,
      station     = station_ID,
      product     = product_info,
      units       = "metric",
      time_zone   = "gmt",
      format      = "csv"
    )
  
  # Check if url will return a valid response
  API_reqest_url <- req_get_url(API_reqest)
  
  API_url_response <- request(API_reqest_url) |>
    req_method("HEAD") |>
    req_error(is_error = \(API_url_response) FALSE) |>
    req_perform()
  
  if (resp_status(API_url_response) >= 400) {
    stop("Message: API request failed. Please double check if 
         the station ID is valid.", call. = FALSE)
  }
  
  # Extracting data in csv format
  API_response <- req_perform(API_reqest)
  API_output <- API_response |>
    resp_body_string() |>
    I() |>
    read_csv()
  
  # Cleaning up data to only have datetime and values.
  API_output_table <- API_output[1:2]
  colnames(API_output_table)[1] <- "datetime"
  API_output_table$datetime <- as.POSIXct(API_output_table$datetime,
                                          format = "%Y-%m-%d",
                                          tz = "GMT")
  
  colnames(API_output_table)[2] <- "value"
  API_output_table$value <- as.numeric(API_output_table$value)
  
  # Plotting data in a plot.
  if (plot == TRUE) {
    if (product_info == "water_temperature") {
      # Plot for water temperature.
      water_temperature_data_frame <- data.frame(
        date = API_output_table$datetime, 
        temperature = API_output_table$value)
      
      water_temperature_plot <- ggplot2::ggplot(water_temperature_data_frame, 
                                                ggplot2::aes(x = date, 
                                                             y = temperature)) +
        ggplot2::labs(
          title = paste("Water Temperature of Station",station_ID),
          subtitle = paste("Measured from", starting_date, "to", ending_date),
          x = "Date",
          y = "Water Temperature (°C)"
        ) + 
        ggplot2::geom_line(...) 
      
      print(water_temperature_plot)
      
    } else if (product_info == "air_temperature") {
      # Plot for air temperature.
      air_temperature_data_frame <- data.frame(date = API_output_table$datetime,
                                          temperature = API_output_table$value)
      
      air_temperature_plot <- ggplot2::ggplot(air_temperature_data_frame, 
                                                ggplot2::aes(x = date, 
                                                             y = temperature)) +
        ggplot2::labs(
          title = paste("Air Temperature of Station",station_ID),
          subtitle = paste("Measured from", starting_date, "to", ending_date),
          x = "Date",
          y = "Air Temperature (°C)"
        ) + 
        ggplot2::geom_line(...) 
      
      print(air_temperature_plot)
      
    } else if (product_info == "wind") {
      # Plot for wind speed.
      wind_speed_data_frame <- data.frame(date = API_output_table$datetime,
                                               speed = API_output_table$value)
      
      wind_speed_plot <- ggplot2::ggplot(wind_speed_data_frame, 
                                              ggplot2::aes(x = date, 
                                                           y = speed)) +
        ggplot2::labs(
          title = paste("Wind Speed of Station",station_ID),
          subtitle = paste("Measured from", starting_date, "to", ending_date),
          x = "Date",
          y = "Wind Speed (m/s)"
        ) + 
        ggplot2::geom_line(...) 
      
      
      print(wind_speed_plot)
    }
  }
  return(API_output_table)
}




