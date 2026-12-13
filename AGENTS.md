# Maintaining the SATVI registry

- Review upstream availability before adding a source to `packages.json`. Preserve existing release tracking. For scientific forks and archived packages, document the exact revision, licence, authors, citations, local contributors and any change in analysis behavior.
- Keep historical project pins distinct from registry defaults. Compare Git revisions as well as versions. Never substitute a development branch or a same-name fork to make a restore pass.
- Check installation, namespace loading and representative analysis results in isolated libraries. See `tests/install.R`, `tests/analysis.R` and the cytometry workflow. Keep compatibility patches under `compat/` separate from registrations.
- After registry sync, check source and target binary indexes alongside job logs. A vignette failure can leave usable binaries. If a prerequisite was missing, verify it is published before retrying a dependent build. Record the exact platform, revision and warnings in the issue.
- Keep binary inventory and selective distribution in [r-binaries](https://github.com/SATVILab/r-binaries). Link to its catalogue and retain upstream sources whenever possible.

## Package selection

Data packages belong in this registry, including `MiguelRodo/DataTidyRodo`. Preserve its dataset-specific attribution and reuse terms. Avoid duplicating the original course packages. Keep `projrsimple`, `projcli`, `saver`, `repos`, `pipeline`, `analysispipeline`, `PipelineAnalysisACS` and `PipelineDataACSCytokines` out.

- Consider `DataTidyACSCyTOFFAUST`, `DataTidyACSCyTOFCytokinesTCells`, `DataTidyACSCyTOFCytokinesNKBCells`, `DataTidyACSRNASeq` and `DataTidy26VaccQFTDose` for registration once their source repositories are public. Verify the intended release, package identity and downloadable contents before registering. Leave repository visibility unchanged.
- For `DataTidyACSPepSeq`, public visibility alone is insufficient. Obtain and record explicit permission from collaborator John Altin before registration.
- For `DataTidyACSCyTOFPreprocess`, also verify a documented, working R download path for the processed files in a clean environment. Check the downloaded files against the manifest. A metadata-only installation or a command-line download alone is insufficient.
- Leave `OmicScan` out until the maintainers confirm the canonical upstream and its authority to distribute the package, replace the placeholder licence with valid licence metadata and publish a verified release from that source. Reassess eligibility at that point.

Use named package releases for release-tracked data. Verify that the selected tag's DESCRIPTION matches the registry package name and version. The historical `archive` tag in `DataTidy24TBVaccSexDiff` identifies a different package. Preserve it and use the correctly named releases starting with v1.14.1.
