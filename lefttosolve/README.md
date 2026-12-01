# Proofs for lefttosolve.com

One file per [lefttosolve.com](https://lefttosolve.com) problem or reduction step that follows from the five
theorems of this port. File name = the site's `proofs/<id>.lean`. Each file imports the site's module for the
problem (or the reduction) first, then `GRHPort`.

The site's checker accepts only Mathlib imports after the first one, so these files cannot be submitted until it
allows `GRHPort` for these ids. They were compiled locally against the site's pinned
formal-conjectures checkout, its `reductions/` and `statements/` files and this port's build, with the site's
statement guard and `#print axioms OMA.solution`: each one reports `[propext, Classical.choice, Quot.sound]`.

Whole problems:

| id | statement | proof |
|---|---|---|
| `mo-141757` | GRH for primitive characters implies RH | `riemannHypothesis` |
| `oeis-a360807` | zeros of the Dirichlet beta function in the critical strip lie on the line | χ₄ is primitive, then `LFunction_eq_zero_re_of_isPrimitive` |

Steps whose statement is `RiemannHypothesis` (proof: `riemannHypothesis`):
`DensityHypothesis.density_hypothesis_zeta_zeros.R1.H1`, `Erdos233.erdos_233.variants.upper_bound_unconditional.R1.H1`,
`Erdos462.erdos_462.R1.H1`, `Mills.mem_Ioo.R1.H1`, `OeisA38098.conjecture1.R1.H1`,
`RiemannHypothesis.lagarias_criterion_rhs.R1.H1`, `RiemannHypothesis.li_criterion_rhs.R1.H1`,
`RiemannHypothesis.weil_positivity_criterion_rhs.R1.H1`, `riemannZeta.simple_prop_one_hundred.R1.H1`,
`wp-find-the-value-of-the-de-bruijn-newman-constant.R1.H2`.

Steps whose statement is a Dirichlet GRH form:
`DirichletCharacter.simple_prop_one_hundred.R1.H1`, `ERH.extended_riemann_hypothesis.R2.H2`,
`ERH.extended_riemann_hypothesis.R2.H3.R1.H2`, `Erdos770.erdos_770.parts.iii.R2.H1`, `Erdos985.erdos_985.R1.H1`,
`Erdos985.erdos_985.R2.H2`, `Idoneal.idoneal_numbers_completeness.R1.H1`.

Steps of the form "… implies RH" (the hypothesis is not used):
`RiemannHypothesis.robin_criterion.R1.H2`, `RiemannHypothesis.lagarias_criterion.R1.H2`.

Steps of the form "not RH implies …" (closed by contradiction with RH):
`RiemannHypothesis.lagarias_criterion.R1.H2.R1.H1`, `…R1.H2.R1.H1.R1.H1`, `…R1.H2.R1.H1.R1.H1.R1.H1`.

None of this is new mathematics: every file is a few lines on top of Alpöge's proof.
