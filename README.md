# BDA400 Assignment 5: Technical Analysis using R, Development Phase

**Student:** Shirish Patel
**Repository:** https://github.com/shirishfca1952-cmd/TechnicalAnalysisA05

One R file per indicator, built with base R only (no TTR or other libraries),
following the templates and pseudocode in the handout.

|File|Function|
|-|-|
|`sma.R`|`sma(data, period)`|
|`ema.R`|`ema(data, period)`|
|`macd.R`|`macd(data, short\_period, long\_period, signal\_period)` (sources `ema.R`)|
|`stdev.R`|`stdev(data)`|
|`linreg.R`|`linreg(regressionSource, regressionLength, regressionOffset)`|
|`rsi.R`|`rsi(data, period)`|
|`stoch\_rsi.R`|`stoch\_rsi(data, period, k\_period, d\_period)` (sources `rsi.R`, `sma.R`)|
|`crossover.R`|`crossover(arr1, arr2)`|
|`crossunder.R`|`crossunder(arr1, arr2)`|
|`run\_all\_tests.R`|runs every handout example and cross-checks against base R|

## Run

```r
setwd("<repo folder>")
source("run\_all\_tests.R")   # prints each result, ends with "All checks passed."
```

See `ShirishPatel\_BDA400\_A05\_Explanations.docx` for how each function works.

