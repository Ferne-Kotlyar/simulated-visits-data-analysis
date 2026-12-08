###### Script to load sqlite data and execute queries ######

# Load packages (and install if not already installed)
packages <- c("here", # for setting the working directory
              "tidyverse", # for data cleaning
              "DBI", # for relational database management 
              "RSQLite") # for connecting to an SQLite database

for (pkg in packages) {
  if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

# Set directory
setwd(here())

# Load sqlite data
default_db_path <- "./Floral_Visitation/rawdata/floral_visitation.sqlite"

execute_query <- function(query, db_path = default_db_path) {
  # SQLite silently creates an empty database if the file is missing, so check first
  if (!file.exists(db_path)) {
    stop("Database file not found: ", normalizePath(db_path, mustWork = FALSE))
  }
  
  db <- dbConnect(SQLite(), dbname = db_path)
  # Disconnect when the function exits, even if the query fails
  on.exit(dbDisconnect(db))
  
  dbGetQuery(db, query)
}