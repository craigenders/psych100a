# LOAD R PACKAGES ----

# load R packages
library(psych)

# IMPORT DATA FROM EXTERNAL WEBSITE ----

# github url for raw data
filepath <- "https://raw.githubusercontent.com/craigenders/100a/main/AssignPairedTestData.csv"

# create data frame called assign2
assign4 <- read.csv(filepath, stringsAsFactors = T)

# ADD CODE BELOW ----