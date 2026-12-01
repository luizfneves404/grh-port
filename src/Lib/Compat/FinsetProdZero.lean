import Mathlib

/-! Backport: new Mathlib's `Finset.prod_le_one₀`, `Finset.one_le_prod₀`,
`Finset.prod_lt_prod_of_nonempty₀` are old `Finset.prod_le_one`, `Finset.one_le_prod`,
`Finset.prod_lt_prod_of_nonempty`. -/

namespace Finset
variable {ι R : Type*} [CommMonoidWithZero R]

section PosMulMono
variable [Preorder R] [ZeroLEOneClass R] [PosMulMono R] {f : ι → R} {s : Finset ι}

lemma prod_le_one₀ (h0 : ∀ i ∈ s, 0 ≤ f i) (h1 : ∀ i ∈ s, f i ≤ 1) : ∏ i ∈ s, f i ≤ 1 :=
  prod_le_one h0 h1

lemma one_le_prod₀ (hf : ∀ i ∈ s, 1 ≤ f i) : 1 ≤ ∏ i ∈ s, f i :=
  one_le_prod hf

end PosMulMono

section PosMulStrictMono
variable [PartialOrder R] [ZeroLEOneClass R] [PosMulStrictMono R] [Nontrivial R] {f g : ι → R}
  {s : Finset ι}

lemma prod_lt_prod_of_nonempty₀ (hf : ∀ i ∈ s, 0 < f i) (hfg : ∀ i ∈ s, f i < g i)
    (h_ne : s.Nonempty) : ∏ i ∈ s, f i < ∏ i ∈ s, g i :=
  prod_lt_prod_of_nonempty hf hfg h_ne

end PosMulStrictMono
end Finset
