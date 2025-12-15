# Read dataset
kidney_data <- read.csv("kidney_dataset.csv",
                        header = TRUE,
                        stringsAsFactors = FALSE)

# View data
head(kidney_data)
str(kidney_data)

# Clean column names
colnames(kidney_data) <- make.names(colnames(kidney_data))

# Show column names (for record)
colnames(kidney_data)

# Identify categorical variables automatically

cat_vars <- names(kidney_data)[sapply(kidney_data, function(x)
  is.character(x) || is.factor(x))]

cat_vars

# Frequency tables using table()

for (v in cat_vars) {
  cat("Frequency Table using table() for:", v, "\n")
  print(table(kidney_data[[v]]))
}

# Frequency tables using count()

# Load dplyr package
library(dplyr)

for (v in cat_vars) {
  cat("Frequency Table using count() for:", v, "\n")
  print(kidney_data %>% count(.data[[v]]))
}