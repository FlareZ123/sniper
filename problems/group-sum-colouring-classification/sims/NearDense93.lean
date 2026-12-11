import Std

namespace NearDense93

-- Integer-coefficient forms of the congruence identities.
theorem paired_congruence (c a b : Int) :
    2*c^2*(1+2*a)*(1+2*b) - 2*c^2 =
      4*c^2*(a+b+2*a*b) := by grind

theorem central_congruence (c a : Int) :
    c^2*(1+2*a)^2 - c^2 = 4*c^2*(a+a^2) := by grind

theorem double_odd_central (c a : Int) :
    (2*(1+2*c))^2*(1+2*a)^2 - 4 =
      16*(c+c^2+a+a^2+4*(c+c^2)*(a+a^2)) := by grind

theorem rootless7 : ∀ t : Fin 7, (5+t.val+5*t.val^2)%7 ≠ 0 := by decide

theorem rootless2 : ∀ t : Fin 2, (1+2*t.val)%2 ≠ 0 := by decide

end NearDense93

#print axioms NearDense93.paired_congruence
#print axioms NearDense93.central_congruence
#print axioms NearDense93.double_odd_central
#print axioms NearDense93.rootless7
#print axioms NearDense93.rootless2
