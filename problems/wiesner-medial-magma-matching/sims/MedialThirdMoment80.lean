import Std
import Lean

namespace MedialThirdMoment80

-- All exact arithmetic; no native_decide or added axioms.
def cutoff : Rat := 2537 / 1000
def B (D : Rat) : Rat := D^2 + 3 - D/2 + D^3/16
def W (D t : Rat) : Rat := 3 + (3*D/2+3)*t + 3*D*t^2/4
def recW (i : Nat) : Rat := 1 / W cutoff ((i : Rat)/64)
def trap32 : Rat := ((recW 0 + recW 32)/2 +
  ((List.range 31).map fun i => recW (i+1)).foldl (· + ·) 0)/64

theorem exact_cutoff : B cutoff * trap32 < 1 := by decide +kernel

theorem cutoff_better : (6279/2500 : Rat) < cutoff := by decide +kernel

theorem cube_lower : (13638/10000 : Rat)^3 < cutoff := by decide +kernel

-- Every nonnegative integral triple incidence has this affine lower bound.
-- The subtraction at zero is deliberately not truncated on the whole cube.
theorem integer_triple (d : Nat) : 2*d ≤ d*(d-1)+2 := by
  cases d with
  | zero => decide
  | succ d => cases d with
    | zero => decide
    | succ d => cases d with
      | zero => decide
      | succ d =>
        have h : 2 ≤ d.succ.succ.succ - 1 := by omega
        have hm := Nat.mul_le_mul_left d.succ.succ.succ h
        change 2*d.succ.succ.succ ≤ d.succ.succ.succ*(d.succ.succ.succ-1)+2
        rw [Nat.mul_comm 2]
        exact Nat.le_trans hm (Nat.le_add_right _ _)

theorem cubic_partition (x y z : Rat) :
    (x+y+z)^3 = x^3+y^3+z^3 +
      3*(x^2*y+x^2*z+y^2*x+y^2*z+z^2*x+z^2*y) + 6*x*y*z := by grind

-- Coefficient matching of the combined square/cube budgets at weight 3/4.
theorem budget_weight (D t : Rat) :
    (3/4)*(4+2*D*t)+(1/4)*(3*D*t^2+12*t) = W D t := by
  simp [W]; grind

theorem budget_constant (D : Rat) :
    D^2+4*(3/4)-(1/4)*(2*D-D^3/4)=B D := by
  simp [B]; grind

-- Positivity of the cleared monotonicity numerator: B/W increases with D>=2.
theorem monotone_numerator (D E t : Rat) (hD : 2 ≤ D) (hE : D ≤ E)
    (ht : 0 ≤ t) : 0 ≤ B E * W D t - B D * W E t := by
  let C := 3+3*t
  let K := 3*t/2+3*t^2/4
  have hC : 0 ≤ C := by dsimp [C]; grind
  have ht2 : 0 ≤ t^2 := Rat.pow_nonneg ht
  have hK : 0 ≤ K := by dsimp [K]; grind
  have hD0 : 0 ≤ D := by grind
  have hE0 : 0 ≤ E := by grind
  have hD2 : 0 ≤ D^2-4 := by
    have h := Rat.mul_nonneg (show 0 ≤ D-2 by grind) (show 0 ≤ D+2 by grind)
    grind
  have hDE : 0 ≤ D*E := Rat.mul_nonneg hD0 hE0
  have hE2 : 0 ≤ E^2 := Rat.pow_nonneg hE0
  have hD2' : 0 ≤ D^2 := Rat.pow_nonneg hD0
  have ha : 0 ≤ E+D-1/2+(E^2+E*D+D^2)/16 := by grind
  have hb : 0 ≤ D*E-3+(D*E)*(D+E)/16 := by
    have hx : 0 ≤ D*(E-D) := Rat.mul_nonneg hD0 (by grind)
    have hp : 0 ≤ (D*E)*(D+E) := Rat.mul_nonneg hDE (by grind)
    grind
  have hc := Rat.mul_nonneg hC ha
  have hk := Rat.mul_nonneg hK hb
  have hh := Rat.mul_nonneg (show 0 ≤ E-D by grind) (show 0 ≤ C*(E+D-1/2+(E^2+E*D+D^2)/16)+K*(D*E-3+(D*E)*(D+E)/16) by grind)
  dsimp [B,W,C,K] at *
  grind

-- Derivative numerator for reciprocal of a positive quadratic.
theorem reciprocal_convex_numerator (a b c t : Rat) :
    2*(b+2*c*t)^2-(a+b*t+c*t^2)*(2*c) =
      2*(b^2-a*c)+6*b*c*t+6*c^2*t^2 := by grind

#print axioms exact_cutoff
#print axioms cutoff_better
#print axioms cube_lower
#print axioms integer_triple
#print axioms cubic_partition
#print axioms budget_weight
#print axioms budget_constant
#print axioms monotone_numerator
#print axioms reciprocal_convex_numerator

end MedialThirdMoment80
