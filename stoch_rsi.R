# Stochastic RSI: %K = SMA of normalised RSI, %D = SMA of %K
# Depends on rsi.R and sma.R
if (!exists("rsi")) source("rsi.R")
if (!exists("sma")) source("sma.R")
# Usage: stoch_rsi(data, period = 14, k_period = 3, d_period = 3)
stoch_rsi <- function(data, period, k_period, d_period) {
  # Calculate the RSI
  rsi_values <- rsi(data, period)
  valid_rsi  <- rsi_values[!is.na(rsi_values)]    # leading NAs cannot be used
  if (length(valid_rsi) < k_period + d_period - 1) {
    warning("Not enough data: need at least period + k_period + d_period - 1 points. Returning empty lines.")
    return(list(k_line = numeric(0), d_line = numeric(0)))
  }
  # Calculate the StochRSI (normalise RSI to 0..1)
  min_rsi <- min(valid_rsi)
  max_rsi <- max(valid_rsi)
  if (max_rsi == min_rsi) {
    k_values <- rep(0, length(valid_rsi))          # flat RSI: avoid 0/0
  } else {
    k_values <- (valid_rsi - min_rsi) / (max_rsi - min_rsi)
  }
  # Calculate the %K line (StochRSI)
  k_line <- sma(k_values, k_period)
  # Calculate the %D line (simple moving average of %K)
  d_line <- sma(k_line, d_period)
  # Return the %K and %D lines as a list
  result <- list(k_line = k_line, d_line = d_line)
  return(result)
}
