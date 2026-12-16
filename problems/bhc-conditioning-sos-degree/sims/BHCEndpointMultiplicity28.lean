import Std

/-! Algebraic kernel of the endpoint multiplicity classification.
The Chebyshev and normal-jet analytic bridges, and the conversion from scalar
identities to the polynomial quadratic module, are in the accompanying proof.
No Real or polynomial library is used here. -/
namespace BHCEndpointMultiplicity28
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- For g = P + y V, complete the square with the existing x^2*y term.
theorem jet_square (x y d P V : R) :
    x*(1-x)*(P+y*V)+x*x*y+d*(1-x) =
      x*(1-x)*P + y*(x+(1-x)*V/2)*(x+(1-x)*V/2)
      +(1-x)*(1-x)*(d-y*V*V/4) + d*x*(1-x) := by
  grind

-- A second completion uses half of the original x^2*y term.
theorem half_jet_square (x y d V : R) :
    x*(1-x)*y*V+x*x*y/2+d*(1-x) =
      y/2*(x+(1-x)*V)*(x+(1-x)*V)
      +(1-x)*(1-x)*(d-y*V*V/2) + d*x*(1-x) := by
  grind

-- The left simple root uses two filters, with part of x^2*y providing
-- positive slack at x=1; the right root uses the half-jet square.
theorem two_filter_decomp (x y P bL bR lam dL dR : R) :
    x*(1-x)*(P+bL+bR)+x*x*y+(dL+dR)*(1-x) =
      x*(1-x)*P + ((x*(1-x)+lam*x*x)*bL+dL*(1-x))
      +(x*(1-x)*bR+x*x*y/2+dR*(1-x))
      +x*x*(y/2-lam*bL) := by
  grind

theorem left_square_factor (x lam b d a P : R)
    (hP : x*(1-x)+lam*x*x=P+(1-x)*(1-x)*a) :
    (x*(1-x)+lam*x*x)*b+d*(1-x) =
      P*b+(1-x)*(1-x)*(a*b+d)+d*x*(1-x) := by
  have h := congrArg (fun z : R => z*b) hP
  grind

-- Product certificate for 0 <= a <= A, 0 <= b <= B, d >= A*B.
-- The exact normalisation is r*s=1 and
-- r^2*A^2+s^2*B^2=2*A*B (e.g. r^2=B/A, s^2=A/B).
theorem product_square (a b A B d r s : R)
    (hrs : r*s=1) (hbal : r*r*A*A+s*s*B*B=2*A*B) :
    a*b+d = (r*a+s*b)*(r*a+s*b)/2
      +r*r*(A*A-a*a)/2+s*s*(B*B-b*b)/2+d-A*B := by
  grind

theorem square_remainder (a A : R) (ha : 0 ≤ a) (h : a ≤ A) :
    0 ≤ A*A-a*a := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ A-a) (by grind : 0 ≤ A+a)
  grind

theorem sum_square_bound (a b : R) : (a+b)*(a+b) ≤ 2*(a*a+b*b) := by
  have h := OrderedRing.sq_nonneg (a := a-b)
  grind

-- Positivity of P_lambda=x(1-x)+lambda*x^2 - x(1-x)^3 q^2.
theorem left_x_inside (x lam q : R) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (hlam : 0 ≤ lam) (hq : q*q ≤ 1) :
    0 ≤ x*(1-x)+lam*x*x-x*(1-x)*(1-x)*(1-x)*q*q := by
  have h1 := OrderedRing.mul_nonneg hx (by grind : 0 ≤ 2-x)
  have h2 := OrderedRing.sq_nonneg (a := 1-x)
  have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-(1-x)*(1-x)) (OrderedRing.sq_nonneg (a := q))
  have h4 := OrderedRing.mul_nonneg hx (by grind : 0 ≤ 1-x)
  have h5 := OrderedRing.mul_nonneg h4 (by grind : 0 ≤ 1-(1-x)*(1-x)*q*q)
  have h6 := OrderedRing.mul_nonneg hlam (OrderedRing.sq_nonneg (a := x))
  grind

theorem left_x_negative (t lam q : R) (ht : 0 ≤ t) (hlam : 0 ≤ lam)
    (hq : 1 ≤ q*q) :
    0 ≤ (-t)*(1+t)+lam*t*t+t*(1+t)*(1+t)*(1+t)*q*q := by
  have h00 := OrderedRing.mul_nonneg ht (by grind : 0 ≤ 2+t)
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+t) (by grind : 0 ≤ (1+t)*(1+t)-1)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ (1+t)*(1+t)*(1+t)) (by grind : 0 ≤ q*q-1)
  have h3 := OrderedRing.mul_nonneg ht (by grind : 0 ≤ (1+t)*(1+t)*(1+t)*q*q-(1+t))
  have h4 := OrderedRing.mul_nonneg hlam (OrderedRing.sq_nonneg (a := t))
  grind

