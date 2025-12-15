# -------------------------------------------
# Pepper Production (West Java) - Descriptive Analysis
# -------------------------------------------

pepper_data <- read.csv("pepper_west_java.csv",
                        header = TRUE,
                        stringsAsFactors = FALSE)

head(pepper_data)
str(pepper_data)

# Clean column names
colnames(pepper_data) <- make.names(colnames(pepper_data))

# Descriptive statistics
summary(pepper_data)

# Detailed descriptive statistics
describe(pepper_data)