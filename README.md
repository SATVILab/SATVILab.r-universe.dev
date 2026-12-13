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

[packages.json](packages.json) tracks tagged releases with `*release` and pins selected sources to exact commits.

## Study datasets

After the [builds](https://satvilab.r-universe.dev/builds) succeed, install the data packages in R.

```r
install.packages(c("DataTidyGelaDURT", "DataTidyACSSoma", "DataTidyACSRISK6"),
                 repos = c("https://satvilab.r-universe.dev", "https://cloud.r-project.org"))
```

- [DataTidyGelaDURT](https://github.com/SATVILab/DataTidyGelaDURT) contains the processed data for the BCG vaccination study. For the original publication, use the [historical release](https://github.com/SATVILab/DataTidyGelaDURT/releases/tag/v1.0.0).
- [DataTidyACSSoma](https://github.com/SATVILab/DataTidyACSSoma) provides processed SOMAScan measurements from the Adolescent Cohort Study.
- [DataTidyACSRISK6](https://github.com/SATVILab/DataTidyACSRISK6) provides RISK6 scores from the same cohort.
- [DataTidyACSClinical](https://github.com/SATVILab/DataTidyACSClinical) provides clinical data for the cohort.
- [DataTidy24TBVaccSexDiff](https://github.com/SATVILab/DataTidy24TBVaccSexDiff) provides vaccine response data for the analysis of sex differences. Use v1.14.1 or later for the correct package identity.

These five packages track GitHub releases. Use the recorded revisions to reproduce historical analyses.

## Teaching datasets

[DataTidyRodo](https://github.com/MiguelRodo/DataTidyRodo/tree/39edf409fcced9f8d9cb116e41d125169a90acbf) 0.2.0 is pinned to a reviewed revision. Install it from the SATVILab universe with `install.packages("DataTidyRodo", repos = "https://satvilab.r-universe.dev")`. Consult the [source and reuse notes](https://github.com/MiguelRodo/DataTidyRodo/blob/39edf409fcced9f8d9cb116e41d125169a90acbf/LICENSE) for each dataset.

## Cytometry packages

Use [Bioconductor](https://bioconductor.org/install/) for flowCore,
flowWorkspace and the other maintained flow packages. Select the Bioconductor
release that matches R. For SATVI builds check [build status](https://satvilab.r-universe.dev/builds)
and the [package list](https://satvilab.r-universe.dev/packages) before installing.
A registry entry requests a build. It does not guarantee a binary for your system.

### COMPASS on R 4.6

For a **new** project on R 4.6 with Bioconductor 3.24, SATVI requests a
[compatibility build](https://github.com/MiguelRodo/COMPASS/tree/5df1241889a3fb5875354c4fa732fbae806a9605)
of COMPASS **1.52.0.9001**. The fork updates four native data reshaping
helpers for R 4.6. The statistical model is unchanged. The version suffix
distinguishes this build from Bioconductor 1.52.0. See the
[upstream fix](https://github.com/RGLab/COMPASS/pull/86) and
[comparison with a historical fit](compat/compass/README.md).

Once indexed, install the fork explicitly in a fresh library with jsonlite and BiocManager. Use
Bioconductor for its dependencies and check the selected revision.

```r
satvi <- "https://satvilab.r-universe.dev"
stopifnot(getRversion() >= "4.6", getRversion() < "4.7",
          as.character(BiocManager::version()) == "3.24")
info <- jsonlite::fromJSON(paste0(satvi, "/api/packages/COMPASS"))
stopifnot(info$Version == "1.52.0.9001",
          identical(info$RemoteSha, "5df1241889a3fb5875354c4fa732fbae806a9605"))
deps <- tools::package_dependencies("COMPASS", db = available.packages(repos = satvi))
BiocManager::install(deps$COMPASS, update = FALSE, ask = FALSE)
install.packages("COMPASS", repos = satvi, dependencies = FALSE)
stopifnot(as.character(packageVersion("COMPASS")) == info$Version,
          identical(packageDescription("COMPASS", fields = "RemoteSha"), info$RemoteSha))
```

For other releases prefer the matching upstream package. Remove the SATVI
repository when switching back, use a fresh library and compare results.
A newer fork can take priority even when its repository appears last.

For an existing analysis, restore the recorded versions and Git commits in exact
mode. Keep the original lockfile unchanged. Removing SATVI from the repository
list stops discovery there. Explicit Git pins still require access to the
original source or a compatible cached copy. See the
[restore guide](https://github.com/MiguelRodo/renvvv).

### Source decisions and credit

| Package | Audited source | Provider and constraints |
|---|---|---|
| MIMOSA | [Bioconductor 3.17, 1.38.0](https://github.com/bioc/MIMOSA/tree/477a1a320fcccbf7264aeb491d828de79b490c23) | Deprecated and removed in 3.18. Archive for historical use only. [RGLab trunk](https://github.com/RGLab/MIMOSA/tree/45b5147478b1ccc9e750483a526e53d6328b20a9) is 1.29.1. Requires Biobase, MCMCpack, modeest and RcppArmadillo. |
| MIMOSA2 | [RGLab 0.99.0.900](https://github.com/RGLab/MIMOSA2/tree/7d341920f84e86ba2b822aff1b2d101fe354c5ac) | Separate baseline model. Needs optimx, minqa, matrixStats, ggplot2 and data.table. |
| COMPASS | [Bioconductor 3.22, 1.48.0](https://github.com/bioc/COMPASS/tree/70d9f7d6a75f2835974dcb631f81913f068d4542) | The SATVI compatibility fork starts from the [3.24 source](https://github.com/bioc/COMPASS/tree/1388cc47b34e88176aa47689c9bd8997b37b1ea1) at 1.52.0, absent from the 3.24 index checked here. [RGLab master](https://github.com/RGLab/COMPASS/tree/ad7b452ca4fa2deac2269eccd4762772ed499fb2) is only 1.29.5. Requires pdist, BiocStyle and Rcpp. |
| scamp | [RGLab 0.5.0](https://github.com/RGLab/scamp/tree/ef0a40b911c42b9bb5d98969d7e8da0fd9e79224) | Native C++ via Rcpp. Install before faust. |
| faust | [SATVI 0.6.0](https://github.com/SATVILab/faust/tree/ece7bc5a4fecaa20976a036a4f7193584da2af48) | Analysis-changing fork. Requires scamp, flowCore and flowWorkspace including cytolib, RProtoBufLib and ncdfFlow. |

### Hosted build evidence

The [December 2026 build report](https://github.com/SATVILab/SATVILab.r-universe.dev/issues/1#issuecomment-7650664511)
verified MIMOSA, MIMOSA2, scamp and SATVI faust in the R 4.6.2 Linux
x86-64 index for Ubuntu 26.04. The four archives totalled 5,765,800
compressed bytes. MIMOSA and MIMOSA2 had vignette failures. Both scamp
and faust failed to build on Windows ARM64. R-devel faust checks also
failed. Check the target index and run an analysis test before relying
on an archive. The initial audit environment could read the index but
could not download the hosted files.

The registry licence covers this repository only. Preserve upstream notices and source offers
when redistributing binaries. Run `citation("packageName")` with each installed name.

- [MIMOSA](https://doi.org/10.1093/biostatistics/kxt024) by Greg Finak,
  MIT with the Fred Hutch licence file. MIMOSA2 by Greg Finak, GPL-3.
- [COMPASS](https://doi.org/10.1038/nbt.3187) by Lynn Lin, Kevin Ushey and
  Greg Finak, with heatmap contributions from Raivo Kolde, Artistic-2.0.
- [SCAMP](https://arxiv.org/abs/1807.10328) and
  [FAUST](https://doi.org/10.1016/j.patter.2021.100372) by Evan Greene,
  GPL-3 or later. Retain the FAUST LICENSE and upstream credits for Ckmeans.1d.dp,
  diptest, ftnonpar and lmom in both source trees.

### Why faust needs an explicit choice

The SATVI fork descends from [RGLab 0.5.5](https://github.com/RGLab/FAUST/tree/f900614e98b3fb39c55c9b4f47f632cba4a9bd20).
Sian Wood implemented post-selection supervision including multiple gates per
marker. **By default, boundaries are clipped to the 10th and 90th percentiles
across samples.** This can change cell assignments. Sian Wood also corrected
logical coercion and documented supervision. Miguel Rodo fixed a logical length
comparison, adjusted vignette error handling and bumped the version. These
maintenance edits are distinct from the statistical change. The registry adds
no patches. Review [the complete diff](https://github.com/SATVILab/faust/compare/f900614e98b3fb39c55c9b4f47f632cba4a9bd20...ece7bc5a4fecaa20976a036a4f7193584da2af48).

Use a fresh library for each comparison. To return to upstream, select its
commit explicitly, restart R and rerun the analysis from the original inputs.
Do not reuse gates or cached analysis outputs from the other implementation.

```r
# With pak installed, choose a single implementation.
pak::pkg_install(c(
  "RGLab/scamp@ef0a40b911c42b9bb5d98969d7e8da0fd9e79224",
  "RGLab/FAUST@f900614e98b3fb39c55c9b4f47f632cba4a9bd20"
))
# For SATVI behaviour substitute SATVILab/faust@ece7bc5a4fecaa20976a036a4f7193584da2af48.
```

The CompACSCyTOFTCells profiles at `8ed33b3` include COMPASS 1.36.2,
MIMOSA 1.36.0 and MiguelRodo/faust 0.5.5 (`f32a65a`). Comp24StimGate
at `3c8376f` uses COMPASS 1.44.0, RGLab/MIMOSA 1.29.1 (`45b5147`) and
RGLab/FAUST 0.5.5 (`f900614`). Both faust environments pin scamp `ef0a40b`.
Version strings alone cannot distinguish these faust revisions.

### Verification

[CI](.github/workflows/cytometry.yml) runs separate source and analysis checks
for each package. To repeat in a disposable R library with pak and jsonlite,
replace `MIMOSA2` with any row name above.

```sh
Rscript --vanilla tests/install.R MIMOSA2
Rscript --vanilla tests/analysis.R MIMOSA2
```

On Debian 13 x86-64 with R 4.5.3, local source installs and namespace loads
passed for MIMOSA 1.38.0, MIMOSA2 0.99.0.900, COMPASS 1.48.0 and scamp
0.5.0. Checks cover posterior FDR, simulated cell counts, functionality
scores and seeded clustering. [Ubuntu 24.04 CI with R 4.5](https://github.com/SATVILab/SATVILab.r-universe.dev/actions/runs/48960708247)
passed all five install and analysis checks, including the SATVI fork at the
revision above. Its regression test verifies default and per-gate clipping
through the installed namespace. No macOS, Windows or published R-universe
binary is certified by these checks.

Historical checks used each package's locked revision with the same
[analysis assertions](tests/analysis.R). Each row measures elapsed time for
a source install into a fresh target library and a separate R session for
the analysis. Dependencies were already installed. The builds ran alongside
other jobs with reduced compiler optimization. These timings exclude
the rest of the historical environments.

| Analysis | Package | Upstream commit | Seconds | Result |
|---|---|---|---:|---|
| CompACSCyTOFTCells | MIMOSA 1.36.0 | [aedd0eb](https://github.com/bioc/MIMOSA/commit/aedd0eb3ed921fe6ec05bf7b6b8d4da017da2eb6) | 131 | FDR passed |
| CompACSCyTOFTCells | COMPASS 1.36.2 | [920d377](https://github.com/bioc/COMPASS/commit/920d377ea958ea1441e02e7c993ac33482c72eac) | 145 | Scores passed |
| Comp24StimGate | MIMOSA 1.29.1 | [45b5147](https://github.com/RGLab/MIMOSA/commit/45b5147478b1ccc9e750483a526e53d6328b20a9) | 164 | FDR passed |
| Comp24StimGate | COMPASS 1.44.0 | [865b5b9](https://github.com/bioc/COMPASS/commit/865b5b905e1a0411d2d226dee6cb6d081b5055d4) | 96 | Scores passed |
