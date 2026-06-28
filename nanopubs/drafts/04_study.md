# 04 — FORRT Replication Study

**Form heading:** *"Describe a reproduction or replication study"*

## Field-by-field draft

### Short URI suffix for study ID (text input, required)

Slug, kebab-case.

```
s2-equal-area-healpix-study
```

### Label/name of replication study (text input, required)

```
Angular power spectrum of a Sentinel-2 scene on equal-area HEALPix
```

### Study type (dropdown, required)

- [ ] Reproduction Study (same methodology, same tools)
- [x] Replication Study (different methodology / novel application)
- [ ] Reproduction/Replication Study (both)

### Search for a FORRT claim (search/select, required)

URI of the Claim published in step 03. Pull from `nanopubs/PUBLISHED.md`.

```
<Claim URI from PUBLISHED.md step 03>
```

### Describe what part of the claim is reproduced/replicated (textarea, required)

The **scope** — which aspect, what is in/out of scope. Not method, not results.

```
Whether the equal-area property of a HEALPix grid yields an angular power
spectrum of an optical satellite scene that is free of the latitude-dependent
area weighting a lon/lat grid imposes. In scope: a single regional Sentinel-2
L2A reflectance window analysed end to end on equal-area HEALPix. Out of scope:
a fully quantified side-by-side lon/lat baseline, multi-scene statistics,
atmospheric/cloud effects, and other sensors.
```

### Describe how the claim is reproduced/replicated (textarea, required)

The **method** in plain prose. Configuration values OK; numerical results not.

```
Read a window of Sentinel-2 L2A band B04 directly from the public AWS
Cloud-Optimized GeoTIFF archive. Compute the window's lon/lat bounding box and
tile it with HEALPix cells on the WGS84 ellipsoid at depth 18 using GRID4EARTH
healpix-geo (make_healpix_rectangle_from_lonlat / zone_coverage). Sample the
reflectance at each equal-area cell centre, resample to a regular grid, apodise
with a Tukey window, and compute the radially-averaged isotropic power spectrum
with GRID4EARTH healpix-analyse (ps). Because every HEALPix cell covers the same
surface area, the spectrum carries no latitude-dependent area weighting. The
whole pipeline is orchestrated by a Snakemake workflow and runs from the public
COG in seconds.
```

### Describe any deviations from original methodology (textarea, optional)

```
Question-rooted: there is no prior equal-area-HEALPix power-spectrum pipeline for
Sentinel-2 to deviate from. This is a fresh application of the equal-area
approach using the GRID4EARTH stack.
```

### Search keywords (Wikidata) (multi-select, optional)

Provide labels, not QIDs.

```
HEALPix; Sentinel-2; remote sensing; power spectrum; equal-area map projection
```

### Search discipline (Wikidata) (search, optional)

```
Earth observation
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 04.
