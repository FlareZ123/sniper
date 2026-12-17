import Std

/-! Independent exact algebra for monic constant-one quadratic Gamma thresholds.
The analytic digamma series, real differentiation, and asymptotic arguments are
proved in the companion manuscript, not asserted as Lean axioms. -/
namespace QuadraticGamma26

def p (s a : Rat) : Rat := s^2 + a*s + 1

def n (s a : Rat) : Rat := 2*p s a - (2*s+a)^2

theorem quadratic_pos (s a : Rat) (hs : 1 ≤ s) (ha : -2 < a) : 0 < p s a := by
  have hsq : 0 ≤ (s-1)^2 := Rat.pow_nonneg (by grind)
  have hp : 0 < (a+2)*s := Rat.mul_pos (by grind) (by grind)
  have h : p s a = (s-1)^2 + (a+2)*s := by unfold p; grind
  grind

/-- The derivative numerator scaled by s² has its maximal normalized value at s=1.
This polynomial inequality is the exact cleared-denominator version of
s² (P'/P)' ≤ -a/(a+2). -/
theorem scaled_curvature (s a : Rat) (hs : 1 ≤ s) (ha : -2 < a) :
    (a+2)*s^2*n s a ≤ -a*(p s a)^2 := by
  let x := s-1
  let b := a+2
  have hx : 0 ≤ x := by dsimp [x]; grind
  have hb : 0 < b := by dsimp [b]; grind
  have h1 : 0 ≤ (b+2)*x^4 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg hx)
  have h2 : 0 ≤ (8*b)*x^3 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg hx)
  have hb2 : 0 ≤ b^2 := Rat.pow_nonneg (Rat.le_of_lt hb)
  have h3 : 0 ≤ (2*b^2+6*b)*x^2 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg hx)
  have h4 : 0 ≤ 2*b^2*x := Rat.mul_nonneg (by grind) hx
  have h : -a*(p s a)^2 - (a+2)*s^2*n s a =
      (b+2)*x^4 + 8*b*x^3 + (2*b^2+6*b)*x^2 + 2*b^2*x := by
    dsimp [p,n,x,b]
    grind
  grind

/-- Strict comparison at every s>1 for distinct coefficients. -/
theorem coefficient_order (s a₁ a₂ : Rat) (hs : 1 < s) (ha : a₁ < a₂) :
    (2*s+a₂)*p s a₁ < (2*s+a₁)*p s a₂ := by
  have h1 : 0 < (s-1)*(s+1) := Rat.mul_pos (by grind) (by grind)
  have h2 : 0 < (a₂-a₁)*(s^2-1) := Rat.mul_pos (by grind) (by grind)
  have h : (2*s+a₁)*p s a₂ - (2*s+a₂)*p s a₁ = (a₂-a₁)*(s^2-1) := by
    unfold p
    grind
  grind

theorem endpoint_identities (a : Rat) :
    p 1 a = a+2 ∧ 2*(1:Rat)+a = a+2 ∧ n 1 a = -a*(a+2) := by
  simp only [n,p]
  constructor
  · grind
  constructor
  · grind
  · grind

/-- Clearing denominators in a summand of the scaled trigamma series. -/
theorem scaled_kernel (s c : Rat) (hs : 1 ≤ s) (hc : 0 ≤ c) :
    (s+c)^2 ≤ s^2*(1+c)^2 := by
  have h1 : 0 ≤ c*(s-1) := Rat.mul_nonneg hc (by grind)
  have h2 : 0 ≤ (s*(1+c)+(s+c))* (c*(s-1)) := Rat.mul_nonneg (by
    have h : 0 ≤ s*(1+c) := Rat.mul_nonneg (by grind) (by grind)
    grind) h1
  grind

theorem scaled_kernel_strict (s c : Rat) (hs : 1 < s) (hc : 0 < c) :
    (s+c)^2 < s^2*(1+c)^2 := by
  have h1 : 0 < c*(s-1) := Rat.mul_pos hc (by grind)
  have h2 : 0 < (s*(1+c)+(s+c))* (c*(s-1)) := Rat.mul_pos (by
    have h : 0 < s*(1+c) := Rat.mul_pos (by grind) (by grind)
    grind) h1
  grind

/-- q ≤ 1/b for the quadratic log derivative after completing the square. -/
theorem lorentzian_peak (u b : Rat) : 2*u*b ≤ u^2+b^2 := by
  have h : 0 ≤ (u-b)*(u-b) := by
    by_cases h : 0 ≤ u-b
    · exact Rat.mul_nonneg h h
    · have hp : 0 ≤ (b-u)*(b-u) := Rat.mul_nonneg (by grind) (by grind)
      grind
  grind

/-- Higher-degree obstruction even with integer coefficients (K an integer in the application). -/
def pk (s K : Rat) (m : Nat) : Rat := s^m + 1 + K*s*(s-1)
def dpk (s K : Rat) (m : Nat) : Rat := (m:Rat)*s^(m-1)+K*(2*s-1)

theorem pk_pos (s K : Rat) (m : Nat) (hs : 1 ≤ s) (hK : 0 ≤ K) : 0 < pk s K m := by
  have h0 : 0 ≤ s^m := Rat.pow_nonneg (by grind)
  have h1 : 0 ≤ K*s*(s-1) := Rat.mul_nonneg (Rat.mul_nonneg hK (by grind)) (by grind)
  unfold pk
  grind

theorem pk_endpoint (K : Rat) (m : Nat) : pk 1 K m = 2 ∧ dpk 1 K m = (m:Rat)+K := by
  have h (k : Nat) : (1:Rat)^k = 1 := by
    induction k with
    | zero => rfl
    | succ k ih => rw [Rat.pow_succ, ih]; grind
  simp only [pk,dpk,h]
  grind

#print axioms quadratic_pos
#print axioms scaled_curvature
#print axioms coefficient_order
#print axioms endpoint_identities
#print axioms scaled_kernel
#print axioms scaled_kernel_strict
#print axioms lorentzian_peak
#print axioms pk_pos
#print axioms pk_endpoint
end QuadraticGamma26
