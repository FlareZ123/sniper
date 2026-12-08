import Std
import Lean

namespace MedialMixedSquareCritic

-- Composite trapezoid upper bound for the reciprocal on [0,1/2].
-- Multiplication by L^2+4 is included in the exact certificate.
def L : Rat := 6279 / 2500

def reciprocal (i : Nat) : Rat := 1 / (4 + L * (i : Rat) / 48)

def trap48 : Rat :=
  ((reciprocal 0 + reciprocal 48) / 2 +
    ((List.range 47).map fun i => reciprocal (i+1)).foldl (· + ·) 0) / 96

theorem trapezoid_bound : (L^2 + 4) * trap48 < 1 := by decide +kernel

-- The rational integrand (D^2+4)/(4+2Dt) increases for D>=2.
-- This is the exact numerator of the cross-multiplied difference.
theorem monotone_numerator (D E t : Rat) (hD : 2 ≤ D) (hE : D ≤ E)
    (ht : 0 ≤ t) :
    0 ≤ (E^2+4)*(4+2*D*t) - (D^2+4)*(4+2*E*t) := by
  have hDE : 0 ≤ (D-2)*(E-2) := Rat.mul_nonneg (by grind) (by grind)
  have hprod : 0 ≤ D*E-4 := by grind
  have hterm : 0 ≤ (2*t)*(D*E-4) := Rat.mul_nonneg (by grind) hprod
  have hsum : 0 ≤ 4*(E+D)+2*t*(D*E-4) := by grind
  have h := Rat.mul_nonneg (show 0 ≤ E-D by grind) hsum
  grind

-- Endpoint-cleared trapezoid convexity gap and its sign.
theorem chord_gap_nonnegative (a b t : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ ((1-t)*b+t*a)*((1-t)*a+t*b)-a*b := by
  have hprod : 0 ≤ t*(1-t) := Rat.mul_nonneg ht (by grind)
  have hab : 0 ≤ (a-b)^2 := by
    by_cases h : 0 ≤ a-b
    · exact Rat.pow_nonneg h
    · have hp : 0 ≤ (-(a-b))^2 := Rat.pow_nonneg (by grind)
      grind
  have h := Rat.mul_nonneg hprod hab
  grind

-- Exact integrated projection polynomial. For g on an interval of length
-- 1/2, G=int g and E=int g^2, this is the squared norm of
-- P(t,u)=2g(t)+2g(u)-4G after expanding and integrating each term.
theorem marginal_projection_norm (G E : Rat) :
    2*4*(1/2)*E + 8*G^2 - 2*16*G*(1/2)*G + 16*G^2*(1/4)
      = 4*E - 4*G^2 := by grind

-- Pair-budget same-color term: min(u,v)^2 is the integral of 2t
-- over the common threshold interval; the off-diagonal term is uv.
theorem square_budget_split (a b c : Rat) :
    (a + b + c)^2 = a^2 + b^2 + c^2 + 2*(a*b + a*c + b*c) := by grind

theorem min_square_le_product (u v : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    min u v ^ 2 ≤ u * v := by
  by_cases h : u ≤ v
  · have hm : min u v = u := by grind
    have hh := Rat.mul_nonneg hu (show 0 ≤ v-u by grind)
    grind
  · have hvu : v ≤ u := by grind
    have hm : min u v = v := by grind
    have hh := Rat.mul_nonneg hv (show 0 ≤ u-v by grind)
    grind

-- Convexity of the reciprocal, used in the composite trapezoid bound.
-- The cleared-denominator identity is exactly the Jensen gap.
theorem reciprocal_chord_numerator (a b t : Rat) :
    ((1-t)*b+t*a)*((1-t)*a+t*b)-a*b = t*(1-t)*(a-b)^2 := by grind

-- Exact finite sum and ordered off-diagonal expansion for any number of colors.
def rs : List Rat → Rat
  | [] => 0
  | x :: xs => x + rs xs

def sqs : List Rat → Rat
  | [] => 0
  | x :: xs => x^2 + sqs xs

def off : List Rat → Rat
  | [] => 0
  | x :: xs => 2*x*rs xs + off xs

theorem arbitrary_square_split (xs : List Rat) :
    rs xs ^ 2 = sqs xs + off xs := by
  induction xs with
  | nil => simp [rs, sqs, off]; grind
  | cons x xs ih => simp only [rs, sqs, off]; grind

theorem square_nonnegative (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hh : 0 ≤ -x := by grind
    have hsq : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    grind

theorem shifted_square_sum (x : Rat) (xs : List Rat) :
    0 ≤ (xs.length : Rat)*x^2 - 2*x*rs xs + sqs xs := by
  induction xs with
  | nil => simp [rs, sqs]; grind
  | cons y ys ih =>
    simp only [List.length_cons, rs, sqs]
    have hp := square_nonnegative (x-y)
    grind

theorem finite_cauchy (xs : List Rat) :
    rs xs ^ 2 ≤ (xs.length : Rat)*sqs xs := by
  induction xs with
  | nil => simp [rs, sqs]; grind
  | cons x xs ih =>
    simp only [List.length_cons, rs, sqs]
    have hp := shifted_square_sum x xs
    grind

#print axioms arbitrary_square_split
#print axioms square_nonnegative
#print axioms shifted_square_sum
#print axioms finite_cauchy
#print axioms trapezoid_bound
#print axioms monotone_numerator
#print axioms chord_gap_nonnegative
#print axioms marginal_projection_norm
#print axioms square_budget_split
#print axioms min_square_le_product
#print axioms reciprocal_chord_numerator
end MedialMixedSquareCritic
