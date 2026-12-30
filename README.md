# BDA400 Assignment 5: Technical Analysis using R, Development Phase

**Student:** Mandar Patel
**Repository:** <add your public GitHub URL here>

One R file per indicator, built with base R only (no TTR or other libraries),
following the templates and pseudocode in the handout.

| File | Function |
|---|---|
| `sma.R` | `sma(data, period)` |
| `ema.R` | `ema(data, period)` |
| `macd.R` | `macd(data, short_period, long_period, signal_period)` (sources `ema.R`) |
| `stdev.R` | `stdev(data)` |
| `linreg.R` | `linreg(regressionSource, regressionLength, regressionOffset)` |
| `rsi.R` | `rsi(data, period)` |
| `stoch_rsi.R` | `stoch_rsi(data, period, k_period, d_period)` (sources `rsi.R`, `sma.R`) |
| `crossover.R` | `crossover(arr1, arr2)` |
| `crossunder.R` | `crossunder(arr1, arr2)` |
| `run_all_tests.R` | runs every handout example and cross-checks against base R |

## Run
```r
setwd("<repo folder>")
source("run_all_tests.R")   # prints each result, ends with "All checks passed."
```
See `MandarPatel_BDA400_A05_Explanations.docx` for how each function works.
