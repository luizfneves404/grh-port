# Port notes: Alpöge RH/GRH development on Lean 4.36.0 / Mathlib `fc4f59e5`

This document accompanies `artifacts/grh-fc4f59e5-port.patch`. It records a
**completed, kernel-checked port** of the compact Alpöge GRH Lean development
(the 795-file `GRHSource` tree, `Lib/` + `New/` + `Main.lean`) from an older
Mathlib snapshot to:

- Lean `leanprover/lean4:v4.36.0` (commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`)
- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`

The tree is **not** the same codebase as this repository: it is the compact
port whose module path is `ResearchSupport.GRHSource.*`. The patch therefore
applies to that tree (`lean/ResearchSupport/GRHSource/...`), not to `src/`
here. We publish it because the failure modes below recur in any port of this
development and the fixes are small, local, and explain their root cause.

Final state of the port:

- Full tree `lake build` (the project's default targets) exits `0`.
- 795 files, 10,263 declarations, **zero `sorry`, zero `axiom`** in code.
- `Main.lean` exposes the same five theorems, with byte-identical statements,
  as the full port: `LFunction_eq_zero_re`, `LFunction_eq_zero_re_of_isPrimitive`,
  `LFunction_ne_zero_of_half_lt_re`, `riemannZeta_eq_zero_re`,
  `riemannHypothesis`.
- 20 files changed, +1112 / −239.

## Fixes that transfer

1. **`lake env lean` is not a build.** A `.lake/build` tree containing oleans
   from a previous, fuller port makes `lake env lean File.lean` load stale
   artifacts for its dependencies, producing phantom errors such as
   `unknown constant GRH.subgroupMonoid`, `Unknown identifier Z1`, `tauto`
   failing where it obviously should not, and whnf explosions. Use
   `lake build <Module>` (it rebuilds dependencies from current sources) as
   the source of truth.

2. **`maxSynthPendingDepth`.** Libraries that re-export `Mathlib` do not
   inherit upstream `lakefile.toml` `[lean_lib.*.leanOptions]`. With the
   default `maxSynthPendingDepth = 1`, unification against
   `Ring (↥S)[G]` fails, instance search then unfolds `DivisionRing`,
   `NormedRing`, `CStarAlgebra`, … and burns the heartbeat budget. Adding
   `set_option maxSynthPendingDepth 3 in` before the offending declaration
   (or globally) fixes timeouts that look like elaboration bugs. This single
   line took `New/Selmer/RibetCramer.lean` from `timeout at whnf` to exit 0.

3. **`set_option … in` must precede the docstring.** Placing it between the
   docstring and the declaration fails with `unexpected token 'set_option'`.

4. **A redundant `namespace GRH` wrapper breaks dot notation.** If the
   dependency modules live in the root namespace, a file-level
   `namespace GRH` makes `h.field` resolve against a function type and yields
   `Invalid field …` / `environment does not contain Function.…`. Remove the
   wrapper.

5. **`@[to_additive]`.** For declarations whose name contains no `mul`/`add`
   marker it generates a clashing name; and translating a proof term that
   mentions an explicitly-instantiated multiplicative lemma fails with
   `Group H` vs `AddGroup H`. If the additive version is unused, drop the
   attribute.

6. **`def IsCutoff β := Measurable β ∧ ∀ x, …`.** Because the type is `And`,
   `hβ.measurePreserving` looks for `And.measurePreserving`. Use the
   namespace-qualified form `IsCutoff.measurePreserving hβ` (same for
   `ae_lt_top`).

7. **`volume_inter_slab_eq_signed_sum` / `permStep`.** The one-line
   contradiction proof can elaborate with unsolved metavariables in this
   Mathlib; rewriting it explicitly (nonzero kernel vector → pointwise
   relation → `P‖ν‖ ≤ ‖ν‖` vs `1 < P`) is mechanical.

## What is *not* covered

- Six files under `Lib/PadicComparison/CrystallineFrobenius/` were not ported
  (no import relation to the five `Main.lean` endpoints).
- The patch is a record, not a drop-in replacement for `src/`: this
  repository's port targets Lean 4.33.1 / Mathlib `0df444a` and uses the
  `Lib.*` / `GRHPort` module names.
