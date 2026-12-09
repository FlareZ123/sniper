import Std

/-! Algebraic kernel for the uniform moving odd-root crossover.
The ordinary complex/real analytic proof supplies the multivariate ellipse
bound and hyperbolic Chebyshev estimates. -/
namespace BHCMovingRoot28
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The right endpoint uses the full y weight in the square, moving an
-- additional (1-y) into its second factor. This gains the required e power.
theorem right_split_square (x y d g c q P : R)
    (hP : P=g-c*y*(1-y)*q*q) :
    x*(1-x)*g+x*x*y+d*(1-x) =
      x*(1-x)*(P+d)+x*x*y*(1-q*q)
      +(1-x)*(1-x)*(d-c*c*y*(1-y)*(1-y)*q*q/4)
      +y*(q*(x+c*(1-x)*(1-y)/2))*(q*(x+c*(1-x)*(1-y)/2)) := by
  have h := congrArg (fun z : R => x*(1-x)*z) hP
  grind

theorem left_split_square (x y d g c q P : R)
    (hP : P=g-c*y*(1-y)*q*q) :
    x*(1-x)*g+x*x*y+d*(1-x) =
      x*(1-x)*(P+d)+x*x*y*(1-(1-y)*q*q)
      +(1-x)*(1-x)*(d-c*c*y*(1-y)*q*q/4)
      +y*(1-y)*(q*(x+c*(1-x)/2))*(q*(x+c*(1-x)/2)) := by
  have h := congrArg (fun z : R => x*(1-x)*z) hP
  grind

theorem right_filter_budget (e c d y q : R)
    (he : 0 ≤ e) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (h : (1-y)*(1-y)*q*q ≤ e*e)
    (hbudget : c*c*e*e ≤ 4*d) :
    0 ≤ d-c*c*y*(1-y)*(1-y)*q*q/4 := by
  have h1 := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := 1-y)) (OrderedRing.sq_nonneg (a := q))
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-y) (by grind : 0 ≤ (1-y)*(1-y)*q*q)
  have h3 := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := c)) (by grind : 0 ≤ e*e-y*(1-y)*(1-y)*q*q)
  grind

theorem left_filter_budget (e c d y q : R)
    (he : 0 ≤ e) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (h : y*(1-y)*q*q ≤ e) (hbudget : c*c*e ≤ 4*d) :
    0 ≤ d-c*c*y*(1-y)*q*q/4 := by
  have h1 := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := c)) (by grind : 0 ≤ e-y*(1-y)*q*q)
  grind

-- The normalized hyperbolic ratio calculation, separating the elementary
-- algebra from the analytic inputs E=exp(z), E-1<=z E, z=A*w<=2w.
theorem ratio_envelope (ratio w z E : R)
    (hw : 0 ≤ w) (hz : 0 ≤ z) (hz2 : z ≤ 2*w)
    (hE : 1 ≤ E) (hexp : E-1 ≤ z*E)
    (hr : ratio ≤ (1+w)*(1+w)*E) :
    ratio-1 ≤ (4*w+w*w)*E := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 2*w-z) (by grind : 0 ≤ E)
  grind

-- Exact normalization of the complex ellipse exponent in two variables.
-- Each Laurent monomial before multiplication by w^N has exponent i+j.
theorem laurent_degree_budget (a b N : Nat) (i j : Int)
    (hab : a+b ≤ N)
    (hi0 : -(a:Int) ≤ i) (hi1 : i ≤ (a:Int))
    (hj0 : -(b:Int) ≤ j) (hj1 : j ≤ (b:Int)) :
    0 ≤ (N:Int)+i+j ∧ (N:Int)+i+j ≤ 2*(N:Int) := by
  omega

-- Monotonicity of odd powers over the whole ordered field yields the
-- unshifted-to-shifted SOS comparison, not just interval monotonicity.
def npow (x : R) : Nat → R
  | 0 => 1
  | n+1 => npow x n*x

theorem npow_nonneg (x : R) (n : Nat) (hx : 0 ≤ x) : 0 ≤ npow x n := by
  induction n with
  | zero => simp [npow]; grind
  | succ n ih => exact OrderedRing.mul_nonneg ih hx

