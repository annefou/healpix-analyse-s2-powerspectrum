# 06 — CiTO Citation

**Form heading:** *"Declare citations between papers or other works, using Citation Typing Ontology"*

## Field-by-field draft

### Identifier for the citing creative work (text input, required)

URI of the Outcome published in step 05. Pull from `nanopubs/PUBLISHED.md`.

```
<Outcome URI from PUBLISHED.md step 05>
```

### List citations (repeatable group, required ≥1 entry)

**Citation 1 — the methodology anchor (question-rooted, no original claim to confirm)**

- **Citation Type (dropdown):**
  - [x] usesMethodIn
  - [ ] citesAsAuthority
  - [ ] obtainsBackgroundFrom
  - [ ] confirms / qualifies / disputes (n/a — question-rooted)

- **DOI or other URL of the cited work:**

```
https://doi.org/10.1086/427976
```

> Górski et al. 2005, *HEALPix* — the equal-area sphere tessellation whose
> property the chain rests on.

**Citation 2 (optional) — the GRID4EARTH analysis tool used**

- **Citation Type (dropdown):**
  - [x] usesMethodIn

- **DOI or other URL of the cited work:**

```
https://github.com/GRID4EARTH/healpix-analyse
```

## Publication note

After publishing, paste the resulting URI into `nanopubs/PUBLISHED.md` step 06,
then run `/verify-chain`.