theorem left_x_above_one (t lam q : R) (ht : 0 ≤ t)
    (h : 0 ≤ lam-(1-lam)*t+t*t*t*q*q) :
    0 ≤ (1+t)*(-t)+lam*(1+t)*(1+t)+(1+t)*t*t*t*q*q := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+t) h
  grind

-- In the interior, y(1-y)q is dominated by g after interval roots
-- have been factored out; epsilon,eta in {0,1} are four scalar cases.
theorem correction_inside (y h q f : R) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hq : 0 ≤ q) (hqh : q ≤ h) (hf : y*(1-y) ≤ f) :
    0 ≤ f*h-y*(1-y)*q := by
  have h1 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ 1-y)
  have h2 := OrderedRing.mul_nonneg h1 (by grind : 0 ≤ h-q)
  have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ f-y*(1-y)) (by grind : 0 ≤ h)
  grind

theorem left_odd_outside (t h q f : R) (ht : 0 ≤ t)
    (hq : 0 ≤ q) (hqh : h ≤ q) (hf0 : 0 ≤ f) (hf1 : f ≤ 1+t) :
    0 ≤ t*((1+t)*q-f*h) := by
  have h1 := OrderedRing.mul_nonneg hf0 (by grind : 0 ≤ q-h)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+t-f) hq
  exact OrderedRing.mul_nonneg ht (by grind : 0 ≤ (1+t)*q-f*h)

theorem left_even_outside (t h q f : R) (ht : 0 ≤ t)
    (hf : 0 ≤ f) (hh : 0 ≤ h+t*q) :
    0 ≤ f*h+f*t*q := by
  have h1 := OrderedRing.mul_nonneg hf hh
  grind

-- Upper-endpoint weighting in the extrapolation proof: S can be
-- multiplied by a fixed power of the squared Chebyshev filter.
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

theorem npow_add (x : R) (m n : Nat) : npow x (m+n)=npow x m*npow x n := by
  induction n with
  | zero => simp [npow]; grind
  | succ n ih =>
    change npow x (m+n)*x=npow x m*(npow x n*x)
    rw [ih]
    grind

theorem npow_mul (x y : R) (n : Nat) : npow (x*y) n=npow x n*npow y n := by
  induction n with
  | zero => simp [npow]; grind
  | succ n ih => simp only [npow]; rw [ih]; grind

theorem npow_one (n : Nat) : npow (1:R) n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [npow, ih]; grind

theorem weighted_filter_bound (u v q M : R) (k l m : Nat)
    (hu : 0 ≤ u) (hu1 : u ≤ 1) (hv : 0 ≤ v) (hv1 : v ≤ 1)
    (hq : 0 ≤ q) (hq1 : q ≤ 1) (hM : u*v*q ≤ M) :
    npow u (k+l)*npow v (k+m)*npow q k ≤ npow M k := by
  have hqv := OrderedRing.mul_nonneg hv hq
  have huqv := OrderedRing.mul_nonneg hu hqv
  have h0 := npow_le (u*v*q) M k (by grind) hM
  have hl := npow_le u (1:R) l hu hu1
  have hm := npow_le v (1:R) m hv hv1
  have h1 := npow_one (R:=R) l
  have h2 := npow_one (R:=R) m
  rw [h1] at hl
  rw [h2] at hm
  have hbase := npow_nonneg (u*v*q) k (by grind)
  have hmul := OrderedRing.mul_nonneg (npow_nonneg u l hu) (npow_nonneg v m hv)
  have h3 := OrderedRing.mul_nonneg (npow_nonneg u l hu) (by grind : 0 ≤ 1-npow v m)
  have h4 := OrderedRing.mul_nonneg hbase (by grind : 0 ≤ 1-npow u l*npow v m)
  rw [npow_add u k l, npow_add v k m]
  rw [npow_mul (u*v) q k, npow_mul u v k] at h4 h0
  grind

#print axioms jet_square
#print axioms half_jet_square
#print axioms two_filter_decomp
#print axioms left_square_factor
#print axioms product_square
#print axioms square_remainder
#print axioms sum_square_bound
#print axioms left_x_inside
#print axioms left_x_negative
#print axioms left_x_above_one
#print axioms correction_inside
#print axioms left_odd_outside
#print axioms left_even_outside
#print axioms npow_nonneg
#print axioms npow_le
#print axioms npow_add
#print axioms npow_mul
#print axioms npow_one
#print axioms weighted_filter_bound
end BHCEndpointMultiplicity28
