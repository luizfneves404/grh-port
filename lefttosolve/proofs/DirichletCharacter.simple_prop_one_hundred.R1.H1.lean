import OMAReductions.R_DirichletCharacter_simple_prop_one_hundred_R1
import GRHPort

-- Step DirichletCharacter.simple_prop_one_hundred.R1.H1: hypothesis H1 of reduction DirichletCharacter.simple_prop_one_hundred.R1
-- Credit: @luizfneves404
-- H1 := ∀ (M : ℕ) [NeZero M] (χ : DirichletCharacter ℂ M), χ.IsPrimitive → ∀ s : ℂ, DirichletCharacter.LFunction χ s = 0 → 0 < s.re → s.re < 1 → s.re = 1 / 2

/-! The port's `LFunction_eq_zero_re_of_isPrimitive`, with the hypotheses reordered. -/

theorem OMA.solution : OMA.R_DirichletCharacter_simple_prop_one_hundred_R1.H1 := fun M _ χ hχ s hs h0 h1 ↦ LFunction_eq_zero_re_of_isPrimitive M χ hχ s h0 h1 hs
