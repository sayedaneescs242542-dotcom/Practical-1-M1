
heart_data <- read.csv("Heart_Disease_Prediction.csv",
                       header = TRUE,
                       stringsAsFactors = FALSE)

head(heart_data)
str(heart_data)

# Clean column names
colnames(heart_data) <- make.names(colnames(heart_data))

# Descriptive statistics
summary(heart_data)

# Detailed descriptive statistics
if (!require(psych)) {
  install.packages("psych")
  library(psych)
}
describe(heart_data)
