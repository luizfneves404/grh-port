import OMAReductions.R_ERH_extended_riemann_hypothesis_R2_H3_R1
import GRHPort

-- Step ERH.extended_riemann_hypothesis.R2.H3.R1.H2: hypothesis H2 of reduction ERH.extended_riemann_hypothesis.R2.H3.R1
-- Credit: @luizfneves404
-- H2 := ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q), χ.IsPrimitive → ∀ s : ℂ, 1 / 2 < s.re → s.re < 1 → χ.LFunction s ≠ 0

/-! The port's `LFunction_ne_zero_of_half_lt_re`: `s.re < 1` rules out `s = 1`. -/

theorem OMA.solution : OMA.R_ERH_extended_riemann_hypothesis_R2_H3_R1.H2 := fun q _ χ _ s h0 h1 ↦
  LFunction_ne_zero_of_half_lt_re q χ s h0 (Or.inr fun hs ↦ by simp [hs] at h1)
