import Lean
namespace EffectiveBoundedHub18

-- Exact number of disjoint ordered-in-cycle switch-edge choices is (L-4)(L-5)/2.
theorem switch_choices (L : Int) (h : 100 <= L) :
    9*L*L <= 10*(L-4)*(L-5) := by
  have p := Int.mul_nonneg (show 0 <= L by omega) (show 0 <= L-90 by omega)
  grind

-- If 0.9 N <= L, the forbidden-switch count is at most L^2/3.
-- All fractions have been cleared.
theorem switch_valid (L N : Int) (hL : 100 <= L) (hN : 9*N <= 10*L) :
    10*L*L <= 50*(L-4)*(L-5)-30*N*L := by
  have p := switch_choices L hL
  have t := Int.mul_nonneg (show 0 <= L by omega) (show 0 <= 10*L-9*N by omega)
  grind

-- The high-set double-count correction in the total missing-degree mass.
theorem high_mass (h t q d N : Int) (ht : 1 <= t) (hqt : t <= q)
    (hh : 0 <= h) (hh' : h <= 21*t) (hd : 1 <= d) (hN : 10000*q*q*d <= N) :
    100*d*(h*h+h) <= 5*N := by
  have p := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= 21*t-h by omega)
  have t1 := Int.mul_nonneg (show 0 <= 21*t by omega) (show 0 <= 21*t-h by omega)
  have t2 := Int.mul_nonneg (show 0 <= 21*t by omega) (show 0 <= t-1 by omega)
  have t3 := Int.mul_nonneg (show 0 <= q-t by omega) (show 0 <= q+t by omega)
  have x : h*h+h <= 462*q*q := by grind
  have y := Int.mul_le_mul_of_nonneg_right x (show 0 <= 100*d by omega)
  have z : 0 <= q*q*d := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  calc
    100*d*(h*h+h) = (h*h+h)*(100*d) := by grind
    _ <= (462*q*q)*(100*d) := y
    _ = 46200*(q*q*d) := by grind
    _ <= 50000*(q*q*d) := by omega
    _ <= 5*N := by grind

-- S <= t + 1/(10d) implies S/(1-epsilon) <= t+1/(4d),
-- for epsilon=1/(32 q d), t<=q, q,d>=2. Clear denominators.
theorem exponent_slack (q d t : Int) (hq : 2 <= q) (hd : 2 <= d) (ht : t <= q) :
    (20*d*t+2)*(32*q*d) <= (20*d*t+5)*(32*q*d-1) := by
  have p := Int.mul_nonneg (show 0 <= q-t by omega) (show 0 <= d by omega)
  have s := Int.mul_nonneg (show 0 <= q-2 by omega) (show 0 <= d-2 by omega)
  grind

-- Remainder bounds after third, second and first coefficients.
theorem tail_bound (D C : Int) (hD : 3 <= D) (hC : 1 <= C) :
    16*D*C*C*C+6*D*C*C+D*C+D+2 <= 32*D*C*C*C := by
  have p := Int.mul_nonneg (show 0 <= C-1 by omega) (show 0 <= D by omega)
  have p1 := Int.mul_nonneg (show 0 <= C-1 by omega) (show 0 <= D*C by grind)
  have p2 := Int.mul_nonneg (show 0 <= C-1 by omega) (show 0 <= D*C*C by grind)
  grind

#print axioms switch_choices
#print axioms switch_valid
#print axioms high_mass
#print axioms exponent_slack
#print axioms tail_bound
end EffectiveBoundedHub18
