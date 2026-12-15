import Std

/-! Scoped arithmetic certificates for the exact degree-spread and sharp
alphabet-budget thresholds.  The common sign-mesh and the real-rootedness
criterion are proved in the accompanying manuscript, not asserted here. -/
namespace MixtureBudget85
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The degree of the mixture with positive weight at the least q_*.
-- The shared mesh for q_* = q+1 contributes all but one gap, and the
-- negative-infinity end contributes the missing gap.
theorem adjacentMeshCount (n q : Nat) (hq : q+2 <= n) :
    n-(q+1)-1+1 = n-q-1 := by omega

theorem adjacentEndParity (n q : Nat) (hq : q+2 <= n) :
    (n-q-1)%2 ≠ (n-(q+1)-1)%2 := by
  have he : n-q-1 = (n-(q+1)-1)+1 := by omega
  rw [he]
  omega

-- Integer-weight explicit log-concavity violation at the degree boundary.
theorem integerMixtureViolation (p0 p1 p2 q0 : Nat)
    (hp2 : 0 < p2) (hq0 : 0 < q0) :
    p1*p1 < (p0+(p1*p1+1)*q0)*p2 := by
  have ha : p1*p1+1 <= (p1*p1+1)*q0 := by
    have := Nat.mul_le_mul_left (p1*p1+1) (show 1 <= q0 by omega)
    simpa using this
  have hb : p0+(p1*p1+1)*q0 <= (p0+(p1*p1+1)*q0)*p2 := by
    have := Nat.mul_le_mul_left (p0+(p1*p1+1)*q0) (show 1 <= p2 by omega)
    simpa using this
  omega

-- A proper divisor of an odd length j>=3 is at most j/3.
theorem oddProperDivisorBound (j d k : Nat) (hj : j%2=1)
    (hk : 1 < k) (h : j=d*k) : 3*d <= j := by
  have hk3 : 3 <= k := by
    by_cases he : k=2
    · rw [he] at h
      omega
    · omega
  rw [h, Nat.mul_comm 3 d]
  exact Nat.mul_le_mul_left d hk3

-- Exponential inequality: for q>=3, j>=3 the lower bound on the repeat
-- budget of an odd-length obstruction alone strictly exceeds q(q+1)/4.
theorem largeAlphabetBudget (q j : Nat) (hq : 3 <= q) (hj : 3 <= j) :
    j*2^(j+1)*q*(q+1) < q^(2*j) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h3 : j=2
    · subst j
      have hq4 : 81 <= q^4 := by
        simpa using (Nat.pow_le_pow_left hq 4)
      have h1 : 48*(q+1) < 81*q := by omega
      have h2 := Nat.mul_lt_mul_of_pos_right h1 (show 0<q by omega)
      have h4 := Nat.mul_le_mul_right (q*q) hq4
      calc
        (2+1)*2^(2+1+1)*q*(q+1) = (48*(q+1))*q := by
          change 48*q*(q+1) = 48*(q+1)*q
          ac_rfl
        _ < (81*q)*q := h2
        _ = 81*(q*q) := by ac_rfl
        _ <= q^4*(q*q) := h4
        _ = q^(2*(2+1)) := by simp [Nat.pow_succ, Nat.mul_assoc]
    · have hj3 : 3 <= j := by omega
      have hp := ih hj3
      have hq2 : 9 <= q*q := by
        simpa [Nat.pow_succ] using (Nat.pow_le_pow_left hq 2)
      have hm : (j+1)*2 <= j*(q*q) := by
        have := Nat.mul_le_mul_left j hq2
        omega
      have hpos : 0 < q*q := Nat.mul_pos (by omega) (by omega)
      calc
        (j+1)*2^(j+1+1)*q*(q+1) = ((j+1)*2)*(2^(j+1)*q*(q+1)) := by
          rw [Nat.pow_succ 2 (j+1)]
          ac_rfl
        _ <= (j*(q*q))*(2^(j+1)*q*(q+1)) := Nat.mul_le_mul_right _ hm
        _ = (j*2^(j+1)*q*(q+1))*(q*q) := by ac_rfl
        _ < q^(2*j)*(q*q) := Nat.mul_lt_mul_of_pos_right hp hpos
        _ = q^(2*(j+1)) := by
          rw [show 2*(j+1)=2*j+2 by omega, Nat.pow_add]
          simp [Nat.pow_succ]

-- Binary alphabet: the crude primitive lower bound suffices at j>=7.
theorem binaryLargeLength (j : Nat) (hj : 7 <= j) :
    12*j < 2^j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h6 : j=6
    · subst j
      decide
    · have hj7 : 7 <= j := by omega
      have hp := ih hj7
      rw [Nat.pow_succ]
      omega

