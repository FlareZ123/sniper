import Std

namespace CantorvalItinerary43

/-- The three equal-ratio branches encode an arbitrary countable itinerary:
    each string of n zero letters followed by a sign is g_{n,sign}. -/
inductive Digit where | zero | minus | plus
  deriving DecidableEq

def branch (q : Rat) (d : Digit) (w : Rat) : Rat :=
  match d with
  | .zero => q*q*w
  | .minus => 2*q-q*q*w
  | .plus => 1-q+q*q*w

def compose (q : Rat) : List Digit → Rat → Rat
  | [], w => w
  | d :: ds, w => branch q d (compose q ds w)

def skip : Nat → List Digit
  | 0 => []
  | n+1 => .zero :: skip n

theorem skip_formula (q w : Rat) (n : Nat) :
    compose q (skip n) w = (q*q)^n*w := by
  induction n with
  | zero => simp [skip, compose]
  | succ n ih => simp [skip, compose, branch, ih, Rat.pow_succ]; grind

theorem skip_append (q w : Rat) (n : Nat) (d : Digit) :
    compose q (skip n ++ [d]) w = (q*q)^n*branch q d w := by
  induction n with
  | zero => simp [skip, compose]
  | succ n ih => simp [skip, compose, branch, ih, Rat.pow_succ]; grind

/-- Exact contraction, possibly with orientation reversal. -/
theorem branch_diff (q x y : Rat) (d : Digit) :
    branch q d x - branch q d y = q*q*(x-y) ∨
    branch q d x - branch q d y = -(q*q*(x-y)) := by
  cases d <;> simp only [branch] <;> grind

/-- Composed branches have exactly the contraction (q²)^length. -/
theorem prefix_diff (q x y : Rat) (ds : List Digit) :
    compose q ds x - compose q ds y = (q*q)^ds.length*(x-y) ∨
    compose q ds x - compose q ds y = -((q*q)^ds.length*(x-y)) := by
  induction ds with
  | nil => simp [compose]
  | cons d ds ih =>
    have hb := branch_diff q (compose q ds x) (compose q ds y) d
    simp only [compose, List.length_cons, Rat.pow_succ]
    rcases hb with hb | hb <;> rcases ih with ih | ih <;> grind

/-- The gap between the first and second basic intervals is 2q(1-q). -/
theorem gap_zero_minus (q x y : Rat) (hq : 1/4 ≤ q ∧ q ≤ 1/3)
    (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    branch q .minus y - branch q .zero x ≥ 1/3 := by
  have hq0 : 0 ≤ q := by grind
  have hq2 := Rat.mul_le_mul_of_nonneg_left hq.2 hq0
  have hxx := Rat.mul_le_mul_of_nonneg_left hx.2 (Rat.mul_nonneg hq0 hq0)
  have hyy := Rat.mul_le_mul_of_nonneg_left hy.2 (Rat.mul_nonneg hq0 hq0)
  simp [branch]
  grind

/-- The gap between the second and third basic intervals is at least 1-3q. -/
theorem gap_minus_plus (q x y : Rat) (hq0 : 0 ≤ q) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    branch q .plus y - branch q .minus x ≥ 1-3*q := by
  have hxx := Rat.mul_nonneg (Rat.mul_nonneg hq0 hq0) hx
  have hyy := Rat.mul_nonneg (Rat.mul_nonneg hq0 hq0) hy
  simp [branch]
  grind

/-- Uniform parameter Lipschitz bound for each branch on [0,1]. -/
theorem branch_parameter (p q w : Rat) (d : Digit)
    (hp : 0 ≤ p ∧ p ≤ 1/3) (hq : 0 ≤ q ∧ q ≤ 1/3)
    (hw : 0 ≤ w ∧ w ≤ 1) (hpq : q ≤ p) :
    -(2*(p-q)) ≤ branch p d w - branch q d w ∧
    branch p d w - branch q d w ≤ 2*(p-q) := by
  have h1 : 0 ≤ (p+q)*w := Rat.mul_nonneg (by grind) hw.1
  have h2 := Rat.mul_le_mul_of_nonneg_left hw.2 (show 0 ≤ p+q by grind)
  have h3 := Rat.mul_nonneg h1 (show 0 ≤ p-q by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right (show (p+q)*w ≤ 2/3 by grind) (show 0 ≤ p-q by grind)
  cases d <;> simp [branch] <;> constructor <;> grind

/-- The derivative of m(q)=(4q-2q²-1)/q² lies between 18 and 64
    for 1/4 <= q <= 1/3, by multiplication by q³>0. -/
theorem m_derivative_numerator (q : Rat) (hq : 1/4 ≤ q ∧ q ≤ 1/3) :
    18*(q*q*q) ≤ 2-4*q ∧ 2-4*q ≤ 64*(q*q*q) := by
  have hq0 : 0 ≤ q := by grind
  have hq2 := Rat.mul_le_mul_of_nonneg_right hq.2 hq0
  have hq3 := Rat.mul_le_mul_of_nonneg_right hq2 hq0
  have hu := Rat.mul_le_mul_of_nonneg_left hq.2 (show 0 ≤ (1/3:Rat)*(1/3) by grind)
  have hl2 := Rat.mul_le_mul_of_nonneg_right hq.1 hq0
  have hl3 := Rat.mul_le_mul_of_nonneg_right hl2 hq0
  have hl4 := Rat.mul_le_mul_of_nonneg_left hq.1 (show 0 ≤ (1/4:Rat) by grind)
  have hl5 := Rat.mul_le_mul_of_nonneg_right hl4 hq0
  have hl6 := Rat.mul_le_mul_of_nonneg_left hq.1 (show 0 ≤ (1/4:Rat)*(1/4) by grind)
  constructor <;> grind

/-- The 3-Lipschitz induction is preserved by a 2-Lipschitz branch
    and a 1/9 contraction of its input. -/
theorem lipschitz_budget (d e : Rat) (hd : 0 ≤ d) (he : 0 ≤ e ∧ e ≤ 3*d) :
    2*d+e/9 ≤ 3*d := by grind

/-- Parameter displacement estimates after inserting two roots into
    the two-sided transversality inequality. -/
theorem root_displacement (d v r delta : Rat) (_hd : 0 ≤ d)
    (hroot : 15*d ≤ v ∧ v ≤ 67*d)
    (hsep : delta*r ≤ v ∧ v ≤ r) :
    delta*r/67 ≤ d ∧ d ≤ r/15 := by constructor <;> grind

/-- The endpoint fixed point for the plus branch at any positive q. -/
theorem fixed_plus_crossmult (q w : Rat) (hw : (1+q)*w=1) :
    branch q .plus w=w := by simp [branch]; grind

/-- m(q)=1/(1+q) is equivalent to the paper's cubic after
    clearing q²(1+q); this identity checks the exact polynomial. -/
theorem endpoint_polynomial (q : Rat) :
    (4*q-2*q*q-1)*(1+q)-q*q = -(2*q*q*q-q*q-3*q+1) := by grind

#print axioms skip_formula
#print axioms skip_append
#print axioms branch_diff
#print axioms prefix_diff
#print axioms gap_zero_minus
#print axioms gap_minus_plus
#print axioms branch_parameter
#print axioms m_derivative_numerator
#print axioms lipschitz_budget
#print axioms root_displacement
#print axioms fixed_plus_crossmult
#print axioms endpoint_polynomial
end CantorvalItinerary43
