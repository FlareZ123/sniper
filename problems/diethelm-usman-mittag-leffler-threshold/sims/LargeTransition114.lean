import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace Agent114LargeTransition
variable {K : Type} [Field K]

-- If x=1/p, the first four raw Gamma(p+1,rate p) moments.
def raw (x : K) : Nat → K
  | 0 => 1
  | 1 => 1+x
  | 2 => (1+x)*(1+2*x)
  | 3 => (1+x)*(1+2*x)*(1+3*x)
  | _ => (1+x)*(1+2*x)*(1+3*x)*(1+4*x)

theorem gamma_centered_one (x : K) : raw x 1-raw x 0 = x := by
  simp only [raw]; grind

theorem gamma_centered_two (x : K) :
    raw x 2-2*raw x 1+raw x 0=x+2*x^2 := by
  simp only [raw]; grind

theorem gamma_centered_three (x : K) :
    raw x 3-3*raw x 2+3*raw x 1-raw x 0=5*x^2+6*x^3 := by
  simp only [raw]; grind

theorem gamma_centered_four (x : K) :
    raw x 4-4*raw x 3+6*raw x 2-4*raw x 1+raw x 0=
      3*x^2+26*x^3+24*x^4 := by
  simp only [raw]; grind

-- Scalar integrals I = integral W(r-u^alpha), J = integral u W(...).
-- The stationary condition I+J=0 yields a positive cancellation formula.
theorem stationary_cancellation (u0 I J : K) (h : I+J=0) :
    (u0+1)*I=u0*I-J := by grind

-- At each u, the positive stationary density factor is the product
-- of two factors changing sign at the same u0.
section Ordered
variable [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

theorem matching_sign_product (r f u0 u : K)
    (hlo : u ≤ u0 → f ≤ r) (hhi : u0 ≤ u → r ≤ f) :
    0 ≤ (r-f)*(u0-u) := by
  by_cases hu : u ≤ u0
  · have hf := hlo hu
    exact OrderedRing.mul_nonneg (by grind) (by grind)
  · have hu' : u0 ≤ u := by grind
    have hf := hhi hu'
    have h : 0 ≤ (f-r)*(u-u0) :=
      OrderedRing.mul_nonneg (by grind) (by grind)
    have e : (f-r)*(u-u0)=(r-f)*(u0-u) := by grind
    rw [e] at h
    exact h

theorem stationary_moment_lower (t mean u0 p C : K)
    (ht : 0 ≤ t) (hm : mean ≤ u0) (h : p-C ≤ t*mean) :
    p-C ≤ t*u0 := by
  have hh : 0 ≤ t*(u0-mean) := OrderedRing.mul_nonneg ht (by grind)
  have he : t*(u0-mean)=t*u0-t*mean := by grind
  rw [he] at hh
  grind

theorem stationary_moment_upper (t r moment p C : K)
    (hp : 0 ≤ p+C) (hm : moment ≤ r) (h : t ≤ (p+C)*moment) :
    t ≤ (p+C)*r := by
  have hh : 0 ≤ (p+C)*(r-moment) := OrderedRing.mul_nonneg hp (by grind)
  have he : (p+C)*(r-moment)=(p+C)*r-(p+C)*moment := by grind
  rw [he] at hh
  grind
end Ordered

-- Exact derivatives after the envelope theorem: if beta=s-p,
-- changing s in u^(p+alpha-s) gives minus the p derivative.
theorem envelope_identity (M Mp Ms A Apr rprime Z C : K)
    (hA : A ≠ 0)
    (h : A*Ms = Apr*M + A*rprime*C*Z - A*Mp) :
    A*(Ms+Mp)=Apr*M+A*rprime*C*Z := by grind

-- Critical exponent derivative, cleared denominator:
-- Phi'(u)=(u+1)/u^2; r=u^alpha, u'=r'/(alpha*u^(alpha-1)).
theorem phase_slope_numerator (u rp alpha r Lambda : K)
    (h : alpha*r*u*Lambda = -rp*(u+1)) :
    alpha*r*u*Lambda+rp*(u+1)=0 := by grind

#print axioms gamma_centered_one
#print axioms gamma_centered_two
#print axioms gamma_centered_three
#print axioms gamma_centered_four
#print axioms stationary_cancellation
#print axioms matching_sign_product
#print axioms stationary_moment_lower
#print axioms stationary_moment_upper
#print axioms envelope_identity
#print axioms phase_slope_numerator
end Agent114LargeTransition
