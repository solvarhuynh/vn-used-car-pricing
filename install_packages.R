# ==============================================================================
# Script: install_packages.R
# Purpose: Install all required R packages for the HCMUTE AutoInsight project
# Usage: Rscript install_packages.R
# ==============================================================================

required_packages <- c(
  # Dashboard
  "shiny", "DT", "scales",
  # Data manipulation
  "dplyr", "tidyr", "stringr", "lubridate", "readr",
  # Web scraping
  "rvest", "httr", "chromote",
  # Database
  "RSQLite", "DBI",
  # Visualization
  "ggplot2", "plotly", "gridExtra",
  # Machine Learning
  "rpart", "rpart.plot", "cluster"
)

missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]

if (length(missing_packages) > 0) {
  message("Installing missing packages: ", paste(missing_packages, collapse = ", "))
  install.packages(missing_packages, repos = "https://cloud.r-project.org")
} else {
  message("All required packages are already installed.")
}
