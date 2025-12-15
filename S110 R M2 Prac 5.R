# Load required libraries
library(psych)
library(dplyr)

# Read the dataset
airline_data <- read.csv("Airline_Delay_Cause.csv",
                         header = TRUE,
                         stringsAsFactors = FALSE)

# Clean column names
colnames(airline_data) <- make.names(colnames(airline_data))

# Display structure and summary
str(airline_data)
summary(airline_data)
describe(airline_data)

# Independent Two-Sample T-Test
# Grouping Variable: Month (5 vs 6)
# Test Variable: carrier_delay

# Filter data for two independent groups
ttest_data <- airline_data %>%
  filter(month %in% c(5, 6))

# Perform independent t-test
t_test_result <- t.test(carrier_delay ~ month,
                        data = ttest_data,
                        var.equal = FALSE)

# Display result
print(t_test_result)

# If p-value < 0.05 -> Significant difference
# If p-value >= 0.05 -> No significant difference