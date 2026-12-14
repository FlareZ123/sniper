import Std

/-!
For any modulus p >= 3, every residue is a sum of two nonzero residues modulo p.
When p is prime these are units, which is the local CRT fact used when two or
more selected first-mask orbits overlap at a primary coordinate: after fixing
all other summands, choose two unit components whose sum is the desired residual.
The residue-sum statement itself needs only p >= 3; the application uses primes.
-/

theorem two_nonzero_sum_mod_ge_three (p t : Nat) (hp : 3 <= p) :
    ∃ u v k : Nat,
      1 <= u ∧ u < p ∧ 1 <= v ∧ v < p ∧
      u + v = t % p + k * p := by
  let a := t % p
  have ha : a < p := Nat.mod_lt _ (by omega)
  by_cases h1 : a = 1
  · refine ⟨2, p - 1, 1, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [a, h1] at * <;> omega
  · by_cases h0 : a = 0
    · refine ⟨1, p - 1, 1, ?_, ?_, ?_, ?_, ?_⟩ <;>
        simp [a, h0] at * <;> omega
    · have ha2 : 2 <= a := by omega
      refine ⟨1, a - 1, 0, ?_, ?_, ?_, ?_, ?_⟩ <;>
        simp [a] at * <;> omega

#print axioms two_nonzero_sum_mod_ge_three
