import Std

/- Algebraic core of the two-parameter BHC square crossover.  The polynomial
   identities, all positivity reductions, and Chebyshev recurrences are checked
   over arbitrary linearly ordered fields. Analytic extrapolation and degree
   bookkeeping are proved in the accompanying manuscript. -/
namespace BHCCrossover109
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def f (x y d e : R) : R := x*y + e*x*(1-x) + d*(1-x)

-- T_k and U_{k-1}, with U_{-1}=0, using the coupled recurrence.
def cheb (z : R) : Nat → R × R
  | 0 => (1,0)
  | n+1 => let (t,u) := cheb z n; (z*t+(z*z-1)*u,t+z*u)

def T (z : R) (n : Nat) : R := (cheb z n).1
def U (z : R) (n : Nat) : R := (cheb z n).2

theorem T_succ (z : R) (n : Nat) : T z (n+1) = z*T z n+(z*z-1)*U z n := by
  rfl

theorem U_succ (z : R) (n : Nat) : U z (n+1) = T z n+z*U z n := by
  rfl

theorem cheb_identity (z : R) (n : Nat) :
    T z n*T z n + (1-z*z)*U z n*U z n=1 := by
  induction n with
  | zero => simp [T,U,cheb]; grind
  | succ n ih => rw [T_succ,U_succ]; grind

theorem T_unit (z : R) (n : Nat) (hz : -1 ≤ z) (hz1 : z ≤ 1) :
    -1 ≤ T z n ∧ T z n ≤ 1 := by
  have h := cheb_identity z n
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-z) (by grind : 0 ≤ 1+z)
  have h2 := OrderedRing.sq_nonneg (a := U z n)
  have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-z*z) h2
  constructor
  · apply Classical.byContradiction
    intro hn
    have hp := OrderedRing.mul_pos (by grind : 0 < -1-T z n) (by grind : 0 < 1-T z n)
    grind
  · apply Classical.byContradiction
    intro hn
    have hp := OrderedRing.mul_pos (by grind : 0 < T z n-1) (by grind : 0 < T z n+1)
    grind

-- A field-valued natural counter avoids any dependency on Mathlib casts.
def count : Nat → R
  | 0 => 0
  | n+1 => count n+1

theorem count_nonneg (n : Nat) : (0:R) ≤ count n := by
  induction n with
  | zero => simp [count] <;> grind
  | succ n ih => simp [count]; grind

theorem U_unit (z : R) (n : Nat) (hz : -1 ≤ z) (hz1 : z ≤ 1) :
    -count n ≤ U z n ∧ U z n ≤ count n := by
  induction n with
  | zero => simp [U,cheb,count] <;> grind
  | succ n ih =>
    have ht := T_unit z n hz hz1
    have hc : (0:R) ≤ count n := count_nonneg n
    have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-z) (by grind : 0 ≤ count n-U z n)
    have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+z) (by grind : 0 ≤ count n+U z n)
    have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-z) (by grind : 0 ≤ count n+U z n)
    have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+z) (by grind : 0 ≤ count n-U z n)
    rw [U_succ]; simp [count]; grind

theorem outside_positive (z : R) (n : Nat) (hz : 1 ≤ z) :
    1 ≤ T z n ∧ count n ≤ U z n := by
  induction n with
  | zero => simp [T,U,cheb,count] <;> grind
  | succ n ih =>
    have hc : (0:R) ≤ count n := count_nonneg n
    have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ z-1) (by grind : 0 ≤ T z n)
    have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ z-1) (by grind : 0 ≤ z+1)
    have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ z*z-1) (by grind : 0 ≤ U z n)
    have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ z-1) (by grind : 0 ≤ U z n)
    rw [T_succ,U_succ]; simp [count]; grind

theorem outside_monotone (z w : R) (n : Nat) (hz : 1 ≤ z) (hzw : z ≤ w) :
    T z n ≤ T w n ∧ U z n ≤ U w n := by
  induction n with
  | zero => simp [T,U,cheb] <;> grind
  | succ n ih =>
    have hp := outside_positive z n hz
    have hc : (0:R) ≤ count n := count_nonneg n
    have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ w-z) (by grind : 0 ≤ T z n)
    have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ w) (by grind : 0 ≤ T w n-T z n)
    have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ w-z) (by grind : 0 ≤ w+z)
    have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ w*w-z*z) (by grind : 0 ≤ U z n)
    have h5 := OrderedRing.mul_nonneg (by grind : 0 ≤ w-1) (by grind : 0 ≤ w+1)
    have h6 := OrderedRing.mul_nonneg (by grind : 0 ≤ w*w-1) (by grind : 0 ≤ U w n-U z n)
    have h7 := OrderedRing.mul_nonneg (by grind : 0 ≤ w-z) (by grind : 0 ≤ U z n)
    have h8 := OrderedRing.mul_nonneg (by grind : 0 ≤ w) (by grind : 0 ≤ U w n-U z n)
    rw [T_succ,T_succ,U_succ,U_succ]; grind

