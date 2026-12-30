# Runs every example from the assignment and checks results against base R.
# Run from this folder:  source("run_all_tests.R")
for (f in c("sma.R","ema.R","macd.R","stdev.R","linreg.R","rsi.R",
            "stoch_rsi.R","crossover.R","crossunder.R")) source(f)

d1 <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)
cat("SMA(3):\n");   print(sma(d1, 3))
stopifnot(isTRUE(all.equal(sma(d1, 3), as.numeric(stats::filter(d1, rep(1/3, 3), sides = 1))[3:9])))
cat("EMA(3):\n");   print(ema(d1, 3))
cat("MACD(3,5,2):\n"); print(macd(c(100,105,110,115,120,125,130), 3, 5, 2))
cat("stdev:\n");    print(stdev(d1))
stopifnot(isTRUE(all.equal(stdev(d1), sd(d1) * sqrt((length(d1) - 1) / length(d1)))))
lr <- linreg(d1, 5, 0); cat("linreg(5,0):\n"); print(lr)
stopifnot(isTRUE(all.equal(unname(coef(lm(tail(d1, 5) ~ seq_len(5)))), c(lr$intercept, lr$slope))))
d2 <- c(45, 50, 48, 55, 52, 49, 58, 60, 65, 62)
cat("RSI(5):\n");   print(rsi(d2, 5))
cat("StochRSI(14,3,3) on 10 points (expect warning, too short):\n")
print(suppressWarnings(stoch_rsi(d2, 14, 3, 3)))
set.seed(1); d3 <- cumsum(rnorm(60)) + 100
cat("StochRSI(14,3,3) on 60 points:\n"); print(lapply(stoch_rsi(d3, 14, 3, 3), round, 3))
a1 <- c(10,12,15,20,18,22,25,24,21); a2 <- c(18,20,22,18,15,12,10,11,13)
cat("crossover:\n");  print(crossover(a1, a2))
cat("crossunder:\n"); print(crossunder(a1, a2))
cat("\nAll checks passed.\n")
