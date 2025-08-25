library(readxl)
library(writexl)
library(dplyr)

log_path <- "data/networking_log.xlsx"

add_contact <- function(name, affiliation, role, connection_type, status, notes = "", follow_up = NA) {
  # Check if file exists
  if (file.exists(log_path)) {
    df <- readxl::read_excel(log_path) %>%
        mutate_all(as.character)
  } else {
    df <- data.frame(
      `Date Contacted` = character(),
      Name = character(),
      Affiliation = character(),
      Role = character(),
      `Connection Type` = character(),
      Status = character(),
      `Notes / Next Steps` = character(),
      `Follow-up Date` = character(),
      stringsAsFactors = FALSE
    )
  }
  
  new_entry <- data.frame(
    `Date Contacted` = Sys.Date(),
    Name = name,
    Affiliation = affiliation,
    Role = role,
    `Connection Type` = connection_type,
    Status = status,
    `Notes / Next Steps` = notes,
    `Follow-up Date` = ifelse(is.na(follow_up), "", as.character(follow_up)),
    stringsAsFactors = FALSE
    ) %>%
    mutate_all(as.character)
  
  df <- bind_rows(df, new_entry)
  writexl::write_xlsx(df, log_path)
  
  message("✅ Added contact: ", name)
}
