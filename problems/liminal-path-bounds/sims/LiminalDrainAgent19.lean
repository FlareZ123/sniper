import Std
namespace LiminalDrainAgent19
private theorem sq (x : Rat) : 0 ≤ x*x := by
  rcases (show 0 ≤ x ∨ x ≤ 0 from Rat.le_total) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg h' h'
    grind
theorem thresholdSmall (k : Rat) (hk : 5 ≤ k) : k/2+4 ≤ (11*k+1)/8 := by grind
theorem thresholdLarge (k : Rat) (hk : 50 ≤ k) : k/3+4 ≤ (11*k+1)/25 := by grind
theorem mixSmall (x : Rat) : -(27/40 : Rat)*x*x+2*x-9/8 ≤ 77/216 := by
  have h := sq (27*x-40)
  grind
theorem mixLarge (x : Rat) : -(19/25 : Rat)*x*x+2*x-26/25 ≤ 131/475 := by
  have h := sq (19*x-25)
  grind
theorem reciprocal (a : Rat) (ha : 0 ≤ a) : 2*(a+1)*(a+1) ≤ (a+2)*(2*a+1) := by
  have h := sq a
  grind
theorem backlogSmall (k : Rat) (hk : 5 ≤ k) :
    (33/2 : Rat)*((11/10)*(77/216)*(11*k+2)/2+1/10) ≤ 38*k := by grind
theorem backlogLarge (k : Rat) (hk : 50 ≤ k) :
    (275/19 : Rat)*((11/10)*(131/475)*(11*k+2)/2+1/10) ≤ 25*k := by grind
theorem coverSmall (k z : Rat) (hk : 5 ≤ k) (hz : 0 ≤ z) :
    (2/3 : Rat)*(38*k*k+10*(k+1)*z) ≤ (6*k+z)*(6*k+z)-6*(6*k+z)+6 := by
  have h1 := sq (k-5)
  have h2 := Rat.mul_nonneg (show 0 ≤ k-5 by grind) hz
  have h3 := sq z
  grind
theorem coverLarge (k z : Rat) (hk : 50 ≤ k) (hz : 0 ≤ z) :
    (2/3 : Rat)*(25*k*k+12*(k+1)*z) ≤ (9*k/2+z)*(9*k/2+z)-6*(9*k/2+z)+6 := by
  have h1 := sq (k-50)
  have h2 := Rat.mul_nonneg (show 0 ≤ k-50 by grind) hz
  have h3 := sq z
  grind
#print axioms thresholdSmall
#print axioms thresholdLarge
#print axioms mixSmall
#print axioms mixLarge
#print axioms reciprocal
#print axioms backlogSmall
#print axioms backlogLarge
#print axioms coverSmall
#print axioms coverLarge
end LiminalDrainAgent19
