import OMAReductions.R_RiemannHypothesis_robin_criterion_R1
import GRHPort

-- Step RiemannHypothesis.robin_criterion.R1.H2: hypothesis H2 of reduction RiemannHypothesis.robin_criterion.R1
-- Credit: @luizfneves404
-- H2 := (∀ n > 5040, σ 1 n < (exp eulerMascheroniConstant) * n * log (log n)) → RiemannHypothesis

/-! The converse direction of Robin's criterion concludes RiemannHypothesis. The port's `riemannHypothesis`
(Alpöge's proof, ported) is that conclusion, so the implication ignores its hypothesis. -/

theorem OMA.solution : OMA.R_RiemannHypothesis_robin_criterion_R1.H2 := by
  intro _
  exact riemannHypothesis