theorem U_weighted (y : R) (n : Nat) (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    4*y*(1-y)*U (1-2*y) n*U (1-2*y) n ≤ 1 := by
  have h := cheb_identity (1-2*y) n
  have hs := OrderedRing.sq_nonneg (a := T (1-2*y) n)
  grind

-- Global positivity of the y-approximant.  The three interval branches and
-- the strict negative branch are checked without polynomial assumptions.
def py (y e c q : R) : R := y+e-c*y*(1-y)*q*q

theorem py_inside (y e c q : R) (hy : 0 ≤ y) (hy1 : y ≤ 1) (he : 0 ≤ e)
    (hc : 0 ≤ c) (hc1 : c ≤ 1) (hq : q*q ≤ 1) : 0 ≤ py y e c q := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h0 := OrderedRing.mul_nonneg hc (by grind : 0 ≤ 1-q*q)
  have h1 := OrderedRing.mul_nonneg hc (by grind : 0 ≤ q*q)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ y) (by grind : 0 ≤ 1-c*q*q)
  have h3 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hy hy) (by grind : 0 ≤ c*q*q)
  have hs2 := OrderedRing.sq_nonneg (a := y)
  unfold py
  grind

theorem py_right (y e c q : R) (hy : 1 ≤ y) (he : 0 ≤ e) (hc : 0 ≤ c) :
    0 ≤ py y e c q := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ y) (by grind : 0 ≤ y-1)
  have h2 := OrderedRing.mul_nonneg hc h1
  have h3 := OrderedRing.mul_nonneg h2 hs
  unfold py
  grind

theorem py_near_left (y e c q : R) (hy : -e ≤ y) (hy0 : y ≤ 0) (hc : 0 ≤ c) :
    0 ≤ py y e c q := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ -y) (by grind : 0 ≤ 1-y)
  have h2 := OrderedRing.mul_nonneg hc h1
  have h3 := OrderedRing.mul_nonneg h2 hs
  unfold py
  grind

theorem py_far_left (y e c q : R) (hy : y ≤ 0) (he : 0 ≤ e)
    (hcq : 1 ≤ c*q*q) : 0 ≤ py y e c q := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ -y) (by grind : 0 ≤ 1-y)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ c*q*q-1)
  have hs := OrderedRing.sq_nonneg (a := y)
  unfold py
  grind

-- The x-filter uses a third power of (1-x), leaving a square for d.
def px (x q : R) : R := x-x*(1-x)*(1-x)*(1-x)*q*q

theorem px_inside (x q : R) (hx : 0 ≤ x) (hx1 : x ≤ 1) (hq : q*q ≤ 1) :
    0 ≤ px x q := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-x) (by grind : 0 ≤ 1-x)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ 1-x)
  have h3 := OrderedRing.mul_nonneg h2 (by grind : 0 ≤ 1-q*q)
  have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ x) (by grind : 0 ≤ 1-x)
  have h5 := OrderedRing.mul_nonneg h4 (by grind : 0 ≤ 1-x)
  have h6 := OrderedRing.mul_nonneg (by grind : 0 ≤ x) (by grind : 0 ≤ 1-(1-x)*(1-x)*(1-x)*q*q)
  unfold px
  grind

theorem px_right (x q : R) (hx : 1 ≤ x) : 0 ≤ px x q := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.sq_nonneg (a := x-1)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ x-1)
  have h3 := OrderedRing.mul_nonneg h2 hs
  have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ x) h3
  unfold px
  grind

theorem px_left (x q : R) (hx : x ≤ 0) (hq : 1 ≤ q*q) : 0 ≤ px x q := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ -x) (by grind : 0 ≤ 1-x)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ 1-x)
  have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ -x) (by grind : 0 ≤ 3-3*x+x*x)
  have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ (1-x)*(1-x)*(1-x)) (by grind : 0 ≤ q*q-1)
  have h5 := OrderedRing.mul_nonneg (by grind : 0 ≤ -x) (by grind : 0 ≤ (1-x)*(1-x)*(1-x)*q*q-1)
  unfold px
  grind

