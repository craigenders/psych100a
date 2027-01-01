# ---------------------------------------------------------------------
# ASSIGNMENT 3: SAMPLING ERROR SIMULATION
# ---------------------------------------------------------------------

# The sample size below is the only thing you will change. To run the
# simulation, click Source (or select all of the code and click Run).

# SAMPLE SIZE ----

sample_N <- 939       # number of children in each sample

# ---------------------------------------------------------------------
# **** DO NOT ALTER THE CODE BELOW THIS LINE ****
# ---------------------------------------------------------------------

# POPULATION VALUES ----

pop_mean <- 27        # population mean
pop_sd <- 10.10       # population standard deviation

# GRAPH SETTINGS ----

# held constant so the histograms can be compared directly
plot_halfwidth <- 5   # horizontal axis half-width
bin_width <- 0.05     # histogram bin width
plot_maxcount <- 8000 # vertical axis maximum

# SIMULATION ----

# create an empty vector to hold the 100,000 sample means
samplemeans <- rep(0, 100000)

# makes the results identical every time the simulation is run
set.seed(250)

# draw a sample, compute its mean, and store the mean; repeat 100,000 times
for(s in 1:100000){
  sampledata <- rnorm(n = sample_N, mean = pop_mean, sd = pop_sd)
  samplemeans[s] <- mean(sampledata)
}

# graph the 100,000 sample means
hist(samplemeans,
     breaks = seq(pop_mean - 50, pop_mean + 50, by = bin_width),
     xlim = c(pop_mean - plot_halfwidth, pop_mean + plot_halfwidth),
     ylim = c(0, plot_maxcount),
     main = paste('100,000 Sample Means From Samples of', sample_N, 'Children'),
     xlab = 'Sample Means')

legend('topright', bty = 'n',
       legend = c(paste('N =', sample_N),
                  paste('Mean of the sample means =', format(round(mean(samplemeans), 2), nsmall = 2)),
                  paste('SD of the sample means =', format(round(sd(samplemeans), 2), nsmall = 2)),
                  paste('Standard error formula =', format(round(pop_sd / sqrt(sample_N), 2), nsmall = 2))))
