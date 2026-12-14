import Std

/-!
General local and numerical core of the unscaled signed-carry conductor.

The local identity is proved for arbitrary signed integer coefficients,
including negative quotients.  `M` is an arbitrary common monomial value.
The radix lemma proves the strict upper bound on the top-endpoint charge
after a common denominator is chosen; the weighted lemma proves a general
single-row charge bound.

This file does not yet define the triangular polynomial sweep or prove its
global invariant, and it does not identify binomial coefficients with the
weights.  Those bridges are supplied by the accompanying manuscript, not
silently assumed to be kernel-checked here.
-/

namespace SignedCarry61

theorem shift_relation (A t s : Int) :
    A * (t + s) = (A - 1) * t + (t + A * s) := by
  simp only [Int.mul_add, Int.sub_mul, Int.one_mul]
  omega

theorem local_carry_identity (A c q r t u v M : Int)
    (hc : c = A * q + r) (hrel : A * u = (A - 1) * t + v) :
    c * u * M = r * u * M + (A - 1) * q * t * M + q * v * M := by
  have hrot : (A * q) * u = q * (A * u) := by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have hrot' : q * ((A - 1) * t) = (A - 1) * q * t := by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  calc
    c * u * M = ((A * q + r) * u) * M := by rw [hc]
    _ = ((A * q) * u + r * u) * M := by rw [Int.add_mul]
    _ = (q * (A * u) + r * u) * M := by rw [hrot]
    _ = (q * ((A - 1) * t + v) + r * u) * M := by rw [hrel]
    _ = ((A - 1) * q * t + q * v + r * u) * M := by
      rw [Int.mul_add, hrot']
    _ = r * u * M + (A - 1) * q * t * M + q * v * M := by
      simp only [Int.add_mul]
      omega

theorem euclidean_coefficients (c A : Int) (hA : 0 < A) :
    c = A * (c / A) + c % A ∧ 0 ≤ c % A ∧ c % A ≤ A - 1 := by
  have hneq : A ≠ 0 := by omega
  have hnonneg := Int.emod_nonneg c hneq
  have hlt := Int.emod_lt_of_pos c hA
  exact ⟨(Int.mul_ediv_add_emod c A).symm, hnonneg, by omega⟩

theorem shifted_euclidean_carry (A c t s M : Int) (hA : 0 < A) :
    0 ≤ c % A ∧ c % A ≤ A - 1 ∧
    c * (t + s) * M =
      (c % A) * (t + s) * M +
      (A - 1) * (c / A) * t * M +
      (c / A) * (t + A * s) * M := by
  obtain ⟨hc, hr₀, hrA⟩ := euclidean_coefficients c A hA
  exact ⟨hr₀, hrA,
    local_carry_identity A c (c / A) (c % A) t (t + s) (t + A * s) M
      hc (shift_relation A t s)⟩

def weightedSum : List (Nat × Nat) → Nat
  | [] => 0
  | e :: es => e.1 * e.2 + weightedSum es

def weightSum : List (Nat × Nat) → Nat
  | [] => 0
  | e :: es => e.2 + weightSum es

theorem weighted_remainder_bound (B : Nat) :
    ∀ es : List (Nat × Nat), (∀ e ∈ es, e.1 ≤ B) →
      weightedSum es ≤ B * weightSum es := by
  intro es
  induction es with
  | nil =>
      intro _
      simp [weightedSum, weightSum]
  | cons e es ih =>
      intro he
      have he₀ : e.1 ≤ B := he e (by simp)
      have hes : ∀ x ∈ es, x.1 ≤ B := by
        intro x hx
        exact he x (by simp [hx])
      have hi := ih hes
      have hm := Nat.mul_le_mul_right e.2 he₀
      have hs := Nat.add_le_add hm hi
      simpa only [weightedSum, weightSum, Nat.mul_add] using hs

/-- A row of residues below A and nonnegative rational weights of total
mass at most one, expressed after clearing a common denominator D. -/
theorem weighted_row_capacity (A D : Nat) (es : List (Nat × Nat))
    (hr : ∀ e ∈ es, e.1 < A) (hw : weightSum es ≤ D) :
    weightedSum es ≤ (A - 1) * D := by
  have hres : ∀ e ∈ es, e.1 ≤ A - 1 := by
    intro e he
    have := hr e he
    omega
  exact Nat.le_trans (weighted_remainder_bound (A - 1) es hres)
    (Nat.mul_le_mul_left (A - 1) hw)

/-- Least-significant digit first.  For the top charge the input list is
[r_d,...,r_1], so its value is the numerator over denominator A^d. -/
def radixNumerator (A : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => r + A * radixNumerator A rs

theorem radix_numerator_bound (A : Nat) :
    ∀ rs : List Nat, (∀ r ∈ rs, r < A) →
      radixNumerator A rs < A ^ rs.length := by
  intro rs
  induction rs with
  | nil =>
      intro _
      simp [radixNumerator]
  | cons r rs ih =>
      intro hr
      have hr₀ : r < A := hr r (by simp)
      have hrs : ∀ x ∈ rs, x < A := by
        intro x hx
        exact hr x (by simp [hx])
      have hi := ih hrs
      have hstep := Nat.mul_le_mul_left A
        (show radixNumerator A rs + 1 ≤ A ^ rs.length by omega)
      simp only [Nat.mul_add, Nat.mul_one] at hstep
      have hpow : A ^ (r :: rs).length = A * A ^ rs.length := by
        simp only [List.length_cons, Nat.pow_succ, Nat.mul_comm]
      rw [hpow]
      simp only [radixNumerator]
      omega

/-- The top endpoint: an integer h cannot be negative if its sum with
a charge strictly smaller than one is nonnegative.  D is the positive
common denominator; no rational rounding procedure is trusted. -/
theorem integer_top_rounding (D h N : Int)
    (hD : 0 < D) (hcharge : N < D) (htop : 0 ≤ D * h + N) :
    0 ≤ h := by
  by_cases hh : 0 ≤ h
  · exact hh
  · have hn : h ≤ -1 := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hn (show 0 ≤ D by omega)
    simp only [Int.mul_neg, Int.mul_one] at hp
    omega

/-- The ordinary endpoint reserve, also with a positive common
denominator D.  The input bound B may itself be d(A-1). -/
theorem integer_reserve_rounding (D h N B : Int)
    (hD : 0 < D) (hcharge : N ≤ D * B)
    (hreserve : D * B ≤ D * h + N) : 0 ≤ h := by
  by_cases hh : 0 ≤ h
  · exact hh
  · have hn : h ≤ -1 := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hn (show 0 ≤ D by omega)
    simp only [Int.mul_neg, Int.mul_one] at hp
    omega

theorem top_endpoint_from_digits (A : Nat) (rs : List Nat) (h : Int)
    (hA : 0 < A) (hr : ∀ r ∈ rs, r < A)
    (htop : 0 ≤ ((A ^ rs.length : Nat) : Int) * h + (radixNumerator A rs : Int)) :
    0 ≤ h := by
  have hpow : 0 < A ^ rs.length := Nat.pow_pos_iff.mpr (Or.inl hA)
  have hnum := radix_numerator_bound A rs hr
  exact integer_top_rounding (A ^ rs.length : Nat) h (radixNumerator A rs : Nat)
    (by omega) (by omega) htop

end SignedCarry61

#print axioms SignedCarry61.local_carry_identity
#print axioms SignedCarry61.euclidean_coefficients
#print axioms SignedCarry61.shifted_euclidean_carry
#print axioms SignedCarry61.weighted_row_capacity
#print axioms SignedCarry61.radix_numerator_bound
#print axioms SignedCarry61.integer_top_rounding
#print axioms SignedCarry61.integer_reserve_rounding
#print axioms SignedCarry61.top_endpoint_from_digits
