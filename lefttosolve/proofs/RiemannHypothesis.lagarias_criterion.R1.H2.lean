import OMAReductions.R_RiemannHypothesis_lagarias_criterion_R1
import GRHPort

-- Step RiemannHypothesis.lagarias_criterion.R1.H2: hypothesis H2 of reduction RiemannHypothesis.lagarias_criterion.R1
-- Credit: @luizfneves404
-- H2 := (∀ n > 1, σ 1 n < harmonic n + exp (harmonic n) * log (harmonic n)) → RiemannHypothesis

/-! The converse of Lagarias' criterion concludes RiemannHypothesis. The port's `riemannHypothesis`
(Alpöge's proof, ported) is that conclusion, so the implication ignores its hypothesis. -/

theorem OMA.solution : OMA.R_RiemannHypothesis_lagarias_criterion_R1.H2 := by
  intro _
  exact riemannHypothesis
