import Std
set_option autoImplicit false
set_option warningAsError true
namespace Q1ParallelCut15

theorem bundle_gap_numerator (d h D : Rat) :
  D*(d-2)*(d-h)-(D*(d-1)-d)*(d-2*h) = d*(D*(h-1)+d-2*h) := by grind

theorem bundle_cancel (D h : Rat) :
  2*(h-1)*D+2*(D-2*h) = 2*h*(D-2) := by grind

theorem multiplicity_margin :
  ((1:Rat)/2-1/12)^2*(1-2/12)-2*(1/12)*(1-1/12)^2 = 1/216 := by grind

theorem singleton_margin : (22:Rat)*(5/12)^2 > 2 := by grind

theorem partition_margin (s t : Rat) :
  2*s*(t-1)-(s*t+2*t-3) = (s-2)*(t-2)-1 := by grind

theorem spectral_margin (d l : Rat) :
  4*d*d-2*d*l-l*(2*d-l) = (2*d-l)^2 := by grind

theorem atom_pair_deficit (t a b : Rat) :
  (2*t-1)*b-(t-1)*(a+b) = b-(t-1)*(a-b) := by grind

theorem pair_label_difference (n a b l : Rat) :
  b*(n*(a+b)-l)-(a+b)*(n*b-l) = a*l := by grind

theorem pair_label_strict (a b t : Rat) (hb : t-1 < b) (ht : 2 ≤ t) :
  a*(t-1) < (a+b-t+1)*(t-1) := by
  have h : 0 < (b-t+1)*(t-1) := Rat.mul_pos (by grind) (by grind)
  grind

theorem two_block_margin (s : Rat) (hs : 4 ≤ s) :
  0 < s*s-4*s+2 := by
  have h : 0 ≤ s*(s-4) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem triple_atom_margin (x : Rat) :
  (6*x-1)*(2-x)*(3+x)-x*(3+x)-8*x*(2-x) = 2*(3*x-1)*(3-x*x) := by grind

#print axioms bundle_gap_numerator
#print axioms bundle_cancel
#print axioms multiplicity_margin
#print axioms singleton_margin
#print axioms partition_margin
#print axioms spectral_margin
#print axioms atom_pair_deficit
#print axioms pair_label_difference
#print axioms pair_label_strict
#print axioms two_block_margin
#print axioms triple_atom_margin
end Q1ParallelCut15
