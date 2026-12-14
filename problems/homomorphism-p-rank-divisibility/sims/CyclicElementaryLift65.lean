import Std

/-! Local arithmetic and low-layer checks for the cyclic/elementary kernel
    and small-lift module theorems.  The finite-group and ring proofs are
    analytic, not claimed to be fully formalized here. -/

namespace CyclicElementaryLift65

theorem layer_no_second
    {I V : Type} (z : I) (f : I → V → Nat) (v : I → Nat)
    (hf : ∀ i a, f i a ≤ 1)
    (h0 : ∀ a, v z * f z a = 0)
    (hsq : ∀ i a, v i * f i a = v z * f i a)
    (hcomm : ∀ i j a, v i * f j a = v j * f i a)
    (hex : ∃ i a, f i a = 1) :
    ∀ i, v i = 0 := by
  obtain ⟨j, a, hja⟩ := hex
  have hz : v z = 0 := by
    by_cases h : f z a = 0
    · simpa [hja, h] using hcomm z j a
    · have h1 : f z a = 1 := by have := hf z a; omega
      simpa [h1] using h0 a
  have hj : v j = 0 := by simpa [hja, hz] using hsq j a
  intro i
  simpa [hja, hj] using hcomm i j a

theorem low_layer_dimensions (t s : Nat) (ht : 0 < t)
    (hs : 2 ≤ s) (h : t+s ≤ 3) : t = 1 ∧ s = 2 := by omega

theorem cyclic_factor (X b t : Nat) :
    X^b + (X-1)*(2^t * X^b) = X^b * (1+2^t*(X-1)) := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]

theorem cyclic_factor_odd (X t : Nat) (ht : 0 < t) :
    (1+2^t*(X-1)) % 2 = 1 := by
  have h : t = (t-1)+1 := by omega
  rw [h, Nat.pow_succ]
  rw [Nat.mul_comm (2^(t-1)) 2, Nat.mul_assoc]
  omega

theorem cyclic_factor_full (X : Nat) (hX : 0 < X) :
    1+2^0*(X-1) = X := by simp; omega

theorem offray_not_multiple (b d j : Nat)
    (hj : 0 < j) (hjd : j < d) :
    b*d ≠ 3*d+j := by
  intro h
  have hm := congrArg (fun x : Nat => x % d) h
  simp [Nat.add_mod, Nat.mod_eq_of_lt hjd] at hm
  omega

theorem three_block_lift_count (u b d : Nat) (hb : 4 ≤ b) :
    ∃ k : Nat, u * (2^d)^b = (2^d)^4*k := by
  refine ⟨u*(2^d)^(b-4), ?_⟩
  have h : b = 4+(b-4) := by omega
  calc
    u * (2^d)^b = u * ((2^d)^4 * (2^d)^(b-4)) := by
      congr 1
      rw [← Nat.pow_add, ← h]
    _ = _ := by ac_rfl

#print axioms layer_no_second
#print axioms low_layer_dimensions
#print axioms cyclic_factor
#print axioms cyclic_factor_odd
#print axioms cyclic_factor_full
#print axioms offray_not_multiple
#print axioms three_block_lift_count

end CyclicElementaryLift65
