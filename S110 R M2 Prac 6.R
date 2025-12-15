# Read data
jobs <- read.csv("Data_Science_jobs.csv",
                 header = TRUE,
                 stringsAsFactors = FALSE)

# View data
head(jobs)
str(jobs)

# Clean column names
colnames(jobs) <- make.names(colnames(jobs))

# Replace "N/A" with NA
jobs[jobs == "N/A"] <- NA

# Clean salary column (remove symbols, keep numbers)
jobs$salary_clean <- as.numeric(gsub("[^0-9]", "", jobs$salary))

# Summary statistics
summary(jobs)
summary(jobs$salary_clean)

# Count of job types
table(jobs$job_type)

# Top 5 job locations
sort(table(jobs$location), decreasing = TRUE)[1:5]