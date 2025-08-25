library(readxl)
library(dplyr)
library(lubridate)

log_path <- "data/networking_log.xlsx"

export_summary <- function() {
  if (!file.exists(log_path)) {
    stop("No log file found.")
  }
  
  df <- read_excel(log_path) %>%
    mutate(`Date Contacted` = as.Date(`Date Contacted`)) %>%
    mutate(Month = floor_date(`Date Contacted`, "month")) %>%
    group_by(Month) %>%
    summarise(Contacts = n(), FollowUps = sum(`Follow-up Date` != "", na.rm = TRUE))
  
  print(df)
}

# Example run
export_summary()