theorem npow_le (a b : R) (n : Nat) (ha : 0 ≤ a) (hab : a ≤ b) :
    npow a n ≤ npow b n := by
  induction n with
  | zero => simp [npow]
  | succ n ih =>
    have hb : 0 ≤ b := by grind
    have hb0 := npow_nonneg b n hb
    have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ npow b n-npow a n) ha
    have h2 := OrderedRing.mul_nonneg hb0 (by grind : 0 ≤ b-a)
    simp only [npow]
    grind

theorem npow_neg_two (x : R) (n : Nat) :
    npow (-x) (2*n)=npow x (2*n) ∧
      npow (-x) (2*n+1)= -npow x (2*n+1) := by
  induction n with
  | zero => simp [npow]; grind
  | succ n ih =>
    have ha : 2*(n+1)=2*n+2 := by omega
    have hb : 2*(n+1)+1=(2*n+2)+1 := by omega
    rw [hb,ha]
    simp only [npow]
    rw [ih.1]
    grind

theorem odd_power_le (a b : R) (n : Nat) (hab : a ≤ b) :
    npow a (2*n+1) ≤ npow b (2*n+1) := by
  by_cases ha : 0 ≤ a
  · exact npow_le a b _ ha hab
  · by_cases hb : 0 ≤ b
    · have hna : 0 ≤ -a := by grind
      have h1 := npow_nonneg (-a) (2*n+1) hna
      have h2 := (npow_neg_two (-a) n).2
      have h3 := npow_nonneg b (2*n+1) hb
      have h4 : -(-a)=a := by grind
      rw [h4] at h2
      grind
    · have hna : 0 ≤ -b := by grind
      have hnb : -b ≤ -a := by grind
      have h1 := npow_le (-b) (-a) (2*n+1) hna hnb
      have h2 := (npow_neg_two (-a) n).2
      have h3 := (npow_neg_two (-b) n).2
      have h4 : -(-a)=a := by grind
      have h5 : -(-b)=b := by grind
      rw [h4] at h2
      rw [h5] at h3
      grind

theorem shift_nonneg (z e : R) (n : Nat) (he : 0 ≤ e) :
    0 ≤ npow (z+e) (2*n+1)-npow z (2*n+1) := by
  have h := odd_power_le z (z+e) n (by grind)
  grind

-- Interior domination by a fixed small correction, used for either endpoint
-- z=y or z=1-y; both have y(1-y)<=z.
theorem odd_profile_dominates (z e t c : R) (n : Nat)
    (hz : 0 ≤ z) (he : 0 ≤ e) (ht : 0 ≤ t) (htz : t ≤ z)
    (hc0 : 0 ≤ c) (hc : c ≤ npow e n) :
    0 ≤ npow (z+e) (n+1)-c*t := by
  have h1 := npow_le e (z+e) n he (by grind)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ npow (z+e) n-c) (by grind : 0 ≤ z+e)
  have h3 := OrderedRing.mul_nonneg hc0 (by grind : 0 ≤ z+e-t)
  simp only [npow]
  grind

-- The singular facet has an extra sqrt(e) in each of two factors; dividing
-- by the exterior facet value u>=e cancels exactly, not by an extra degree.
theorem singular_scale_cancel (e u a b A B : R)
    (he : 0 < e) (heu : e ≤ u) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hab : a*b ≤ e*A*B) : a*b ≤ u*A*B := by
  have hu : 0 < u := by grind
  have hAB := OrderedRing.mul_nonneg hA hB
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ u-e) hAB
  grind

#print axioms right_split_square
#print axioms left_split_square
#print axioms right_filter_budget
#print axioms left_filter_budget
#print axioms ratio_envelope
#print axioms laurent_degree_budget
#print axioms npow_nonneg
#print axioms npow_le
#print axioms npow_neg_two
#print axioms odd_power_le
#print axioms shift_nonneg
#print axioms odd_profile_dominates
#print axioms singular_scale_cancel
end BHCMovingRoot28
