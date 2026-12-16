import Std
namespace MinPlusWindow29

-- The exact nonlinear gap used in the defective stationary-law estimate.
theorem pow_le_first (x : Rat) (hx : 0 ≤ x) (h1 : x ≤ 1) (n : Nat) :
    x ^ (n + 1) ≤ x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih hx
    have h' := Rat.mul_le_mul_of_nonneg_left h1 hx
    grind

theorem quadraticGap (u : Rat) (h0 : 0 ≤ u) (h1 : u ≤ 1) (n : Nat) :
    (n : Rat) * u * u ≤ ((n + 1 : Nat) : Rat) * u - (1 - (1-u)^(n+1)) := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    have hx : 0 ≤ 1-u := by grind
    have hy : 1-u ≤ 1 := by grind
    have hp := pow_le_first (1-u) hx hy n
    have hprod := Rat.mul_le_mul_of_nonneg_left hp h0
    rw [Rat.pow_succ]
    simp only [Rat.natCast_add, Rat.natCast_ofNat] at *
    grind

-- A rearrangement with no division by the tail or Laplace mass.
theorem youngAbsorb (u v delta c : Rat) (hc : 0 < c)
    (h : c*u*u ≤ v+delta*u) : c*c*u*u ≤ 2*c*v+delta*delta := by
  have hc' : 0 ≤ c := Rat.le_of_lt hc
  have hm := Rat.mul_le_mul_of_nonneg_left h hc'
  have hs : 0 ≤ (c*u-delta)*(c*u-delta) := by
    rcases (Rat.le_total (a := 0) (b := c*u-delta)) with hs | hs
    · exact Rat.mul_nonneg hs hs
    · have hneg : 0 ≤ -(c*u-delta) := by grind
      have hsq := Rat.mul_nonneg hneg hneg
      grind
  grind

-- Scalar Euler error propagation. The proof does not claim analytic limits.
def errorSum (r : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => errorSum r n + r n

theorem errorSum_nonneg (r : Nat → Rat) (hr : ∀ i, 0 ≤ r i) (n : Nat) :
    0 ≤ errorSum r n := by
  induction n with
  | zero => simp [errorSum]
  | succ n ih =>
    have h := hr n
    simp only [errorSum]
    grind

theorem pow_ge_one (a : Rat) (ha : 1 ≤ a) (n : Nat) : 1 ≤ a^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    have ha0 : 0 ≤ a := by grind
    have h := Rat.mul_le_mul_of_nonneg_right ih ha0
    grind

theorem eulerError (a : Rat) (ha : 1 ≤ a) (e r : Nat → Rat)
    (hr : ∀ i, 0 ≤ r i) (he : ∀ i, e (i+1) ≤ a*e i+r i) (n : Nat) :
    e n ≤ a^n * (e 0 + errorSum r n) := by
  induction n with
  | zero => simp [errorSum] <;> grind
  | succ n ih =>
    have ha0 : 0 ≤ a := by grind
    have h := Rat.mul_le_mul_of_nonneg_left ih ha0
    have hp := pow_ge_one a ha (n+1)
    have hpr := Rat.mul_le_mul_of_nonneg_right hp (hr n)
    have hstep := he n
    rw [Rat.pow_succ] at hp hpr ⊢
    simp only [errorSum]
    grind

-- Factorization of the signed Riccati nonlinearities and the two-sided
-- local Lipschitz estimate; used in the stopped Euler comparison.
theorem riccatiDifference (theta b x y c : Rat) :
    (theta*x+b*x*x+c)-(theta*y+b*y*y+c) = (x-y)*(theta+b*(x+y)) := by
  grind

theorem riccatiLipschitz (theta b x y c K T : Rat)
    (hb : 0 ≤ b) (hx0 : 0 ≤ x) (hy0 : 0 ≤ y)
    (hx : x ≤ K) (_hy : y ≤ K) (hxy : y ≤ x)
    (hT0 : -T ≤ theta) (hT1 : theta ≤ T) :
    -(x-y)*(T+2*b*K) ≤ (theta*x+b*x*x+c)-(theta*y+b*y*y+c) ∧
    (theta*x+b*x*x+c)-(theta*y+b*y*y+c) ≤ (x-y)*(T+2*b*K) := by
  rw [riccatiDifference]
  have hsum : 0 ≤ x+y := by grind
  have hsum2 : x+y ≤ 2*K := by grind
  have hb0 := Rat.mul_nonneg hb hsum
  have hb2 := Rat.mul_le_mul_of_nonneg_left hsum2 hb
  have hK0 : 0 ≤ K := by grind
  have hK := Rat.mul_nonneg hb hK0
  have hlo : -(T+2*b*K) ≤ theta+b*(x+y) := by grind
  have hhi : theta+b*(x+y) ≤ T+2*b*K := by grind
  have hxy0 : 0 ≤ x-y := by grind
  have hl := Rat.mul_le_mul_of_nonneg_left hlo hxy0
  have hh := Rat.mul_le_mul_of_nonneg_left hhi hxy0
  constructor <;> grind

-- Exact scalar balances behind the first two critical moment constants.
theorem criticalMean (d mu a b : Rat) (_hd : d > 0)
    (ha : d*a=d-1) (hb : 2*b=d-1) : d*a*mu=2*b*mu := by grind

theorem criticalSecond (a b mu c1 c2 : Rat)
    (h1 : c1=a*mu) (h2 : 3*c2=2*b*c1*c1) :
    3*c2=2*b*a*a*mu*mu := by grind

#print axioms pow_le_first
#print axioms quadraticGap
#print axioms youngAbsorb
#print axioms errorSum_nonneg
#print axioms pow_ge_one
#print axioms eulerError
#print axioms riccatiDifference
#print axioms riccatiLipschitz
#print axioms criticalMean
#print axioms criticalSecond
end MinPlusWindow29
