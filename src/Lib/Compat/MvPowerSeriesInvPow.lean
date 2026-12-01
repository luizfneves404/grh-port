import Mathlib

/-! Backport: `MvPowerSeries.inv_pow` (new Mathlib, simp). -/

namespace MvPowerSeries

variable {σ k : Type*} [Field k]

@[simp]
protected theorem inv_pow (φ : MvPowerSeries σ k) : ∀ n : ℕ, φ⁻¹ ^ n = (φ ^ n)⁻¹
  | 0 => by rw [pow_zero, pow_zero, inv_one]
  | n + 1 => by rw [pow_succ', pow_succ, MvPowerSeries.inv_pow, MvPowerSeries.mul_inv_rev]

end MvPowerSeries
