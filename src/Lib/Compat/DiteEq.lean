import Mathlib

/-! Backport: `dite_eq_left` / `dite_eq_right` (present in newer Lean core / Mathlib). -/

theorem dite_eq_left {α : Sort*} {p : Prop} [Decidable p] {A : p → α} {B : ¬p → α} (h : p) :
    dite p A B = A h := dif_pos h

theorem dite_eq_right {α : Sort*} {p : Prop} [Decidable p] {A : p → α} {b : α} (h : ¬p) :
    (dite p A fun _ ↦ b) = b := dif_neg h

theorem ite_eq_left {α : Sort*} {p : Prop} [Decidable p] {a b : α} (h : p) :
    (if p then a else b) = a := if_pos h

theorem ite_eq_right {α : Sort*} {p : Prop} [Decidable p] {a b : α} (h : ¬p) :
    (if p then a else b) = b := if_neg h
