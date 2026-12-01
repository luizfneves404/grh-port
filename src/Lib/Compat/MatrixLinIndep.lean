import Mathlib

/-! Backport: `Matrix.linearIndependent_col_iff_isUnit` (new name of `linearIndependent_cols_iff_isUnit`;
the newer version is for Artinian rings, here for fields). -/

namespace Matrix

theorem linearIndependent_col_iff_isUnit {m K : Type*} [Field K] [Fintype m] [DecidableEq m]
    {A : Matrix m m K} : LinearIndependent K A.col ↔ IsUnit A :=
  linearIndependent_cols_iff_isUnit

end Matrix
