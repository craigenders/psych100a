# LOAD R PACKAGES ----

# load R packages
library(ggplot2)
library(psych)

# IMPORT DATA FROM EXTERNAL WEBSITE ----

# github url for raw data
filepath <- 'https://raw.githubusercontent.com/craigenders/psych100a/main/data/ADHD.csv'

# create data frame called assign2
assign2 <- read.csv(filepath, stringsAsFactors = T)

# convert ADHD to a factor with labels
assign2$ADHD <- factor(assign2$ADHD, levels = c(0, 1), labels = c('Control', 'ADHD'))

# ADD CODE BELOW ----