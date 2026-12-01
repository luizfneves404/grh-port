import OMAReductions.R_Idoneal_idoneal_numbers_completeness_R1
import GRHPort

-- Step Idoneal.idoneal_numbers_completeness.R1.H1: hypothesis H1 of reduction Idoneal.idoneal_numbers_completeness.R1
-- Credit: @luizfneves404
-- H1 := ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ), 1 / 2 < s.re → (χ ≠ 1 ∨ s ≠ 1) → DirichletCharacter.LFunction χ s ≠ 0

/-! Exactly the port's `LFunction_ne_zero_of_half_lt_re`. -/

theorem OMA.solution : OMA.R_Idoneal_idoneal_numbers_completeness_R1.H1 := LFunction_ne_zero_of_half_lt_re
