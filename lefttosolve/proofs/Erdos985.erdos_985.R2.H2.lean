import OMAReductions.R_Erdos985_erdos_985_R2
import GRHPort

-- Step Erdos985.erdos_985.R2.H2: hypothesis H2 of reduction Erdos985.erdos_985.R2
-- Credit: @luizfneves404
-- H2 := ∀ (m : ℕ) [NeZero m] (χ : DirichletCharacter ℂ m), χ.IsPrimitive → ∀ s : ℂ, 0 < s.re → s.re < 1 → χ.LFunction s = 0 → s.re = 1 / 2

/-! Exactly the port's `LFunction_eq_zero_re_of_isPrimitive`. -/

theorem OMA.solution : OMA.R_Erdos985_erdos_985_R2.H2 := LFunction_eq_zero_re_of_isPrimitive
