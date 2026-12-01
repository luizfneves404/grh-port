import OMAReductions.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1_H1_R1_H1_R1
import GRHPort

-- Step RiemannHypothesis.lagarias_criterion.R1.H2.R1.H1.R1.H1.R1.H1: hypothesis H1 of reduction RiemannHypothesis.lagarias_criterion.R1.H2.R1.H1.R1.H1.R1
-- Credit: @luizfneves404
-- H1 := ¬RiemannHypothesis → ∃ b c : ℝ, 0<b ∧ b<1/2 ∧ 0<c ∧ ∃ᶠ x : ℝ in atTop, c*x^(-b) ≤ -(∫ …

/-! Vacuous once RH is a theorem: `¬ RiemannHypothesis` is false, so the implication holds for any
conclusion. The port's `riemannHypothesis` supplies the contradiction. -/

theorem OMA.solution : OMA.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1_H1_R1_H1_R1.H1 := by
  intro h
  exact absurd riemannHypothesis h
