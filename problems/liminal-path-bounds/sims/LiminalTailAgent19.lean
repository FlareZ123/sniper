import Std
namespace LiminalTailAgent19
private theorem sq (x : Rat) : 0 ≤ x*x := by
  rcases (show 0 ≤ x ∨ x ≤ 0 from Rat.le_total) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg h' h'
    grind

theorem quadraticFactor (k l : Rat) (hk : 5 ≤ k) (hl : 14*k-1 ≤ l) :
    (89/55 : Rat)*(22*k) ≤ 22*k+l-1 := by grind

theorem cubicFactor (k l : Rat) (hk : 50 ≤ k) (hl : 11*k-1 ≤ l) :
    (33/20 : Rat)*(726*k*k) ≤ 726*k*k+33*k*(l-1)+(l-1)*(l-2) := by
  have h1 : 0 ≤ l-1-(109/10)*k := by grind
  have h2 : 0 ≤ l-2-(109/10)*k := by grind
  have h3 : 0 ≤ (109/10 : Rat)*k := by grind
  have h4 := Rat.mul_nonneg h1 h2
  have h5 := Rat.mul_nonneg h1 h3
  have h6 := Rat.mul_nonneg h2 h3
  have h7 := Rat.mul_nonneg (show 0 ≤ k by grind) h1
  have h8 := sq k
  grind

theorem coverSmall (k z : Rat) (hk : 5 ≤ k) (hz : 0 ≤ z) :
    (55/89 : Rat)*(66*k*k+10*(k+1)*z) ≤ (7*k+z)*(7*k+z)-6*(7*k+z)+6 := by
  have h1 := Rat.mul_nonneg (show 0 ≤ k-5 by grind) (show 0 ≤ k-5 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ k-5 by grind) hz
  have h3 := sq z
  grind

theorem coverLarge (k z : Rat) (hk : 50 ≤ k) (hz : 0 ≤ z) :
    (20/33 : Rat)*(48*k*k+12*(k+1)*z) ≤ (11*k/2+z)*(11*k/2+z)-6*(11*k/2+z)+6 := by
  have h1 := Rat.mul_nonneg (show 0 ≤ k-50 by grind) (show 0 ≤ k-50 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ k-50 by grind) hz
  have h3 := sq z
  grind

theorem extendHorizon (s x : Rat) (hx : 3 ≤ x) (hs : x ≤ s) :
    x*x-6*x+6 ≤ s*s-6*s+6 := by
  have h := Rat.mul_nonneg (show 0 ≤ s-x by grind) (show 0 ≤ s+x-6 by grind)
  grind
#print axioms quadraticFactor
#print axioms cubicFactor
#print axioms coverSmall
#print axioms coverLarge
#print axioms extendHorizon
end LiminalTailAgent19
