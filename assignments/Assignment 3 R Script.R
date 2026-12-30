# true population statistics and sample size
population_mean <- 16
population_sd <- 11.44
sample_N <- 299

###################################
# do not modify the code below
###################################

# initialize dataset to store the means
estimates <- rep(NA, 100000)

# create 100000 random samples and get 100000 sample means
for(s in 1:100000){
  # create a sample of N scores
  sampledata <- rnorm(n = sample_N, mean = population_mean, sd = population_sd)
  # save the sample mean
  estimates[s] <- mean(sampledata)
}

# graph 25000 sample means
hist(estimates,
     main = paste("\n100000 Sample Means from a Normal Population\n",
                  paste("Mean of Sample Means =", round(mean(estimates), 2)), "\n",
                  paste("Std. Dev. of Sample Means (Standard Error) =", round(sd(estimates), 2))),
     xlab = 'Simulated Depression Means',
     xlim = c(12,20),
     breaks = 1000,
     ylab = 'Number of Samples',
     ylim = c(0,500))