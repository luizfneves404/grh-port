import OMAStatements.S_oeis_a360807
import GRHPort

-- Credit: @luizfneves404
-- beta is the L-function of the character χ₄ mod 4, which is primitive. The port's
-- `LFunction_eq_zero_re_of_isPrimitive` then gives the zero-line statement directly.

/-- Auxiliary: a character of level 4 that factors through a level `c ≠ 4` with `c ∣ 4` takes the
value 1 at 3, but `χ₄ 3 = -1`. -/
lemma oma_chi4_not_factor_aux (c : ℕ) (hd : c ∣ 4) (hc : c ≠ 4)
    (χ₀ : DirichletCharacter ℂ c)
    (hχ : ZMod.χ₄.ringHomComp (Int.castRingHom ℂ) = DirichletCharacter.changeLevel hd χ₀) : False := by
  have hval : (ZMod.χ₄.ringHomComp (Int.castRingHom ℂ) : DirichletCharacter ℂ 4) ((3 : ℤ) : ZMod 4) = -1 := by
    have h3 : ZMod.χ₄ ((3 : ℤ) : ZMod 4) = -1 := rfl
    simp [MulChar.ringHomComp_apply, h3]
  have key := DirichletCharacter.changeLevel_eq_cast_of_dvd' χ₀ hd (a := 3) ⟨-1, 1, by norm_num⟩
  rw [← hχ, hval] at key
  -- key : -1 = χ₀ ((3 : ℤ) : ZMod c)
  have hc12 : c = 1 ∨ c = 2 := by
    have hc4 : c ≤ 4 := Nat.le_of_dvd (by norm_num) hd
    interval_cases c <;> first | exact Or.inl rfl | exact Or.inr rfl | exact absurd rfl hc | (exfalso; norm_num at hd)
  rcases hc12 with rfl | rfl
  · have h1 : ((3 : ℤ) : ZMod 1) = 1 := Subsingleton.elim _ _
    rw [h1, map_one] at key
    norm_num at key
  · have h1 : ((3 : ℤ) : ZMod 2) = 1 := rfl
    rw [h1, map_one] at key
    norm_num at key

/-- The character `χ₄` mod 4, with values in `ℂ`, is primitive: its conductor is 4. -/
lemma oma_chi4_isPrimitive : DirichletCharacter.IsPrimitive (ZMod.χ₄.ringHomComp (Int.castRingHom ℂ) : DirichletCharacter ℂ 4) := by
  rw [DirichletCharacter.isPrimitive_def]
  by_contra hne
  obtain ⟨hd, χ₀, hχ⟩ := DirichletCharacter.factorsThrough_conductor (ZMod.χ₄.ringHomComp (Int.castRingHom ℂ))
  exact oma_chi4_not_factor_aux _ hd hne χ₀ hχ

theorem OMA.solution : type_of% @OMA.S_oeis_a360807.main := by
  intro s h1 h2 h3
  exact LFunction_eq_zero_re_of_isPrimitive 4 (ZMod.χ₄.ringHomComp (Int.castRingHom ℂ)) oma_chi4_isPrimitive s h1 h2 h3
