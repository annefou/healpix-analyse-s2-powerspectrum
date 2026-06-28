# 01 — PICO Research Question (question-rooted, comparative)

**Form heading:** *"PICO Research Question — Define a research question using the PICO framework (Population, Intervention, Comparator, Outcome)"*

## Field-by-field draft

### Short ID (text input, required)

Slug becomes part of the nanopub URI. Use kebab-case.

```
equal-area-healpix-power-spectrum
```

### Research Question Title (text input, required)

10-200 characters.

```
Does equal-area HEALPix gridding remove latitude bias from the power spectrum of satellite imagery?
```

### Complete Research Question (textarea, required)

One coherent sentence/paragraph that names P, I, C, O inline.

```
For Earth-observation satellite imagery (Population), does computing the angular
power spectrum on an equal-area HEALPix grid (Intervention), compared with a
regular geographic lon/lat grid (Comparator), remove the latitude-dependent area
bias in the spectral amplitude (Outcome)?
```

### Question Type (radio button, required)

- [ ] Causation
- [ ] Descriptive
- [x] Effectiveness
- [ ] Experience
- [ ] Prediction

### Population (P) (textarea, required)

Discipline-level concept — not implementation.

```
Earth-observation optical satellite imagery (multispectral surface-reflectance
scenes) at regional scale.
```

### Intervention (I) (textarea, required)

```
Angular power spectrum analysis performed on an equal-area HEALPix tessellation
of the sphere defined on the WGS84 ellipsoid.
```

### Comparison (C) (textarea, required)

```
The same analysis on a regular geographic latitude/longitude grid, whose cells
shrink in surface area towards the poles.
```

### Outcome (O) (textarea, required)

What kind of measurement, not the value.

```
Presence or absence of a latitude-dependent bias in the spectral amplitude /
power as a function of spatial scale.
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 01.