theorem x_residual_nonnegative (x e q : R) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (he : 0 ≤ e) (hq : q*q ≤ 1) :
    0 ≤ e*x*(1-x)*(1-(1-x)*(1-x)*q*q) := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.sq_nonneg (a := 1-x)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ x) (by grind : 0 ≤ 2-x)
  have h3 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ 1-q*q)
  have h4 := OrderedRing.mul_nonneg hx (by grind : 0 ≤ 1-x)
  have h5 := OrderedRing.mul_nonneg he h4
  have h6 := OrderedRing.mul_nonneg h5 (by grind : 0 ≤ 1-(1-x)*(1-x)*q*q)
  grind

-- Bilinear product certificate with d >= A*B; a,b bounded interval polynomials.
theorem product_identity (a b A B r s : R) (h : r*s=1) (ha : r*r*A*A=A*B)
    (hb : s*s*B*B=A*B) :
    a*b+A*B = (r*a+s*b)*(r*a+s*b)/2
      + r*r*(A*A-a*a)/2 + s*s*(B*B-b*b)/2 := by grind

theorem square_remainder (a A : R) (ha : 0 ≤ a) (hA : a ≤ A) :
    0 ≤ A*A-a*a := by
  have h := OrderedRing.mul_nonneg (by grind : 0 ≤ A-a) (by grind : 0 ≤ A+a)
  grind

-- Complete two-filter algebraic decomposition before applying the product certificate.
theorem crossover_identity (x y d e q r c : R) :
    f x y d e = y*px x q + e*x*(1-x)*(1-(1-x)*(1-x)*q*q)
      + x*(1-x)*(1-x)*(1-x)*q*q*py y e c r
      + (1-x)*(1-x)*(x*(1-x)*q*q*(c*y*(1-y)*r*r)+d)
      + d*x*(1-x) := by
  unfold f px py
  grind

-- Sharp fixed-e certificate: split the Chebyshev square across cross factors.
theorem sharp_identity (x y d e c q : R) :
    f x y d e = x*(1-x)*(py y e c q+d)
      + x*x*y*(1-(1-y)*q*q)
      + (1-x)*(1-x)*(d-c*c*y*(1-y)*q*q/4)
      + y*(1-y)*(q*(x+c*(1-x)/2))*(q*(x+c*(1-x)/2)) := by
  unfold f py
  grind

theorem sharp_first_remainder (y q : R) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hq : q*q ≤ 1) : 0 ≤ y*(1-(1-y)*q*q) := by
  have hs := OrderedRing.sq_nonneg (a := q)
  have h1 := OrderedRing.mul_nonneg hy hs
  have h2 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ 1-(1-y)*q*q)
  grind

theorem sharp_second_remainder (y q c d : R) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hq : q*q ≤ 1) (hc : c*c ≤ 16*d) : 0 ≤ d-c*c*y*(1-y)*q*q/4 := by
  have hs := OrderedRing.sq_nonneg (a := y-1/2)
  have hq0 := OrderedRing.sq_nonneg (a := q)
  have hc0 := OrderedRing.sq_nonneg (a := c)
  have h1 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ 1-y)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ 1-q*q)
  have h3 := OrderedRing.mul_nonneg hc0 (by grind : 0 ≤ 1/4-y*(1-y)*q*q)
  grind

-- Weighted edge normal-jet scalar aggregation; analytic derivative estimate separate.
theorem jet_error (s y d e a b c r v B : R)
    (h1 : -B ≤ a ∧ a ≤ B) (h2 : -B ≤ b ∧ b ≤ B)
    (h3 : -B ≤ c ∧ c ≤ B) (h4 : -B ≤ r ∧ r ≤ B)
    (hv : 0 ≤ v ∧ v ≤ d) (h : y+e-d=s+a+b+c+r-v) :
    -(4*B+d) ≤ s-(y+e-d) ∧ s-(y+e-d) ≤ 4*B+d := by grind

theorem outside_gap (s u e d : R) (hs : 0 ≤ s) : u-e+d ≤ s-(-u+e-d) := by grind

theorem weight_convert (z : R) : z*(1-z)=z*(1-z)*(1-z)+(1-z)*z*z := by grind

#print axioms cheb_identity
#print axioms T_unit
#print axioms U_unit
#print axioms outside_positive
#print axioms outside_monotone
#print axioms U_weighted
#print axioms py_inside
#print axioms py_right
#print axioms py_near_left
#print axioms py_far_left
#print axioms px_inside
#print axioms px_right
#print axioms px_left
#print axioms x_residual_nonnegative
#print axioms product_identity
#print axioms square_remainder
#print axioms crossover_identity
#print axioms sharp_identity
#print axioms sharp_first_remainder
#print axioms sharp_second_remainder
#print axioms jet_error
#print axioms outside_gap
#print axioms weight_convert
end BHCCrossover109
