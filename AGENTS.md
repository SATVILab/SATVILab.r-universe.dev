# Maintaining the SATVI registry

- Review upstream availability before adding a source to `packages.json`. Preserve existing release tracking. For scientific forks and archived packages, document the exact revision, licence, authors, citations, local contributors and any change in analysis behavior.
- Keep historical project pins distinct from registry defaults. Compare Git revisions as well as versions. Never substitute a development branch or a same-name fork to make a restore pass.
- Check installation, namespace loading and representative analysis results in isolated libraries. See `tests/install.R`, `tests/analysis.R` and the cytometry workflow. Keep compatibility patches under `compat/` separate from registrations.
- After registry sync, check source and target binary indexes alongside job logs. A vignette failure can leave usable binaries. If a prerequisite was missing, verify it is published before retrying a dependent build. Record the exact platform, revision and warnings in the issue.
- Keep binary inventory and selective distribution in [r-binaries](https://github.com/SATVILab/r-binaries). Link to its catalogue and retain upstream sources whenever possible.
