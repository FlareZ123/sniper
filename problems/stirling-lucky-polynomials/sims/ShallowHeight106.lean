import Std

/-- Discriminants of the two shallow suffix factors. -/
theorem discr_pair (s : Int) : (2 + 2*s)^2 - 4*s = 4*(s*s+s+1) := by
  grind

theorem discr_triple (s : Int) : (5+4*s)^2 - 4*(2+2*s) = 16*s*s+32*s+17 := by
  grind

theorem discr_pair_pos (s : Int) (hs : 0 ≤ s) : 0 < (2+2*s)^2-4*s := by
  rw [discr_pair]
  have hss : 0 ≤ s*s := Int.mul_nonneg hs hs
  omega

theorem discr_triple_pos (s : Int) (hs : 0 ≤ s) : 0 < (5+4*s)^2-4*(2+2*s) := by
  rw [discr_triple]
  have hss : 0 ≤ (16*s)*s := Int.mul_nonneg (by omega) hs
  omega

/-- Numerator of the two adjacent high-state extensions. -/
theorem shallow_double_weight (q : Int) :
  (q+1)*(2*q+1)+(3*q+1)*(q+2)=5*q*q+10*q+3 := by
  grind

/-- Exact anchor/local-factor algebra for the height-four recurrence. -/
theorem anchor_three (q : Int) :
  (q+2)*q*(q+2)+4*q*q = q*(q*q+8*q+4) := by
  grind

theorem witness_double (q : Int) :
  q*(q+3)*(q*q+14*q+8)+2*q*(5*q*q+10*q+3) =
  q*(q*q*q+27*q*q+70*q+30) := by
  grind

theorem witness_final (q : Int) :
  q*(q*q*q+27*q*q+70*q+30)+(9*q+6)*(3*q*q+16*q+8) =
  q^4+54*q^3+232*q^2+198*q+48 := by
  grind

/-- p(-1/2)=5/16, p'(-1/2)=6, p''(-1/2)=305; all values cleared. -/
theorem witness_values :
  ((1:Int)-108+928-1584+768=5) ∧
  ((-4:Int)+324-1856+1584=48) ∧
  ((3:Int)-162+464=305) := by decide

/-- Cleared Laguerre inequality: 16[(p')^2-p p'']=-949. -/
theorem witness_laguerre : (16:Int)*6^2-5*305 = -949 ∧ -949 < (0:Int) := by decide

#print axioms discr_pair
#print axioms discr_triple
#print axioms discr_pair_pos
#print axioms discr_triple_pos
#print axioms shallow_double_weight
#print axioms anchor_three
#print axioms witness_double
#print axioms witness_final
#print axioms witness_values
#print axioms witness_laguerre