-- Exact small odd length budgets, including the primitive term for j=3.
theorem binarySmallLengths :
    (3:Rat)*(1/4) + 3*3/8 > 3/2 ∧
    (5:Rat)*21/32 > 3/2 := by decide +kernel

-- Monotonicity envelope for the odd-length budget comparison.
theorem largeLengthEnvelope (j : Nat) (hj : 7 <= j) :
    128*j <= 7*2^j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h6 : j=6
    · subst j
      decide
    · have hp := ih (by omega : 7 <= j)
      rw [Nat.pow_succ]
      omega

theorem halfLengthEnvelope (k : Nat) (hk : 3 <= k) :
    16*(2*k+1) <= 7*2^(k+1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h2 : k=2
    · subst k
      decide
    · have hp := ih (by omega : 3 <= k)
      rw [Nat.pow_succ 2 (k+1)]
      omega

theorem exponentComparison (j : Nat) (hj : 7 <= j) :
    j/3 <= (j-3)/2 := by omega

theorem primitiveUnionExponent (j : Nat) (hj : 5 <= j) :
    j/3+1 <= j-2 := by omega

theorem monotoneBudgetMargins :
    (1+7/128:Rat)*(1+7/16) < 7/4 ∧
    (1+5/32:Rat)*(1+1/8) < 45/28 ∧
    (1+3/27:Rat)*(1+4/27) < 48/5 ∧
    (15/8:Rat) < 119/32 := by decide +kernel

-- Exact thresholds beta_1(3), beta_3(3), beta_5(3).
def beta1 (q : Rat) : Rat := q*(q+1)/4
def beta3 (q : Rat) : Rat :=
  let M := (q^3-q)/3
  (M+1)*(3*M+4)/16
def beta5 (q : Rat) : Rat :=
  let M := (q^5-q)/5
  (M+1)*(5*M+4)/64

theorem exactThresholds : beta1 3=3 ∧ beta3 3=63/4 ∧ beta5 3=2989/16 ∧
    beta3 2=15/8 ∧ beta5 2=119/32 := by decide +kernel

-- Four adjacent coefficients of a positive log-concave sequence obey the
-- required cross inequality.  This is the interior case; at the endpoints
-- the missing coefficients are zero and the cross inequality is immediate.
theorem crossLogConcavity (p q r s : Nat)
    (hq : 0 < q) (hr : 0 < r) (h1 : p*r <= q*q) (h2 : q*s <= r*r) :
    p*s <= q*r := by
  have h := Nat.mul_le_mul h1 h2
  have hc : (p*s)*(q*r) <= (q*r)*(q*r) := by
    calc
      (p*s)*(q*r) = (p*r)*(q*s) := by ac_rfl
      _ <= (q*q)*(r*r) := h
      _ = (q*r)*(q*r) := by ac_rfl
  exact Nat.le_of_not_gt (fun hbad =>
    Nat.not_lt_of_ge hc (Nat.mul_lt_mul_of_pos_right hbad (Nat.mul_pos hq hr)))

-- Local algebra underlying preservation of log-concavity by multiplication
-- by a polynomial with two positive coefficients.
theorem linearFactorLogConcavity (p q r s c : Nat)
    (h1 : p*r <= q*q) (h2 : q*s <= r*r) (h3 : p*s <= q*r) :
    (q+c*p)*(s+c*r) <= (r+c*q)*(r+c*q) := by
  have h4 := Nat.mul_le_mul_left (c*c) h1
  have h5 := Nat.mul_le_mul_left c h3
  have h6 : c*(q*r) = r*(c*q) := by ac_rfl
  calc
    (q+c*p)*(s+c*r) = q*s + c*(q*r) + c*(p*s) + (c*c)*(p*r) := by
      simp [Nat.add_mul, Nat.mul_add]
      ac_rfl
    _ <= r*r + c*(q*r) + c*(q*r) + (c*c)*(q*q) := by omega
    _ = (r+c*q)*(r+c*q) := by
      simp [Nat.add_mul, Nat.mul_add]
      ac_rfl

#print axioms adjacentMeshCount
#print axioms adjacentEndParity
#print axioms integerMixtureViolation
#print axioms oddProperDivisorBound
#print axioms largeAlphabetBudget
#print axioms binaryLargeLength
#print axioms binarySmallLengths
#print axioms largeLengthEnvelope
#print axioms halfLengthEnvelope
#print axioms exponentComparison
#print axioms primitiveUnionExponent
#print axioms monotoneBudgetMargins
#print axioms exactThresholds
#print axioms crossLogConcavity
#print axioms linearFactorLogConcavity
end MixtureBudget85
