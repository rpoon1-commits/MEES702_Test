
rm(list = ls())


# 1 MC means ----
# One simulated sample, using known population parameters
one_mean <- function(n = 30) {
  mean(rnorm(n, mean = 78, sd = 14))
}


# MC = 1000
# Allows to generate the same random numbers
set.seed(702)
# replicate calculations 1000 times using function one_mean()
means <- replicate(1000, one_mean())
head(means)
length(means)



# without set.seed(), numbers are different
head(replicate(1000, one_mean()))


set.seed(702)
head(replicate(1000, one_mean()))
# different syntax to provide set.seed() to different functions and packages
# global base R set.seed() may not work all the time

# to protect oneself from randomness, increase repeats


# 2
mean(means)
sd(means)

# se = sd(x) / sqrt(n)
14 / sqrt(30)


#3
#do not set.seed() inside functions
bad_means <- replicate(10, {
  set.seed(702)
  one_mean()
})
mean(bad_means)
sd(bad_means)



# 2 MC t-test ----

one_ttest <- function(x) {
  # x = rnorm(n=15)
  x = rt(n = 15, df = 5)
  t.test(x)$p.value
}

set.seed(702)
t_res <- replicate(1000, {
  one_ttest()
})

# Empirical level of the test
mean(t_res < 0.05)


# Empirical power of the test
one_ttest <- function(x) {
  # x = rnorm(n=15)
  x = rt(n = 15, df = 5) + 1 # mean = 1
  t.test(x)$p.value
}

set.seed(702)
t_res <- replicate(1000, {
  one_ttest()
})

mean(t_res < 0.05)


# Empirical power of the test
one_ttest <- function(x) {
  # x = rnorm(n=15)
  x = rt(n = 15, df = 5) + 2 # mean = 2
  t.test(x)$p.value
}

set.seed(702)
t_res <- replicate(1000, {
  one_ttest()
})

mean(t_res < 0.05)


MC = 1000
t_res = numeric(MC)
set.seed(702)
for (i in 1:MC) {
  x = rt(n = 15, df = 5) + 2 # mean = 2
  t_res[i] = t.test(x)$p.value
  
  
}

set.seed(702)
t_res = sapply(1:MC, function(i) {
  x = rt(n = 15, df = 5) + 2 
  t.test(x)$p.value
})







