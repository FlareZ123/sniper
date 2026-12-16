import Std

namespace SaturatedReservoir69

-- A column whose total available capacity equals its demand is saturated.
theorem saturation (used capacity demand slack : Nat)
    (h : used+slack=capacity) (hu : demand=used)
    (hc : capacity=demand) : slack=0 := by omega

-- Removing the saturated background leaves precisely the prescribed mass.
theorem residual (total background loc target : Nat)
    (h : total=background+loc) (ht : total=background+target) : loc=target := by omega

-- In units of eighths, scaling a local cap 15 by 3/8 is below cap 6.
theorem scaledCap : 3*15 < 8*6 := by decide

-- Local baseline 3 similarly has strict slack inside the residual block.
theorem scaledBaseline : 3*3 < 8*6 := by decide

-- The global interval lengths are a=24/72, b=23/72, d=25/72.
theorem reservoirLengths : 24+23+25=72 ∧ 6*25 >= 72 ∧ 6*23 > 72 := by decide

-- With largest local width 1/6, residual row density is at most 1/16.
theorem maxResidual : 16*3=8*6 := by decide

#print axioms saturation
#print axioms residual
#print axioms scaledCap
#print axioms scaledBaseline
#print axioms reservoirLengths
#print axioms maxResidual

end SaturatedReservoir69
