import Std

namespace LongCycleComplete23

-- All numbers are exact rationals. These check the algebraic constants in the
-- proof, not the analytic transfer theorem or the finite recurrence scanner.

def momentBound (d : Nat) : Rat := (2 + (25/16 : Rat) * (d : Rat)) / (15 - (d : Rat))
def shift (d : Nat) : Rat := (6 - (d : Rat)) / 4
def threshold (d : Nat) : Rat :=
  (d : Rat)+4-((d : Rat)+shift d)^2/((d : Rat)+4)
def pivot (d : Nat) : Rat := (25/4 + (shift d)^2-threshold d)/(2*shift d)

def startingCheck (d : Nat) : Bool :=
  decide (0 < shift d ∧ shift d < 4 ∧ 0 < pivot d ∧
    4*momentBound d+(shift d)^2 < threshold d ∧
    (pivot d)^2 < (25/4-4*momentBound d)/2 ∧
    (3+(25/16 : Rat)*(d : Rat))/(24-(d : Rat)) ≤ momentBound d)

theorem six_starting_checks : (List.range 6).all startingCheck = true := by decide +kernel

theorem centered_threshold (d : Nat) (hd : 6 ≤ d) :
    25 * (d+4) < 4*(8*d+16) := by omega

theorem outlier_budget : (25/16 : Rat)*(1/4)*(2+1/4) < 1 := by decide +kernel

theorem outlier_moment (a b c : Rat) (hc : c ≤ 1) (h : a*a-b*b ≤ 1) :
    -3 ≤ b*b-2*c-a*a := by grind

theorem shift_square_identity (d s v : Rat) :
    (d+4)*(4*(1+s*s)+d*(1-s)*(1-s)-2*v*s)
      - ((d+4)*(d+4)-(d+v)*(d+v)) =
      ((d+4)*s-d-v)*((d+4)*s-d-v) := by grind

theorem convex_endpoint_identity (x b c : Rat) :
    2*x*x-2*b*x+c = c + 2*x*(x-b) := by grind

theorem first_pair_vertex (a b : Rat) :
    5*(2*a/5)*(2*a/5)-4*a*(2*a/5)+a*a+b*b-1 = a*a/5+b*b-1 := by grind

-- The numerical bounds produced by the exact certificate for every k >= 37
-- are a <= 19/1000, d <= 39/100. These rounded-up rational values suffice.
theorem large_cutoff_ratio_bounds :
    (2*(19/1000 : Rat)/(1-19/1000) ≤ 1/4) ∧
    (2*(39/100 : Rat)/(1-19/1000)^2 < 1) := by decide +kernel

#print axioms six_starting_checks
#print axioms centered_threshold
#print axioms outlier_budget
#print axioms outlier_moment
#print axioms shift_square_identity
#print axioms convex_endpoint_identity
#print axioms first_pair_vertex
#print axioms large_cutoff_ratio_bounds
end LongCycleComplete23
