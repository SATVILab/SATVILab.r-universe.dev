# Compare the same fit and reshape inputs in separate, clean R sessions.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 2L, args[1] %in% c("baseline", "patched", "registered"))
baseline <- args[1] == "baseline"
expected <- switch(args[1], baseline = "1.44.0", patched = "1.52.0", registered = "1.52.0.9001")
stopifnot(requireNamespace("COMPASS", quietly = TRUE),
          as.character(packageVersion("COMPASS")) == expected)
message(R.version.string, " / COMPASS ", expected)

data("COMPASS", package = "COMPASS")
scores <- list(functionality = COMPASS::FunctionalityScore(CR),
               polyfunctionality = COMPASS::PolyfunctionalityScore(CR))
stopifnot(all(lengths(scores) > 1L), all(is.finite(unlist(scores))))

melt <- getFromNamespace("melt_", "COMPASS")
inputs <- list(integer = c(1L, NA_integer_), real = c(0.25, NA_real_),
               logical = c(TRUE, NA), character = c("CD4+", NA_character_))
results <- lapply(inputs, function(x) {
  m <- cbind(a = x, b = rev(x))
  rownames(m) <- c("s1", "s2")
  d <- data.frame(id = x, a = x, b = rev(x), stringsAsFactors = FALSE)
  long <- melt(d, id.vars = "id")
  mat <- melt(m)
  transposed <- COMPASS::transpose_list(list(x, rev(x)))
  stopifnot(identical(long$value, c(x, rev(x))),
            identical(long$id, rep(x, 2L)),
            identical(mat$value, c(x, rev(x))),
            identical(transposed, list(x, rev(x))))
  list(long, mat, transposed)
})
results$factor <- melt(data.frame(id = factor(c("A", "B")),
                                  a = factor(c("high", "low")),
                                  b = factor(c("low", "high"))), id.vars = "id")
stopifnot(identical(results$factor$value, c("high", "low", "low", "high")))
if (baseline) {
  saveRDS(list(scores = scores, results = results), args[2])
} else {
  reference <- readRDS(args[2])
  stopifnot(identical(results, reference$results),
            isTRUE(all.equal(scores, reference$scores, tolerance = 1e-12)))
  message("Matched ", length(results), " reshape fixtures and ",
          length(unlist(scores)), " scores. Maximum absolute difference ",
          max(abs(unlist(scores) - unlist(reference$scores))))
}
