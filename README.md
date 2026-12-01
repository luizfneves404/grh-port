# grh-port: the Lean proof of RH and Dirichlet GRH on Lean v4.33.1

The proof is Levent Alpöge's, with Claude. This repository adds no mathematics.

It is a port of the compact edition of that proof
([lsernau/grh-lean](https://github.com/lsernau/grh-lean), folder `grh-compact`, commit `72fead1`,
Lean v4.35.0, Mathlib `56a0058`) to an older pin: **Lean v4.33.1, Mathlib `0df444a`**. That is the pin of
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures) used by
[lefttosolve.com](https://lefttosolve.com), where several catalogue problems and reduction steps are exactly
`RiemannHypothesis` or a Dirichlet GRH statement. With the port, those can be checked by that site's own
compiler instead of being closed by a citation.

The port was done by Claude (AI), run by [@luizfneves404](https://github.com/luizfneves404).

## What is proved

`src/Statements.lean` and `src/Main.lean` are byte-identical to upstream. They give five theorems:

- `riemannHypothesis : RiemannHypothesis` (Mathlib's definition);
- `riemannZeta_eq_zero_re`: every zero s ≠ 1 of ζ other than −2, −4, … has real part 1/2;
- `LFunction_ne_zero_of_half_lt_re`: L(s, χ) ≠ 0 for re s > 1/2, except at s = 1 for a principal character;
- `LFunction_eq_zero_re`: every zero of L(s, χ) with 0 < re s < 1 has real part 1/2;
- `LFunction_eq_zero_re_of_isPrimitive`: the same for primitive χ.

Not covered: Dedekind zeta functions (the extended RH), the Selberg class, the grand RH.

`src/GRHPort.lean` is a one-line module that imports `Main`, so that other projects have one name to import.

## What changed from upstream

- 173 of the 794 upstream source files were edited, and 8 small compatibility files were added under
  `src/Lib/Compat/` (lemmas that exist in the newer Mathlib and not in the older one). `PORTLOG.md` lists every
  kind of change: renamed lemmas, changed argument lists, tactics that behave differently in the older version.
- No statement was changed, nothing was stubbed, and there is no `sorry`.
- `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` point at the older pin.

## Check it yourself

```
lake exe cache get
lake build
lake env lean scripts/PrintAxioms.lean
```

The last command must print, for each of the five theorems,
`depends on axioms: [propext, Classical.choice, Quot.sound]`.

On a 16-core desktop (14 cores used) a clean build of the 803 modules took 44 minutes of wall time, about
610 CPU-minutes, with a memory peak of about 15 GiB. `.github/workflows/build.yml` runs the same build on a
GitHub-hosted runner, checks the axiom lists, and publishes the compiled `.olean` files as a release with their
SHA-256 and a build provenance attestation. Two local builds of the same commit did not give byte-identical
`.olean` files (27 of 802 differed), so the release hash identifies one build; it cannot be reproduced bit for bit.

`Challenge.lean` and `comparator.json` are upstream's set-up for the
[Comparator](https://github.com/leanprover/comparator) tool. Comparator has not been run on this port.

## lefttosolve.com proofs

`lefttosolve/proofs/` holds 24 proof files for lefttosolve.com problems and steps that follow from the five
theorems; see `lefttosolve/README.md`. They import `GRHPort`, which that site's checker does not accept yet.

## Licence

Apache 2.0, as upstream; see `LICENSE`, `NOTICE` and `ATTRIBUTION.md`. Upstream is marked "research artifact, not
maintained and not accepting contributions"; this port is independent of it and of its authors.
