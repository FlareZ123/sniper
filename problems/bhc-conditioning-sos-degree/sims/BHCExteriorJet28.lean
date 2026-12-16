import Std

namespace BHCExteriorJet28
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The general split square: g is the fixed normal polynomial, P its
-- globally nonnegative correction, and q the bounded edge filter.
theorem split_square (x y d g c q P : R)
    (hP : P = g-c*y*(1-y)*q*q) :
    x*(1-x)*g+x*x*y+d*(1-x) =
      x*(1-x)*(P+d)
      + x*x*y*(1-(1-y)*q*q)
      + (1-x)*(1-x)*(d-c*c*y*(1-y)*q*q/4)
      + y*(1-y)*(q*(x+c*(1-x)/2))*(q*(x+c*(1-x)/2)) := by
  have h := congrArg (fun z : R => x*(1-x)*z) hP
  grind

theorem generator_product (t : R) :
    t*(1-t) = t*(1-t)*(1-t)+(1-t)*t*t := by grind

-- Multiplying an inactive factor by the facet polynomial itself, rather
-- than its square root, gives a bounded polynomial on the whole square.
theorem facet_square_bound (w z : R) (hw : 0 ≤ w) (hw1 : w ≤ 1)
    (hz : 0 ≤ z) : w*w*z ≤ w*z := by
  have h0 := OrderedRing.mul_nonneg hw (by grind : 0 ≤ 1-w)
  have h1 := OrderedRing.mul_nonneg h0 hz
  grind

theorem weighted_jet (w a b : R) (hw : w ≠ 0) :
    w*(2*a*b)=2*(w*a)*(w*b)/w := by grind

theorem interior_budget (d c y q : R) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hq : q*q ≤ 1) (hc : c*c ≤ 16*d) :
    0 ≤ d-c*c*y*(1-y)*q*q/4 := by
  have h0 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ 1-y)
  have h1 := OrderedRing.sq_nonneg (a := 2*y-1)
  have h2 := OrderedRing.mul_nonneg h0 (by grind : 0 ≤ 1-q*q)
  have h3 := OrderedRing.sq_nonneg (a := c)
  have h4 := OrderedRing.mul_nonneg h3 (by grind : 0 ≤ 1-4*y*(1-y)*q*q)
  grind

theorem middle_factor (y q : R) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hq : q*q ≤ 1) : 0 ≤ y*(1-(1-y)*q*q) := by
  have h0 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-y) (by grind : 0 ≤ 1-q*q)
  have h1 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ 1-(1-y)*q*q)
  exact h1

-- Finite geometric second moment. This is the exact bound needed in
-- the total-degree Chebyshev extrapolation of the first normal jet.
def natScalar : Nat → R
  | 0 => 0
  | n+1 => natScalar n + 1

def power (t : R) : Nat → R
  | 0 => 1
  | n+1 => power t n * t

def sqSum (t : R) : Nat → R
  | 0 => 0
  | n+1 => sqSum t n + (natScalar (n+1) : R)^2 * power t (n+1)

theorem sqSum_tail (t : R) (n : Nat) :
    (1-t)^3 * sqSum t n =
      t*(1+t) - power t (n+1)*((((natScalar n : R)*(1-t)+1)^2)+t) := by
  induction n with
  | zero => simp [sqSum, natScalar, power]; grind
  | succ n ih =>
    simp only [sqSum, natScalar, power] at *
    grind

theorem power_nonneg (t : R) (n : Nat) (ht : 0 ≤ t) : 0 ≤ power t n := by
  induction n with
  | zero => simp [power]; grind
  | succ n ih => exact OrderedRing.mul_nonneg ih ht

theorem sqSum_scaled_bound (t : R) (n : Nat) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    (1-t)^3 * sqSum t n ≤ t*(1+t) := by
  rw [sqSum_tail]
  have h0 := OrderedRing.sq_nonneg (a := (natScalar n : R)*(1-t)+1)
  have hp := power_nonneg t (n+1) ht
  have h1 := OrderedRing.mul_nonneg hp (by grind : 0 ≤ ((natScalar n : R)*(1-t)+1)^2+t)
  grind

#print axioms split_square
#print axioms generator_product
#print axioms facet_square_bound
#print axioms weighted_jet
#print axioms interior_budget
#print axioms middle_factor
#print axioms sqSum_tail
#print axioms power_nonneg
#print axioms sqSum_scaled_bound
end BHCExteriorJet28
