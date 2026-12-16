import Std

set_option maxHeartbeats 0
namespace BellBands88

-- H'' for a pole term, after clearing the positive fourth power of x+a.
-- For F(x)=((r-x)/(x+a))^2 its numerator is this expression.
theorem convex_numerator (r a x : Rat) (hr : 0 < r) (ha : 0 < a) (hx : x < r) :
    0 < 2*(r+a)*(3*r+a-2*x) := by
  have h1 : 0 < 2*(r+a) := by grind
  have h2 : 0 < 3*r+a-2*x := by grind
  exact Rat.mul_pos h1 h2

theorem convex_expand (r a x : Rat) :
    6*(r+a)^2-4*(r+a)*(x+a) = 2*(r+a)*(3*r+a-2*x) := by grind

-- If x=-t is before a negative pole -a and a>=r, that single
-- negative-residue term already exceeds the one simple positive residue.
theorem too_far_left (r a t : Rat) (hr : 0 < r) (ha : r <= a) (ht : a < t) :
    r*(t-a)^2 < a*(r+t)^2 := by
  have hpos : 0 < a+r := by grind
  have hsum : 0 < r+2*t-a := by grind
  have h1 := Rat.mul_pos (Rat.mul_pos hr hpos) hsum
  have h2 : 0 <= (a-r)*(r+t)^2 := Rat.mul_nonneg (show 0 <= a-r by grind) (Rat.pow_nonneg (show 0 <= r+t by grind))
  grind

-- If x=-t is after a negative pole -a and a<=r, the same obstruction.
theorem too_far_right (r a t : Rat) (ha : 0 < a) (har : a <= r) (ht : 0 < t) (hta : t < a) :
    r*(a-t)^2 < a*(r+t)^2 := by
  have h1 := Rat.mul_nonneg (show 0 <= r-a by grind) (Rat.mul_nonneg (show 0 <= a by grind) (show 0 <= r by grind))
  have h2 := Rat.mul_pos (Rat.mul_pos ha ht) (show 0 < 2*r+t by grind)
  have h3 := Rat.mul_pos (Rat.mul_pos (show 0 < r by grind) ht) (show 0 < 2*a-t by grind)
  grind

-- A positive contribution of multiplicity >=1 preserves the obstruction.
theorem multiplicity_obstruction (u v m : Rat) (hu : 0 <= u) (hm : 1 <= m) (h : v < u) :
    v < m*u := by
  have hp := Rat.mul_nonneg (show 0 <= m-1 by grind) hu
  grind

-- Difference across the positive pole, with a cleared denominator.
theorem cross_positive (r x y : Rat) :
    (r-x)+(y-r)=y-x := by grind

theorem square_lower (z c : Rat) (h : z = c*c) :
    0 <= z := by
  by_cases hc : 0 <= c
  · rw [h]; exact Rat.mul_nonneg hc hc
  · have hh := Rat.mul_nonneg (show 0 <= -c by grind) (show 0 <= -c by grind)
    grind

-- Exact source example phi1=-5/4, phi2=1/1000, then phi3=-lambda.
def prefixPoly (x : Rat) : Rat := (x+1/1000)*(x-5/4)+x

theorem prefix_literal (x : Rat) : prefixPoly x = x^2-249/1000*x-1/800 := by
  unfold prefixPoly; grind

def cubic (lambda x : Rat) : Rat :=
    x^3+(1751/1000-lambda)*x^2+(249/1000*lambda-1001/4000)*x+lambda/800

theorem next_literal (lambda x : Rat) :
    (x-lambda)*prefixPoly x+x*(2*x-249/1000)=cubic lambda x := by
  rw [prefix_literal]; unfold cubic; grind

def disc (b c d : Rat) : Rat := b^2*c^2-4*c^3-4*b^3*d-27*d^2+18*b*c*d

def sourceDisc (lambda : Rat) : Rat :=
    disc (1751/1000-lambda) (249/1000*lambda-1001/4000) (lambda/800)

-- If a monic cubic splits over the reals, its discriminant is nonnegative.
-- This polynomial identity is checked over Q, and the same expansion holds over R.
theorem disc_roots (u v w : Rat) :
    disc (-(u+v+w)) (u*v+u*w+v*w) (-(u*v*w)) = (u-v)^2*(u-w)^2*(v-w)^2 := by
  unfold disc; grind

theorem admitted0 : 0 < sourceDisc 0 := by unfold sourceDisc disc; grind
theorem rejected1 : sourceDisc 1 < 0 := by unfold sourceDisc disc; grind
theorem admittedMid : 0 < sourceDisc (5/4) := by unfold sourceDisc disc; grind
theorem rejectedMid : sourceDisc (3/2) < 0 := by unfold sourceDisc disc; grind
theorem admitted4 : 0 < sourceDisc 4 := by unfold sourceDisc disc; grind

#print axioms convex_numerator
#print axioms convex_expand
#print axioms too_far_left
#print axioms too_far_right
#print axioms multiplicity_obstruction
#print axioms cross_positive
#print axioms square_lower
#print axioms prefix_literal
#print axioms next_literal
#print axioms disc_roots
#print axioms admitted0
#print axioms rejected1
#print axioms admittedMid
#print axioms rejectedMid
#print axioms admitted4

-- Degree budget: each complementary gap consumes two units of
-- multiplicity in the real derivative numerator, including point components.
theorem component_budget (s components weight : Nat)
    (h1 : 2*(components-1) ≤ weight) (h2 : weight ≤ 2*s) :
    components ≤ s+1 := by omega

-- At the midpoint of two consecutive geometrically separated positive
-- roots, the distance to every root z on either side is at least z/4.
theorem midpoint_left (a b z : Rat) (ha : 0 < a) (hb : 2*a ≤ b)
    (hz : 0 < z) (hle : z ≤ a) : z/4 ≤ (a+b)/2-z := by grind

theorem midpoint_right (a b z : Rat) (ha : 0 < a) (hb : 2*a ≤ b)
    (hz : b ≤ z) : z/4 ≤ z-(a+b)/2 := by grind

-- If z exceeds 16 times the number of roots, each term of the
-- cleared derivative budget is strictly smaller than 1/count.
theorem separated_term (z d k : Rat) (hk : 0 < k) (hz : 16*k < z)
    (hd : z/4 ≤ d) : k*z < d*d := by
  have hz0 : 0 < z := by grind
  have h0 : 0 ≤ d-z/4 := by grind
  have h1 : 0 ≤ d+z/4 := by grind
  have hh := Rat.mul_nonneg h0 h1
  have hp := Rat.mul_pos hz0 (show 0 < z/16-k by grind)
  grind

-- An arbitrary list of nonnegative contributions, individually bounded
-- by a strict common cap, has the corresponding strict total bound.
def sumRat : List Rat → Rat
  | [] => 0
  | x::xs => x + sumRat xs

theorem sum_cap (xs : List Rat) (cap : Rat) (h : ∀ x ∈ xs, x < cap) :
    sumRat xs ≤ (xs.length : Rat)*cap := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [sumRat,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem sum_strict_cap (x : Rat) (xs : List Rat) (cap : Rat)
    (h : ∀ y ∈ x::xs, y < cap) : sumRat (x::xs) < ((x::xs).length : Rat)*cap := by
  have hx := h x (by simp)
  have hs := sum_cap xs cap (fun y hy => h y (by simp [hy]))
  simp only [sumRat,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat]
  grind

#print axioms component_budget
#print axioms midpoint_left
#print axioms midpoint_right
#print axioms separated_term
#print axioms sum_cap
#print axioms sum_strict_cap
end BellBands88
