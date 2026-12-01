import Mathlib

/-! Backport: new Mathlib's `HasUniqueDiv` is old Mathlib's `IsAddTorsionFree`; and
`prod_le_prod₀` is old `Finset.prod_le_prod`. -/

abbrev HasUniqueDiv (M : Type*) [AddMonoid M] : Prop := IsAddTorsionFree M

section
variable {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M] [Module.IsTorsionFree R M]
  [IsCancelMulZero R] [CharZero R]

variable (R M) in
include R in
theorem HasUniqueDiv.of_isTorsionFree : HasUniqueDiv M := IsAddTorsionFree.of_isTorsionFree R M
end

theorem Finset.prod_le_prod₀ {ι R : Type*} {f g : ι → R} {s : Finset ι}
    [CommMonoidWithZero R] [Preorder R] [ZeroLEOneClass R] [PosMulMono R]
    (h0 : ∀ i ∈ s, 0 ≤ f i) (h1 : ∀ i ∈ s, f i ≤ g i) : ∏ i ∈ s, f i ≤ ∏ i ∈ s, g i :=
  Finset.prod_le_prod h0 h1
