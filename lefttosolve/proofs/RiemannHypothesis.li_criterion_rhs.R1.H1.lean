import OMAReductions.R_RiemannHypothesis_li_criterion_rhs_R1
import GRHPort

-- Step RiemannHypothesis.li_criterion_rhs.R1.H1: hypothesis H1 of reduction RiemannHypothesis.li_criterion_rhs.R1
-- Credit: @luizfneves404
-- H1 := ∀ ρ ∈ RiemannHypothesis.nontrivialPosZeros, ρ.re = 1 / 2

/-! A zero in `nontrivialPosZeros` has positive imaginary part, so it is neither a trivial zero nor `1`, and the port's `riemannHypothesis` puts it on the critical line. -/

theorem OMA.solution : OMA.R_RiemannHypothesis_li_criterion_rhs_R1.H1 := by
  rintro ρ ⟨-, -, him, hζ⟩
  refine riemannHypothesis ρ hζ ?_ ?_
  · rintro ⟨n, rfl⟩
    have : (-2 * ((n : ℂ) + 1)).im = 0 := by simp
    exact him.ne' this
  · rintro rfl
    simp at him
