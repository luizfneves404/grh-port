import Mathlib

/-! Backport: `multiplicity_eq_zero_of_not_dvd` (absent in old Mathlib). -/

theorem multiplicity_eq_zero_of_not_dvd {α : Type*} [Monoid α] {a b : α} (h : ¬a ∣ b) :
    multiplicity a b = 0 := multiplicity_eq_zero.2 h
