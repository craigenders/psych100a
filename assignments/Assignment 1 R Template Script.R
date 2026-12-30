# LOAD R PACKAGES ----

# load R packages
library(ggplot2)
library(psych)
library(summarytools)

# IMPORT DATA FROM EXTERNAL WEBSITE ----

# github url for raw data
filepath <- 'https://raw.githubusercontent.com/craigenders/100a/main/Assignment1Data.csv'

# create data frame called assign1
assign1 <- read.csv(filepath, stringsAsFactors = T)

# ADD CODE BELOW ----
