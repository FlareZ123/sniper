import Std

namespace JacobiChebyshev120

/-- Rational factorial and rising factorial, used to state denominator-free
    identities at every degree. -/
def fac : Nat → Rat
  | 0 => 1
  | n+1 => fac n * (n+1 : Nat)

def rising (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising x n * (x + (n : Rat))

/-- Exact normalization of the coefficient of I_0(sqrt z)^2+I_1(sqrt z)^2.
    Equivalent to binom(2n+1,n)/4^n = (3/2)_n/(2)_n. -/
theorem chebyshev_bessel_factorial (n : Nat) :
    fac (2*n+1)*rising 2 n = fac n*fac (n+1)*(4 : Rat)^n*rising (3/2) n := by
  induction n with
  | zero => simp [fac, rising] <;> decide
  | succ n ih =>
    have he : 2*(n+1)+1 = (2*n+1)+2 := by omega
    change fac (2*(n+1)+1)*rising 2 (n+1) =
      fac (n+1)*fac ((n+1)+1)*(4 : Rat)^(n+1)*rising (3/2) (n+1)
    rw [he]
    calc
      _ = (fac (2*n+1)*rising 2 n) * (((2*n+2 : Nat) : Rat)*((2*n+3 : Nat) : Rat)*(2+(n : Rat))) := by
        simp only [show (2*n+1)+2 = ((2*n+1)+1)+1 by omega, fac, rising]
        push_cast
        grind
      _ = _ := by
        rw [ih]
        simp only [fac, rising, Rat.pow_succ]
        push_cast
        grind

/-- Differentiate E=t^2(J0^2+J1^2) using t J0'=-t J1,
    t J1'=t J0-J1. The derivative simplifies to 2t J0^2. -/
theorem bessel_amplitude_derivative (t p q tp tq : Rat)
    (hp : tp = -t*q) (hq : tq = t*p-q) :
    2*t*(p*p+q*q)+2*t*(p*tp+q*tq)=2*t*p*p := by
  rw [hp,hq]
  grind

/-- Absolute-value-free version of the amplitude bound for J0^2-J1^2. -/
theorem bessel_difference_bounds (p q : Rat) :
    -(p*p+q*q) ≤ p*p-q*q ∧ p*p-q*q ≤ p*p+q*q := by
  have square_nonneg (x : Rat) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -x := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  have hp := square_nonneg p
  have hq := square_nonneg q
  grind

/-- At each zero of one fast Bessel factor, strict amplitude dominance
    forces the desired alternating sign regardless of the slower phase. -/
theorem alternating_sample (A B p q u v : Rat)
    (_hA : 0 < A) (hB : 0 < B)
    (h : B*(u*u+v*v) < A*(p*p+q*q)) :
    (q=0 → 0 < A*(p*p-q*q)-B*(u*u-v*v)) ∧
    (p=0 → A*(p*p-q*q)-B*(u*u-v*v) < 0) := by
  have hb := bessel_difference_bounds u v
  have h1 := Rat.mul_le_mul_of_nonneg_left hb.1 (Rat.le_of_lt hB)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb.2 (Rat.le_of_lt hB)
  constructor
  · intro h0
    subst q
    have hh : B*(u*u+v*v) < A*(p*p) := by grind
    have hh2 : B*(u*u-v*v) < A*(p*p) := by grind
    grind
  · intro h0
    subst p
    have hh : B*(u*u+v*v) < A*(q*q) := by grind
    have hn : -A*(q*q) < B * -(u*u+v*v) := by grind
    have hh2 : -A*(q*q) < B*(u*u-v*v) := by grind
    grind

/-- Squared moduli comparison for the factors of a genus-zero product.
    z=r+is, w=c+id, with lambda^{-1}=h>0.  No unit-circle condition
    is necessary for the comparison, only conjugate w. -/
theorem conjugate_factor_difference (r s c d h : Rat) :
    (1+h*(c*r-d*s))^2+(h*(c*s+d*r))^2
    -((1+h*(c*r+d*s))^2+(h*(c*s-d*r))^2) = -4*h*d*s := by grind

/-- The factor difference is strictly negative when z and w lie in the
    upper half-plane and the reciprocal zero parameter is positive. -/
theorem conjugate_factor_strict (r s c d h : Rat)
    (hs : 0 < s) (hd : 0 < d) (hh : 0 < h) :
    (1+h*(c*r-d*s))^2+(h*(c*s+d*r))^2 <
      (1+h*(c*r+d*s))^2+(h*(c*s-d*r))^2 := by
  have he := conjugate_factor_difference r s c d h
  have hp := Rat.mul_pos (Rat.mul_pos hh hd) hs
  have hp' : 0 < h*d*s := hp
  grind

/-- For positive c,d with c>d, dominance of t^2 amplitudes compares the
    rescaled coefficients c^2 and d^2 at the same t>0. -/
theorem scaled_amplitude (c d t p q : Rat) (ht : 0 < t)
    (h : (d*t)^2*q < (c*t)^2*p) : d^2*q < c^2*p := by
  have hp : 0 < t*t := Rat.mul_pos ht ht
  have he : (d*t)^2*q = (d^2*q)*(t*t) := by grind
  have he' : (c*t)^2*p = (c^2*p)*(t*t) := by grind
  rw [he,he'] at h
  exact Rat.lt_of_mul_lt_mul_right h (Rat.le_of_lt hp)

#print axioms chebyshev_bessel_factorial
#print axioms bessel_amplitude_derivative
#print axioms bessel_difference_bounds
#print axioms alternating_sample
#print axioms conjugate_factor_difference
#print axioms conjugate_factor_strict
#print axioms scaled_amplitude
end JacobiChebyshev120
