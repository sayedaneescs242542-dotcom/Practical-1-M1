# Read Disaster CSV file
disaster_data <- read.csv("Disaster_event.csv",
                          header = TRUE,
                          stringsAsFactors = FALSE)

# View first 6 rows of the dataset
head(disaster_data)

# Check structure of the dataset
str(disaster_data)

# Clean column names
# (Removes spaces and special characters)
colnames(disaster_data) <- make.names(colnames(disaster_data))

# View column names after cleaning
colnames(disaster_data)


# Create cross-tabulation using table()


# Two-way table: Disaster Type vs Severity
table(disaster_data$Disaster.Type,
      disaster_data$Severity)


# Another cross-tabulation example


# Two-way table: Disaster Type vs Region
table(disaster_data$Disaster.Type,
      disaster_data$Region)


# Display frequency distribution for verification


# Single variable frequency tables
table(disaster_data$Disaster.Type)
table(disaster_data$Region)
