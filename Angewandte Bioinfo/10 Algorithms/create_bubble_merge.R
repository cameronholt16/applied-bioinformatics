# Replacement for B.Bio.113 Uebung 10: bubble_merge.RData
# These are independently written, standard implementations,
# NOT the original Goettingen course functions.
# Run this file with Source in RStudio. It creates bubble_merge.RData
# in your current working directory, containing the three functions.

bubblesort <- function(x) {
  n <- length(x)
  if (n < 2L) return(x)

  for (pass in seq_len(n - 1L)) {
    for (j in seq_len(n - pass)) {
      if (x[j] > x[j + 1L]) {
        temp <- x[j]
        x[j] <- x[j + 1L]
        x[j + 1L] <- temp
      }
    }
  }
  x
}

# Merge two already-sorted numeric vectors into one sorted numeric vector.
ms_merge <- function(left, right) {
  n_left <- length(left)
  n_right <- length(right)
  result <- numeric(n_left + n_right)
  i <- 1L
  j <- 1L

  for (k in seq_along(result)) {
    if (i > n_left) {
      result[k] <- right[j]
      j <- j + 1L
    } else if (j > n_right) {
      result[k] <- left[i]
      i <- i + 1L
    } else if (left[i] <= right[j]) {
      result[k] <- left[i]
      i <- i + 1L
    } else {
      result[k] <- right[j]
      j <- j + 1L
    }
  }
  result
}

mergesort <- function(x) {
  n <- length(x)
  if (n < 2L) return(x)

  mid <- n %/% 2L
  left <- mergesort(x[seq_len(mid)])
  right <- mergesort(x[seq.int(mid + 1L, n)])
  ms_merge(left, right)
}

# Save exactly the three function objects required by Exercise 2(a).
save(bubblesort, mergesort, ms_merge, file = "bubble_merge.RData")
cat("Created:", file.path(getwd(), "bubble_merge.RData"), "\n")
