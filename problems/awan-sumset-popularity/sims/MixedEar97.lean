import Std
namespace MixedEar97

theorem left_diag (pX pY qX qY qW : Rat) :
    pX+pY+qX+qW = (pX+pY)+(qX-qY)+(qY+qW) := by grind

theorem left_singleton (pX pY qX qY qW : Rat) :
    pX+pY+qX-qW = (pX+pY)+(qX+qY)-(qY+qW) := by grind

theorem right_diag (qX qY pX pY pW : Rat) :
    qX-qY+pX-pW = (pX+pY)+(qX-qY)-(pY+pW) := by grind

theorem right_singleton (qX qY pX pY pW : Rat) :
    qX-qY+pX+pW = (qX-qY)+(pX-pY)+(pY+pW) := by grind

theorem root_first (pY pW qX qY : Rat) :
    qX+pY-qY+pW = (qX-qY)+(pY+pW) := by grind

theorem root_second (pX pY qY qW : Rat) :
    pX+pY-qY-qW = (pX+pY)-(qY+qW) := by grind

theorem private_variable (f : Rat → Rat) (hf : Function.Injective f)
    (D W C : Rat) (h : f (D-W) = f (C+D)) : C+W=0 := by
  have h1 := hf h
  grind

theorem root_gradient_nonzero (u v e g : Rat)
    (he : e=0 → u=0) (hg : g=0 → v=0) (huv : u≠0 ∨ v≠0) :
    -g≠0 ∨ e≠0 := by
  rcases huv with hu | hv
  · exact Or.inr (fun h => hu (he h))
  · exact Or.inl (fun h => hv (hg (by grind)))

#print axioms left_diag
#print axioms left_singleton
#print axioms right_diag
#print axioms right_singleton
#print axioms root_first
#print axioms root_second
#print axioms private_variable
#print axioms root_gradient_nonzero
end MixedEar97
