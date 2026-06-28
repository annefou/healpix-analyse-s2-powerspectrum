# 03 — FORRT Claim

**Form heading:** *"FORRT Claim — Declare an original claim according to FORRT, linking it to an AIDA sentence with a specific FORRT type."*

## Field-by-field draft

### Short URI suffix as claim ID (text input, required)

Slug, kebab-case.

```
equal-area-removes-latitude-bias
```

### Label of the claim (text input, required)

Descriptive title (not a sentence).

```
Equal-area HEALPix removes latitude bias from the power spectrum of satellite imagery
```

### Search for an AIDA sentence (search/select, required)

URI of the AIDA published in step 02. Pull from `nanopubs/PUBLISHED.md`.

```
<AIDA URI from PUBLISHED.md step 02>
```

### Type of FORRT claim (dropdown, required)

- [ ] computational performance
- [ ] scalability
- [x] data quality
- [ ] data governance
- [ ] descriptive pattern
- [ ] model performance
- [ ] statistical significance

> *data quality* — the claim is that an equal-area transformation preserves the
> fidelity of the spatial-structure measurement (the spectrum), free of a
> latitude-dependent area artefact.

### Source URI (text input, optional)

Full URL form (not a bare DOI). For a question-rooted chain, the foundational
methodology paper.

```
https://doi.org/10.1086/427976
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 03.
