# Run from the registry checkout after installing the packages in a clean R library.
check_package <- function(package) {
  stopifnot(requireNamespace(package, quietly = TRUE))
  message(package, " ", packageVersion(package), " from ", find.package(package))
  set.seed(42)

  if (package == "MIMOSA2") {
    # Beta(1,1) gives each of the ten outcomes the same probability.
    extremes <- MIMOSA2::bbll(c(0, log(2)), n = c(9, 9), k = c(0, 9))
    stopifnot(isTRUE(all.equal(extremes, rep(-log(10), 2))))
    simulated <- MIMOSA2::simulate_MIMOSA2(P = 100)
    stopifnot(length(simulated$truth) == 100L)
    for (group in colnames(simulated$Ntot)) {
      counts <- simulated[[group]]
      stopifnot(length(counts) == 100L, all(counts >= 0),
                all(counts <= simulated$Ntot[, group]))
    }
  } else if (package == "scamp") {
    result <- scamp::scamp(as.matrix(iris[, 1:4]), numberIterations = 2,
                           numberOfThreads = 1, randomSeed = 456789,
                           clusterOutputString = tempfile())
    stopifnot(length(result$RunOffVote) == nrow(iris), !anyNA(result$RunOffVote),
              length(unique(result$RunOffVote)) > 1)
  } else if (package == "MIMOSA") {
    q <- MIMOSA::fdr(cbind(c(.8, .1), c(.2, .9)))
    stopifnot(isTRUE(all.equal(q, c(.45, .1))))
  } else if (package == "COMPASS") {
    data("COMPASS", package = "COMPASS", envir = environment())
    scores <- COMPASS::FunctionalityScore(CR)
    stopifnot(length(scores) > 1L, all(is.finite(scores)), all(scores >= 0 & scores <= 1))
  } else if (package == "faust") {
    # Exercise the SATVI change directly, independent of the stochastic forest.
    project <- tempfile()
    meta <- file.path(project, "faustData", "metaData")
    gates <- file.path(project, "faustData", "gateData")
    dir.create(meta, recursive = TRUE)
    dir.create(gates)
    saveRDS("root", file.path(meta, "sanitizedCellPopStr.rds"))
    saveRDS(list(CD4 = list(c(0, 1), c(.2, .8))), file.path(meta, "selectionList.rds"))
    original <- lapply(0:10, function(x) c(x, x + 20))
    saveRDS(list(CD4 = original, CD8 = original), file.path(gates, "root_resListPrep.rds"))
    reconcile <- getFromNamespace(".superviseReconciliation", "faust")
    reconcile(project, FALSE)
    adjusted <- readRDS(file.path(gates, "root_resList.rds"))
    stopifnot(all(adjusted$CD4[[1]] == c(0, 22)),
              all(adjusted$CD4[[11]] == c(10, 28)),
              all(adjusted$CD8[[1]] == c(1, 21)),
              all(adjusted$CD8[[11]] == c(9, 29)))
  } else {
    stop("Unknown package ", package)
  }
}

packages <- commandArgs(trailingOnly = TRUE)
stopifnot(length(packages) > 0L)
for (package in packages) check_package(package)
