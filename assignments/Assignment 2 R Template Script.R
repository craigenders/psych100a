# LOAD R PACKAGES ----

# load R packages
library(ggplot2)
library(psych)

# IMPORT DATA FROM EXTERNAL WEBSITE ----

# github url for raw data
filepath <- "https://raw.githubusercontent.com/craigenders/100a/main/Assignment2Data.csv"

# create data frame called assign2
assign2 <- read.csv(filepath, stringsAsFactors = T)

# ADD CODE BELOW ----