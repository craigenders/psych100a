# LOAD R PACKAGES ----

# load R packages
library(ggplot2)
library(psych)
library(Rmisc)

# IMPORT DATA FROM EXTERNAL WEBSITE ----

# github url for raw data
filepath <- 'https://raw.githubusercontent.com/craigenders/psych100a/main/data/Discrimination.csv'

# create data frame called assign4
assign4 <- read.csv(filepath, stringsAsFactors = T)

# convert Female to a factor with labels
assign4$Female <- factor(assign4$Female, levels = c(0, 1), labels = c('Male', 'Female'))

# ADD CODE BELOW ----
