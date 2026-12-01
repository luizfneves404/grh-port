import OMAReductions.R_ERH_extended_riemann_hypothesis_R2
import GRHPort

-- Step ERH.extended_riemann_hypothesis.R2.H2: hypothesis H2 of reduction ERH.extended_riemann_hypothesis.R2
-- Credit: @luizfneves404
-- H2 := ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q), χ.IsPrimitive → ∀ s : ℂ, 0 < s.re → s.re < 1 → χ.LFunction s = 0 → s.re = 1 / 2

/-! Exactly the port's `LFunction_eq_zero_re_of_isPrimitive`. -/

theorem OMA.solution : OMA.R_ERH_extended_riemann_hypothesis_R2.H2 := LFunction_eq_zero_re_of_isPrimitive
