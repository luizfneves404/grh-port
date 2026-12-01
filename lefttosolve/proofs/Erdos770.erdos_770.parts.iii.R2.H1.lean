import OMAReductions.R_Erdos770_erdos_770_parts_iii_R2
import GRHPort

-- Step Erdos770.erdos_770.parts.iii.R2.H1: hypothesis H1 of reduction Erdos770.erdos_770.parts.iii.R2
-- Credit: @luizfneves404
-- H1 := ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ), 1 / 2 < s.re → (χ ≠ 1 ∨ s ≠ 1) → DirichletCharacter.LFunction χ s ≠ 0

/-! Exactly the port's `LFunction_ne_zero_of_half_lt_re`. -/

theorem OMA.solution : OMA.R_Erdos770_erdos_770_parts_iii_R2.H1 := LFunction_ne_zero_of_half_lt_re
