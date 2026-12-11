import Std

namespace CoupledDifference60

def a : Rat := 9/20
def b : Rat := 11/20

theorem pair_r_squared : 1/(a*b) = (400/99 : Rat) := by unfold a b; grind

theorem pair_s_squared : 1/(4*a^2)+a/(2*b^2)+a/(a*b) = (37210/9801 : Rat) := by unfold a b; grind

theorem root_comparisons :
    (201/100 : Rat)^2 < 400/99 ∧ (19484/10000 : Rat)^2 < 37210/9801 ∧
      (9/10 : Rat) < (9487/10000 : Rat)^2 := by grind

theorem pair_gap : (201/100 : Rat)+19484/10000 - (1/a+9487/10000/b) > 11/1000 := by unfold a b; grind

theorem curvature_bound : (3/2 : Rat)^2*(4/5)^3 > 1 := by grind

theorem integrated_gain (x y : Rat) (hx : 0 ≤ x) (_hy : 0 ≤ y)
    (h : x/a+y/b ≥ 11/1000) :
    x/2+y/10-1/16000 ≥ 217/400000 := by
  unfold a b at h
  grind

theorem cutoff_369 :
    (13067/10000-1 : Rat)^3 > 9/8*(2*(369/1000)+8*(369/1000)^2-5/3-217/400000)^2 := by grind

theorem cutoff_370 :
    (13167/10000-1 : Rat)^3 > 9/8*(2*(37/100)+8*(37/100)^2-5/3-217/400000)^2 := by grind

theorem cutoff_375 :
    (13649/10000-1 : Rat)^3 > 9/8*(2*(3/8)+8*(3/8)^2-5/3-217/400000)^2 := by grind

end CoupledDifference60

#print axioms CoupledDifference60.pair_r_squared
#print axioms CoupledDifference60.pair_s_squared
#print axioms CoupledDifference60.root_comparisons
#print axioms CoupledDifference60.pair_gap
#print axioms CoupledDifference60.curvature_bound
#print axioms CoupledDifference60.integrated_gain
#print axioms CoupledDifference60.cutoff_369
#print axioms CoupledDifference60.cutoff_370
#print axioms CoupledDifference60.cutoff_375
