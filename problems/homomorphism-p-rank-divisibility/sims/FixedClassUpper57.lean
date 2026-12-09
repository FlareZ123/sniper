/-
Numerical core of Agent 57's fixed-class p-group target bound.

The accompanying manuscript proves the group-theoretic inputs:
  * each lower-central factor has exponent dividing p^e;
  * each factor is a section of H with at most D generators;
  * a homomorphism from a-group-generated P is determined by its generator images.

This file verifies the finite-product, hom-count, and p-adic divisibility
inequalities from those inputs. It uses Lean 4.36.0-rc2 and Std only; it does
not pretend to formalize the group-theoretic commutator argument.
-/
import Std

namespace FixedClassUpper57

def prodFactors : List Nat → Nat
  | [] => 1
  | x :: xs => x * prodFactors xs

theorem prodFactors_bound (B : Nat) :
    ∀ xs : List Nat, (∀ x, x ∈ xs → x ≤ B) →
      prodFactors xs ≤ B ^ xs.length := by
  intro xs
  induction xs with
  | nil =>
      intro h
      simp [prodFactors]
  | cons x xs ih =>
      intro h
      have hx : x ≤ B := h x (by simp)
      have hxs : ∀ y, y ∈ xs → y ≤ B := by
        intro y hy
        exact h y (by simp [hy])
      have ht := ih hxs
      simp only [prodFactors, List.length_cons]
      calc
        x * prodFactors xs ≤ B * B ^ xs.length := Nat.mul_le_mul hx ht
        _ = B ^ (xs.length + 1) := by rw [Nat.pow_succ]; simp [Nat.mul_comm]

theorem filtration_order_bound
    (p e D c : Nat) (factors : List Nat)
    (hlen : factors.length = c)
    (hfactor : ∀ x, x ∈ factors → x ≤ p ^ (e * D)) :
    prodFactors factors ≤ p ^ (e * D * c) := by
  have h := prodFactors_bound (p ^ (e * D)) factors hfactor
  rw [hlen] at h
  calc
    prodFactors factors ≤ (p ^ (e * D)) ^ c := h
    _ = p ^ ((e * D) * c) := by rw [← Nat.pow_mul]
    _ = p ^ (e * D * c) := by rfl

theorem hom_count_bound
    (p e D c a n : Nat)
    (hcount : n ≤ (p ^ (e * D * c)) ^ a) :
    n ≤ p ^ (a * e * D * c) := by
  calc
    n ≤ (p ^ (e * D * c)) ^ a := hcount
    _ = p ^ ((e * D * c) * a) := by rw [← Nat.pow_mul]
    _ = p ^ (a * e * D * c) := by congr 1 <;> simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem divisor_exponent_le
    (p n v B : Nat) (hp : 1 < p) (hn : 0 < n)
    (hdiv : p ^ v ∣ n) (hbound : n ≤ p ^ B) :
    v ≤ B := by
  have hpow_le : p ^ v ≤ n := Nat.le_of_dvd hn hdiv
  by_cases hv : v ≤ B
  · exact hv
  · have hv' : B < v := Nat.lt_of_not_ge hv
    have hpow_lt : p ^ B < p ^ v := Nat.pow_lt_pow_right hp hv'
    omega

theorem valuation_bound_of_filtration
    (p e D c a n v : Nat) (hp : 1 < p) (hn : 0 < n)
    (hdiv : p ^ v ∣ n)
    (hcount : n ≤ (p ^ (e * D * c)) ^ a) :
    v ≤ a * e * D * c := by
  have hbound := hom_count_bound p e D c a n hcount
  exact divisor_exponent_le p n v (a * e * D * c) hp hn hdiv hbound

theorem pow_mono (x y n : Nat) (hxy : x ≤ y) : x ^ n ≤ y ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.pow_succ, Nat.pow_succ]
      exact Nat.mul_le_mul ih hxy

theorem valuation_bound_from_factors
    (p e D c a n v : Nat) (factors : List Nat)
    (hp : 1 < p) (hn : 0 < n)
    (hlen : factors.length = c)
    (hfactor : ∀ x, x ∈ factors → x ≤ p ^ (e * D))
    (hcount : n ≤ (prodFactors factors) ^ a)
    (hdiv : p ^ v ∣ n) :
    v ≤ a * e * D * c := by
  have horder := filtration_order_bound p e D c factors hlen hfactor
  have hpow := pow_mono (prodFactors factors) (p ^ (e * D * c)) a horder
  have hbound : n ≤ (p ^ (e * D * c)) ^ a := Nat.le_trans hcount hpow
  exact valuation_bound_of_filtration p e D c a n v hp hn hdiv hbound

end FixedClassUpper57
