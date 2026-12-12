# SATVILab on R-universe

[Browse packages](https://satvilab.r-universe.dev/packages) · [Build status](https://satvilab.r-universe.dev/builds)

Install `projr` and its dependencies from R-universe and CRAN.

```r
install.packages("projr", repos = c(
  "https://satvilab.r-universe.dev",
  "https://cloud.r-project.org"
))
```

## Package sources

[packages.json](packages.json) tracks the latest GitHub release with `*release`.

The five `Utils` packages track their default branches because they have no
GitHub releases. `DataTidy19RodoVaccComp` also tracks its default branch
because the archive release omits required imports. Switch these entries
to `*release` once suitable releases are available.
