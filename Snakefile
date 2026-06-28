"""
Snakefile for the Sentinel-2 power-spectrum-on-equal-area-HEALPix example.

Computes the angular power spectrum of a Sentinel-2 L2A scene placed on an
equal-area HEALPix grid (WGS84 ellipsoid) with healpix-geo + healpix-analyse.

Usage:
    snakemake --cores 1
    snakemake --cores 1 ci   # CI alias
"""


rule all:
    input:
        "results/powerspectrum.json",
        "results/powerspectrum.png",


rule run_experiment:
    input:
        script="notebooks/01_s2_powerspectrum.py",
    output:
        json="results/powerspectrum.json",
        chart="results/powerspectrum.png",
    shell:
        """
        jupytext --to notebook {input.script}
        jupyter execute notebooks/01_s2_powerspectrum.ipynb
        """


rule ci:
    input:
        "results/powerspectrum.json",
        "results/powerspectrum.png",
    shell:
        "echo 'CI run complete.'"
