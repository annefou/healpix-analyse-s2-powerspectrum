# 07 — Research Software (optional layer)

**Form heading:** *"Research Software — Describe research software with metadata including repository, supporting publications, and related resources."*

> Scope rule: this describes a **reusable** software artefact, not this one-off
> demo repo. The reusable tool exercised here is the GRID4EARTH `healpix-analyse`
> library (differentiable HEALPix signal analysis). Draft this only after the
> six-step chain is published; it cites back to the FORRT Claim (step 03).

## Field-by-field draft

### URI of published software (text input, required)

Zenodo concept DOI URL preferred; GitHub URL otherwise.

```
https://github.com/GRID4EARTH/healpix-analyse
```

### Software Title (text input, required)

```
GRID4EARTH healpix-analyse
```

### Repository URL (text input, required)

```
https://github.com/GRID4EARTH/healpix-analyse
```

### Research Project (text input, optional)

Back-link to the FORRT Claim URI (step 03). Pull from `nanopubs/PUBLISHED.md`.

```
<Claim URI from PUBLISHED.md step 03>
```

### License (text input, optional)

```
https://spdx.org/licenses/MIT.html
```

### Related Datasets (repeatable group, optional)

```
Sentinel-2 L2A scene S2A_22WEV_20190723 — https://registry.opendata.aws/sentinel-2-l2a-cogs/
```

### Related Publications (repeatable group, optional)

```
HEALPix (Górski et al. 2005) — https://doi.org/10.1086/427976
This research object (v0.1.0) — https://doi.org/10.5281/zenodo.21000097
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 07.
