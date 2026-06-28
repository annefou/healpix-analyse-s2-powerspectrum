# Sentinel-2 power spectrum on equal-area HEALPix

[![Documentation](https://img.shields.io/badge/docs-Jupyter%20Book-blue)](https://annefou.github.io/healpix-analyse-s2-powerspectrum/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

📖 **Documentation (Jupyter Book):** <https://annefou.github.io/healpix-analyse-s2-powerspectrum/>

A worked **GRID4EARTH** example exercising the *analysis* side of the stack:

1. read a real **Sentinel-2 L2A** scene (a Cloud-Optimized GeoTIFF on AWS, no credentials);
2. put it on an **equal-area HEALPix** grid on the **WGS84 ellipsoid** with [`healpix-geo`](https://github.com/GRID4EARTH/healpix-geo);
3. compute its **isotropic power spectrum** with [`healpix-analyse`](https://github.com/GRID4EARTH/healpix-analyse) — a differentiable (PyTorch) toolkit for analysing signals on HEALPix grids.

The power spectrum reveals the scene's structure *as a function of spatial scale*. Computing it on an equal-area grid matters: a lon/lat grid shrinks cells towards the poles and biases the spectrum, whereas HEALPix cells all cover the same surface area (`depth N` → `nside = 2**N`).

## Run it

```bash
python3 -m venv venv && source venv/bin/activate
pip install -r requirements.txt
pip install jupytext jupyterlab
jupytext --to notebook notebooks/01_s2_powerspectrum.py
jupyter execute --inplace notebooks/01_s2_powerspectrum.ipynb
```

The notebook is self-contained — it downloads only the small Sentinel-2 window it needs and runs in seconds.

## Data & tools

- **Data:** Sentinel-2 L2A scene `S2A_22WEV_20190723` (tile T22WEV, 2019-07-23), Copernicus / ESA, via the Element 84 [`sentinel-s2-l2a-cogs`](https://registry.opendata.aws/sentinel-2-l2a-cogs/) archive. Contains modified Copernicus Sentinel data 2019.
- **Tools:** [`healpix-geo`](https://github.com/GRID4EARTH/healpix-geo) (equal-area HEALPix on WGS84) and [`healpix-analyse`](https://github.com/GRID4EARTH/healpix-analyse) (differentiable HEALPix signal analysis).

## License

MIT (code) / CC-BY-4.0 (content). See [LICENSE](LICENSE).
