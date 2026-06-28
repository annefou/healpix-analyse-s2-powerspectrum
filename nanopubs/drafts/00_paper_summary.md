# 00 — Working notes (not a nanopub)

Internal scratchpad feeding the PICO / AIDA / Claim / Study / Outcome drafts.
This chain is **question-rooted** (no third-party paper is being tested), so the
"headline claim" below is *our own* methodological claim.

## Reference / methodology anchor

- **Methodology paper:** Górski et al. 2005, *HEALPix: A Framework for
  High-Resolution Discretization and Fast Analysis of Data Distributed on the
  Sphere*.
- **DOI:** https://doi.org/10.1086/427976
- **Why it anchors this chain:** HEALPix is, by construction, an **equal-area**
  tessellation of the sphere. That equal-area property is the whole basis of the
  claim below.

## Headline claim (ours)

Placing Earth-observation imagery on an **equal-area HEALPix grid on the WGS84
ellipsoid** removes the **latitude-dependent area bias** that a regular lon/lat
grid introduces into an angular power spectrum, because every HEALPix cell
covers the same surface area regardless of latitude.

## Methodology summary

- **Data:** a single Sentinel-2 L2A scene, band B04 (red, 10 m) —
  `S2A_22WEV_20190723` (tile T22WEV, 2019-07-23), a 256×256 px (~2.6 km) window
  read straight from the public Element 84 `sentinel-s2-l2a-cogs` COG archive
  (no credentials).
- **Grid:** the window's lon/lat bounding box is tiled with HEALPix cells at
  `depth = 18` (`nside = 2**18 = 262144`, ~25 m cells) on the WGS84 ellipsoid
  using GRID4EARTH `healpix-geo` (`make_healpix_rectangle_from_lonlat`).
- **Analysis:** the field is resampled to a regular grid, apodised with a Tukey
  window, and its isotropic 2-D power spectrum is computed with GRID4EARTH
  `healpix-analyse` (`ps`), which is differentiable (PyTorch).
- **Headline result:** the spectrum exhibits a monotonic power-law fall-off with
  spatial frequency — the signature of a natural surface-reflectance field —
  computed on equal-area cells, i.e. without the latitude-dependent area
  weighting a lon/lat grid would impose. Recorded in `results/powerspectrum.json`.

## Replication design choice

**Replication Study** (different methodology / novel application domain): there
is no prior equal-area-HEALPix power-spectrum pipeline for Sentinel-2 to
reproduce tool-for-tool; this implements the equal-area approach with the
GRID4EARTH stack as a fresh demonstration.

## Notes for downstream drafts

- Keep PICO at discipline level (no `depth=18`, no scene id) — implementation
  details belong in Study *how*; numbers belong in Outcome *evidence*.
- The repo demonstrates the equal-area pipeline; it does **not** ship a
  quantified side-by-side lon/lat baseline. Reflect that honestly in the Outcome
  confidence level (Moderate) and limitations.
