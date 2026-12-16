import Lean
set_option warningAsError true

namespace PartialUnitSlabRigidity10

/-- Coprime cancellation in a divisibility statement, with the Bezout
identity exposed as a hypothesis so the algebraic bridge is explicit. -/
theorem coprime_cancel (p h f a b : Int)
    (hbez : a * p + b * h = 1)
    (hdvd : p ∣ h * f) : p ∣ f := by
  rcases hdvd with ⟨k, hk⟩
  refine ⟨a * f + b * k, ?_⟩
  calc
    f = (a * p + b * h) * f := by rw [hbez]; simp
    _ = p * (a * f + b * k) := by
      calc
        (a * p + b * h) * f = a * p * f + b * (h * f) := by
          rw [Int.add_mul, Int.mul_assoc, Int.mul_assoc]
        _ = a * p * f + b * (p * k) := by rw [hk]
        _ = p * (a * f + b * k) := by
          simp [Int.mul_add, Int.mul_comm, Int.mul_left_comm]

/-- The digit bound in the odd-prime unit-slab lemma: an integer in
[-2,2] divisible by a prime at least three is zero. -/
theorem small_divisible_zero (p f : Int)
    (hp : 3 ≤ p)
    (hlo : -2 ≤ f)
    (hhi : f ≤ 2)
    (hdvd : p ∣ f) : f = 0 := by
  rcases hdvd with ⟨k, hk⟩
  by_cases hk0 : k = 0
  · simp [hk, hk0]
  · have hkpos : 1 ≤ k ∨ k ≤ -1 := by omega
    rcases hkpos with hkpos | hkneg
    · have hmul : p ≤ p * k := by
        have h := Int.mul_le_mul_of_nonneg_left hkpos (by omega : 0 ≤ p)
        simpa using h
      rw [hk] at hhi
      omega
    · have hmul : p * k ≤ -p := by
        have h := Int.mul_le_mul_of_nonneg_left hkneg (by omega : 0 ≤ p)
        simpa using h
      rw [hk] at hlo
      omega

/-- Abstract arithmetic core of partial Fourier digit rigidity. The
Fourier-inversion argument supplies `p ∣ h*f`; coprimality then cancels
`h`, and the two-digit bound forces the trace difference to vanish. -/
theorem partial_unit_slab_exact (p h f a b : Int)
    (hp : 3 ≤ p)
    (hlo : -2 ≤ f)
    (hhi : f ≤ 2)
    (hbez : a * p + b * h = 1)
    (hdiv : p ∣ h * f) : f = 0 := by
  have hdiv' : p ∣ f := coprime_cancel p h f a b hbez hdiv
  exact small_divisible_zero p f hp hlo hhi hdiv'

/-- If two unordered residue pairs agree modulo p, their pair sums agree
modulo p. This is the elementary residue step used before Fourier rigidity. -/
theorem unordered_pair_sum_mod (p a b c d : Int)
    (h : (a % p = c % p ∧ b % p = d % p) ∨
         (a % p = d % p ∧ b % p = c % p)) :
    (a + b) % p = (c + d) % p := by
  rcases h with h | h
  · calc
      (a + b) % p = (a % p + b % p) % p := Int.add_emod a b p
      _ = (c % p + d % p) % p := by rw [h.1, h.2]
      _ = (c + d) % p := (Int.add_emod c d p).symm
  · calc
      (a + b) % p = (a % p + b % p) % p := Int.add_emod a b p
      _ = (d % p + c % p) % p := by rw [h.1, h.2]
      _ = (c + d) % p := by
        calc
          (d % p + c % p) % p = (c % p + d % p) % p := by rw [Int.add_comm]
          _ = (c + d) % p := (Int.add_emod c d p).symm

end PartialUnitSlabRigidity10
