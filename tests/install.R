# Install from the same immutable refs as the registry. Never follow a default
# branch, even when the source repository publishes a newer package version.
package <- commandArgs(trailingOnly = TRUE)
stopifnot(length(package) == 1L)
registry <- jsonlite::read_json("packages.json", simplifyVector = TRUE)

# Test this analysis-changing fork before adding it to packages.json.
if (!"faust" %in% registry$package) {
  registry <- rbind(registry, data.frame(
    package = "faust", url = "https://github.com/SATVILab/faust",
    branch = "ece7bc5a4fecaa20976a036a4f7193584da2af48"
  ))
}

if (package == "COMPASS") {
  pak::pkg_install("bioc::COMPASS", ask = FALSE)
} else {
  targets <- if (package == "faust") c("scamp", package) else package
  sources <- vapply(targets, function(name) {
    record <- registry[registry$package == name, ]
    stopifnot(nrow(record) == 1L, grepl("^[0-9a-f]{40}$", record$branch),
              grepl("^https://github.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", record$url))
    paste0(sub("^https://github.com/", "", record$url), "@", record$branch)
  }, character(1))
  pak::pkg_install(unname(sources), ask = FALSE)
  for (name in targets) {
    sha <- packageDescription(name, fields = "RemoteSha")
    stopifnot(identical(sha, registry$branch[registry$package == name]))
  }
}
