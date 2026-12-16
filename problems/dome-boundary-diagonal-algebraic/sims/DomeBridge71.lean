import Std
namespace DomeBridge71

/-- The normalized circle center is strictly between the two Gram thresholds,
for 0 < s < 1 and |r^2-1| <= s(2+s). -/
theorem center_small (s z : Rat) (hs : 0 < s) (h1 : s < 1)
    (hz : z*z <= s*s*(2+s)*(2+s)) :
    z*z < 3*s*s*(4-s*s) := by
  have h : 0 < (1-s)*(2+s) := Rat.mul_pos (by grind) (by grind)
  have h' : 0 < s*s := Rat.mul_pos hs hs
  have hh : 0 < 4*(s*s)*((1-s)*(2+s)) := Rat.mul_pos (Rat.mul_pos (by grind) h') h
  grind

/-- The other radius range uses |r^2-1| < 2 and y=s^2 in [1,3]. -/
theorem center_large (y z : Rat) (h1 : 1 <= y) (h3 : y <= 3)
    (hz : z*z < 4) : z*z < 3*y*(4-y) := by
  have h : 0 <= (y-1)*(3-y) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- Half-circle criterion: the two squared normalized cutoffs sum to >1
because twice the squared Gram half-width exceeds the squared oscillation.
Here x=r^2, y=s^2, c=cos(alpha)^2. -/
theorem width_dominates (x y c : Rat) (hx : 0 < x) (hx3 : x < 3)
    (hy : 0 < y) (hy3 : y < 3) (hc : 0 <= c) (hc1 : c <= 1)
    (ham : y*c >= y-1) :
    (1-x/4)*(1-c) < 3*(4-y)/8 := by
  have ha : 0 < 1-x/4 := by grind
  have hh : (1-x/4)*(1-c) <= 1-x/4 := by
    have h := Rat.mul_le_mul_of_nonneg_left (show 1-c <= 1 by grind) (Rat.le_of_lt ha)
    grind
  by_cases h : y <= 4/3
  · grind
  · have hq : 0 <= (y-4/3)*(3-y) := Rat.mul_nonneg (by grind) (by grind)
    have hp : 8 < 3*y*(4-y) := by grind
    have hz : (1-x/4)*(1-c) <= 1-c := by
      have h := Rat.mul_le_mul_of_nonneg_right (show 1-x/4 <= 1 by grind) (show 0 <= 1-c by grind)
      grind
    have hz' := Rat.mul_le_mul_of_nonneg_left hz (Rat.le_of_lt hy)
    have hb : y*((1-x/4)*(1-c)) <= 1 := by grind
    have hlt : y*((1-x/4)*(1-c)) < y*(3*(4-y)/8) := by grind
    exact Rat.lt_of_mul_lt_mul_left hlt (Rat.le_of_lt hy)

/-- A matching of floor(p/2) shared bridges leaves ceil(3p/2) rhombi. -/
theorem matched_budget (n p : Nat) (h : 2*p <= 5*n) :
    2*p-p/2 <= (15*n+3)/4 := by omega

theorem exceptional (n : Nat) (h : 3 <= n) : 2*3 <= 3*n := by omega

#print axioms center_small
#print axioms center_large
#print axioms width_dominates
#print axioms matched_budget
#print axioms exceptional
end DomeBridge71
