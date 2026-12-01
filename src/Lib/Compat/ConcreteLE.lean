import Mathlib

/-! Backport: `IsConcreteLE.le_iff` (new Mathlib has it as a structure field). -/

theorem IsConcreteLE.le_iff {A B : Type*} [SetLike A B] [LE A] [IsConcreteLE A B] {S T : A} :
    S ≤ T ↔ ∀ ⦃x : B⦄, x ∈ S → x ∈ T := SetLike.le_def
