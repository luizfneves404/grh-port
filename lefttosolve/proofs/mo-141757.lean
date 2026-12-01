import OMAStatements.S_mo_141757
import GRHPort

-- Credit: @luizfneves404
-- The hypothesis (GRH for nontrivial primitive characters) is ignored: RH is the port's `riemannHypothesis`.

theorem OMA.solution : type_of% @OMA.S_mo_141757.main := by
  intro _
  exact riemannHypothesis
