# COMPASS compatibility experiment for R 4.6

[Issue #3](https://github.com/SATVILab/SATVILab.r-universe.dev/issues/3)
tracks the [failed upstream build](https://github.com/r-universe/bioc-release/actions/runs/46708807210/job/144764461745).
On Ubuntu 26.04 x86-64, R 4.6.2 and GCC 16, installing the unmodified
[Bioconductor 3.24 revision](https://github.com/bioc/COMPASS/tree/1388cc47b34e88176aa47689c9bd8997b37b1ea1)
fails in `src/mat2vec.c` with undeclared `DATAPTR` and `STRING_PTR`.
See also [RGLab/COMPASS#85](https://github.com/RGLab/COMPASS/issues/85).

The [standalone patch](r46.patch) uses the public integer, logical and real
accessors and reads and writes strings with `STRING_ELT` and `SET_STRING_ELT`.
It changes four C files used to reshape data. It leaves model code, package
metadata, the SATVI registry and all project pins unchanged. Apply it only
in a disposable library. A patched build reports the original version and
must stay out of shared caches and distribution channels.

## Registered compatibility build

The SATVI registry pins [MiguelRodo/COMPASS at 5df1241889a3fb5875354c4fa732fbae806a9605](https://github.com/MiguelRodo/COMPASS/tree/5df1241889a3fb5875354c4fa732fbae806a9605)
with a separate version, 1.52.0.9001. The fork carries the native compatibility
changes and regression tests. The [upstream PR](https://github.com/RGLab/COMPASS/pull/86)
targets the older RGLab master branch. The registry uses the Bioconductor
3.24 source line. The hosted comparison tests the registered revision directly.
To retire the fork, verify the official R 4.6 build and repeat the comparisons
before removing the entry. Keep previous project pins unchanged.

## Reproduce the original experiment

The [workflow](../../.github/workflows/compass-r46.yml) uses two clean
Linux jobs. To reproduce locally from the registry checkout, use fresh
writable libraries for each R version, install the hard dependencies listed
in each DESCRIPTION first, and transfer only `reference.rds` between runs.

With R 4.5, install the historical Comp24StimGate revision and write the
reference results.

```sh
git clone https://github.com/bioc/COMPASS.git historical
git -C historical checkout --detach 865b5b905e1a0411d2d226dee6cb6d081b5055d4
R CMD INSTALL historical
Rscript --vanilla compat/compass/compare.R baseline reference.rds
```

With R 4.6, apply the patch to a separate checkout.

```sh
git clone https://github.com/bioc/COMPASS.git candidate
git -C candidate checkout --detach 1388cc47b34e88176aa47689c9bd8997b37b1ea1
git -C candidate apply ../compat/compass/r46.patch
R CMD INSTALL candidate
Rscript --vanilla compat/compass/compare.R patched reference.rds
```

The local comparison used COMPASS 1.44.0 on R 4.5.3 (Debian 13) and patched
1.52.0 on R 4.6.2 (Ubuntu 26.04 under Apptainer). Both namespaces loaded.
Five fixtures covering integer, double, logical, character and factor data
matched exactly. The ten functionality and polyfunctionality scores for the
bundled CR fit had maximum absolute difference zero. The comparison allows
a tolerance of 1e-12 for scores. It does not exercise fresh stochastic model
fitting, Windows or macOS. The unregistered mat2vec helper is compile-tested.

## Attribution

COMPASS is by Lynn Lin, Kevin Ushey and Greg Finak, with contributions
from Raivo Kolde. See [the paper](https://doi.org/10.1038/nbt.3187) and
[upstream DESCRIPTION](https://github.com/bioc/COMPASS/blob/1388cc47b34e88176aa47689c9bd8997b37b1ea1/DESCRIPTION).
Preserve the Fred Hutchinson Cancer Research Center notices. The excerpts
and SATVI compatibility changes in the patch are under the upstream
[Artistic License 2.0](https://opensource.org/license/artistic-2-0).
The change is a local build experiment by Codex for SATVI.
