import Std

/-
The central monomial test in the relaxed, unrestricted collision kernel.
The analytic argument forces the base-period symmetric kernel to be all
k-periodic symmetric profiles. For odd k the central coordinate is a
single monomial. After polynomial cancellation, its collision identity is
F = S_k * sum_j F_(jk+t) z^(jk), with t=(k-1)/2.
The following coefficient identity checks that the right side is exactly
blockwise constant, using a literal finite convolution sum.
-/
namespace OddPrimePowerRigidity

/-- Coefficient i of the geometric expansion S_k * sum_{j<p} f(j*k+t) z^(j*k). -/
def geometricExpansion (p k t : Nat) (f : Nat → Rat) (i : Nat) : Rat :=
  ((List.range p).map (fun j =>
    if k*j ≤ i ∧ i < k*j+k then f (k*j+t) else 0)).sum

private theorem single_range_sum (p b : Nat) (v : Nat → Rat) (hb : b < p) :
    ((List.range p).map (fun j => if j = b then v j else 0)).sum = v b := by
  have hzero (l : Nat) (hl : l ≤ b) :
      ((List.range l).map (fun j => if j = b then v j else 0)).sum = 0 := by
    induction l with
    | zero => rfl
    | succ l ih =>
      rw [List.range_succ, List.map_append, List.sum_append, ih (by omega)]
      simp [show l ≠ b by omega, Rat.zero_add]
  induction p with
  | zero => omega
  | succ p ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    by_cases h : p = b
    · subst p
      rw [hzero b (Nat.le_refl b)]
      simp [Rat.zero_add, Rat.add_zero]
    · rw [ih (by omega)]
      simp [h, Rat.add_zero]

private theorem interval_iff_div (k i j : Nat) (hk : 0 < k) :
    (k*j ≤ i ∧ i < k*j+k) ↔ j = i/k := by
  constructor
  · intro h
    have h1 : j ≤ i/k := (Nat.le_div_iff_mul_le hk).2 (by simpa [Nat.mul_comm] using h.1)
    have h2 : i/k < j+1 := (Nat.div_lt_iff_lt_mul hk).2 (by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm j k]
      exact h.2)
    omega
  · intro h
    subst j
    have h1 := Nat.div_add_mod i k
    have h2 := Nat.mod_lt i hk
    omega

/-- The actual geometric convolution has one and only one term at any in-range coefficient. -/
theorem geometricExpansion_eq (p k t : Nat) (f : Nat → Rat) (i : Nat)
    (hk : 0 < k) (hi : i < p*k) :
    geometricExpansion p k t f i = f (k*(i/k)+t) := by
  unfold geometricExpansion
  simp only [interval_iff_div k i _ hk]
  exact single_range_sum p (i/k) (fun j => f (k*j+t))
    ((Nat.div_lt_iff_lt_mul hk).2 hi)

/-- A single central periodic monomial test forces every length-k block to be constant. -/
theorem central_test_forces_aligned (p k t : Nat) (f : Nat → Rat)
    (hk : 0 < k) (_ht : t < k)
    (hidentity : ∀ i, i < p*k → f i = geometricExpansion p k t f i) :
    ∀ j r, j < p → r < k → f (k*j+r) = f (k*j+t) := by
  intro j r hj hr
  have hi : k*j+r < p*k := by
    have h := Nat.mul_le_mul_left k (show j+1 ≤ p by omega)
    rw [Nat.mul_add, Nat.mul_one] at h
    rw [Nat.mul_comm p k]
    omega
  rw [hidentity (k*j+r) hi, geometricExpansion_eq p k t f (k*j+r) hk hi,
    Nat.mul_add_div hk, Nat.div_eq_of_lt hr, Nat.add_zero]

/-- In a sequence of reciprocal-pair filtration dimensions, saturation of the final
    upper bound forces saturation of the initial (one-block) upper bound. -/
theorem filtration_base (D : Nat → Nat) (c k nu r : Nat)
    (hbase : D 0 ≤ c) (hnu : nu ≤ k)
    (hstep : ∀ j, D (j+1) ≤ D j + nu)
    (heq : D r = c + r*k) : D 0 = c := by
  have hb (j : Nat) : D j ≤ D 0 + j*k := by
    induction j with
    | zero => simp
    | succ j ih =>
      have hs := hstep j
      rw [Nat.succ_mul]
      omega
  have h := hb r
  rw [heq] at h
  omega

/-- Likewise a nonempty reciprocal-pair filtration can only saturate if the
    generic nullity itself reaches its Fourier upper bound. -/
theorem filtration_generic (D : Nat → Nat) (c k nu r : Nat)
    (hbase : D 0 ≤ c) (hnu : nu ≤ k) (hr : 0 < r)
    (hstep : ∀ j, D (j+1) ≤ D j + nu)
    (heq : D r = c + r*k) : nu = k := by
  have hb (j : Nat) : D j ≤ c + j*nu := by
    induction j with
    | zero => simpa using hbase
    | succ j ih =>
      have hs := hstep j
      rw [Nat.succ_mul]
      omega
  have h := hb r
  rw [heq] at h
  by_cases hn : nu = k
  · exact hn
  · have hlt : nu < k := by omega
    have hm := Nat.mul_lt_mul_of_pos_left hlt hr
    omega

/-- The generic triangular pivots force the smallest odd defect support. -/
theorem odd_defect_support (b a s W Z : Nat)
    (ha : 1 ≤ a) (h1 : s+a ≤ b+1)
    (h2 : 2*b+1+W ≤ b+1+s)
    (hz : Z+a+2*s = 2*b+1+W) :
    s=b ∧ a=1 ∧ W=0 ∧ Z=0 := by omega

/-- At the smallest even defect, parity of the support splits the two cases. -/
theorem even_defect_support (b a s W Z : Nat)
    (ha : 1 ≤ a) (hs : s % 2 = 0)
    (h1 : s+a ≤ b+1) (h2 : 2*b+W ≤ b+1+s)
    (hz : Z+a+2*s = 2*b+W) :
    (b % 2 = 0 → s=b ∧ a=1 ∧ W=1 ∧ Z=0) ∧
    (b % 2 = 1 → s+1=b ∧ a≤2 ∧ W=0 ∧ Z+a=2) := by omega

/-- The two reciprocity signs yield an effective divisor of degree at least
    half the original degree, followed by an even central interval. -/
theorem two_sign_gap (R a D L b s g kappa c Z : Int)
    (ha : 0 ≤ a) (hD : R - 2*a ≤ 2*D) (hL : D-1 ≤ L)
    (hc : c ≤ s-b+kappa) (hZ : L-a-4*c ≤ Z)
    (hpiv : s+Z+a ≤ b+g) (hs : s+a ≤ b+g)
    (hk : g ≤ kappa) :
    R+4*a-2 ≤ 8*(kappa+g) ∧ R+4*a-2 ≤ 16*kappa := by omega

#print axioms geometricExpansion_eq
#print axioms central_test_forces_aligned
#print axioms filtration_base
#print axioms filtration_generic
#print axioms odd_defect_support
#print axioms even_defect_support
#print axioms two_sign_gap

end OddPrimePowerRigidity
