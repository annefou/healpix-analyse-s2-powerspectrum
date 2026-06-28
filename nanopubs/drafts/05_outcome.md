# 05 — FORRT Replication Outcome

> Numbers below are read from `results/powerspectrum.json` (written by
> `notebooks/01_s2_powerspectrum.py`). Re-run the notebook and re-check before
> publishing — don't quote from memory.

## Field-by-field draft

### Short URI suffix for outcome ID (text input, required)

Slug, kebab-case.

```
s2-equal-area-healpix-outcome
```

### Plain-text label for the outcome (text input, required)

```
Sentinel-2 equal-area HEALPix power-spectrum outcome
```

### Search for a FORRT replication study (search/select, required)

URI of the Replication Study published in step 04. Pull from `nanopubs/PUBLISHED.md`.

```
<Study URI from PUBLISHED.md step 04>
```

### Repository URL (text input, required)

```
https://github.com/annefou/healpix-analyse-s2-powerspectrum
```

### Completion date (date picker, required)

```
2026-06-28
```

### Validation status (dropdown, required)

- [x] Validated
- [ ] PartiallySupported
- [ ] Contradicted

> Maps to CiTO intention in step 06: Validated → `confirms`. The equal-area
> property holds by construction of HEALPix, and the pipeline demonstrably
> produces a spectrum on equal-area cells.

### Confidence level (dropdown, required)

- [ ] VeryHighConfidence
- [ ] HighConfidence
- [x] Moderate
- [ ] LowConfidence
- [ ] VeryLowConfidence

> Moderate: a single scene and band, demonstrated end to end, but **without** a
> quantified side-by-side lon/lat baseline in this repo. The equal-area claim is
> guaranteed by the grid's construction rather than measured against a control.

### Describe the overall conclusion about the original claim (textarea, required)

```
The angular power spectrum of a Sentinel-2 scene can be computed end to end on an
equal-area HEALPix grid on the WGS84 ellipsoid with the GRID4EARTH stack
(healpix-geo + healpix-analyse). Because every HEALPix cell covers the same
surface area, the resulting spectrum carries none of the latitude-dependent area
weighting that a lon/lat grid would impose — supporting the claim by
construction. The spectrum shows the expected monotonic power-law fall-off with
spatial frequency, the signature of a natural surface-reflectance field.
```

### Describe the evidence that supports your conclusion (textarea, required)

Read directly from `results/`.

```
Configuration and result recorded in results/powerspectrum.json:
- scene S2A_22WEV_20190723, band B04 (red, 10 m), 256×256 px window (~2.6 km)
- equal-area HEALPix at depth 18 (nside = 262144), ellipsoid = WGS84
- field sampled at equal-area cell centres, then radially-averaged isotropic
  power spectrum computed with healpix-analyse `ps`
- the spectrum (results/powerspectrum.png) falls off monotonically with spatial
  frequency on a log–log axis (power-law behaviour), with no latitude-dependent
  amplitude term, because the cells are equal-area by construction.
```

### Describe what limits the conclusions of the study (textarea, optional)

```
The repo demonstrates the equal-area pipeline rather than quantifying the lon/lat
bias it avoids: no side-by-side lon/lat baseline spectrum is computed here, so
the bias magnitude is argued by construction, not measured. Single scene, single
band, single date; no atmospheric, cloud, or coastal effects; generalisation to
other sensors and to a controlled multi-latitude comparison is left to follow-up.
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 05,
then wire it into `ro-crate-metadata.json` (`citation`) and the grid4earth.eu card.
