import OMAReductions.R_Mills_mem_Ioo_R1
import GRHPort

-- Step Mills.mem_Ioo.R1.H1: hypothesis H1 of reduction Mills.mem_Ioo.R1
-- Credit: @luizfneves404
-- H1 := RiemannHypothesis

/-! The Riemann Hypothesis, from the port's `riemannHypothesis`. -/

theorem OMA.solution : OMA.R_Mills_mem_Ioo_R1.H1 := riemannHypothesis
