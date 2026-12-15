import Std
set_option warningAsError true

/-- The extra-point count is at least q+1, and its scaled ratio beats the
    coarse upper bound on the center. -/
theorem exteriorCount (q e : Nat) (hq : 5 ≤ q)
    (he : e + 3*q = q*q+5) : e-2 > 2*q+2 := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, q = t+5 := ⟨q-5, by omega⟩
  simp [Nat.add_mul, Nat.mul_add] at he ⊢
  omega

/-- e-1 is strictly larger than the product in the triple term. -/
theorem tripleDenom (q e : Nat) (hq : 5 ≤ q)
    (he : e + 3*q = q*q+5) : (q-1)*(q-2) < e-1 := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, q = t+5 := ⟨q-5, by omega⟩
  have h1 : t+5-1 = t+4 := by omega
  have h2 : t+5-2 = t+3 := by omega
  rw [h1,h2]
  simp [Nat.add_mul, Nat.mul_add] at he ⊢
  omega

/-- Enough dimension separation to discard all larger cardinalities. -/
theorem largerBinStrict (q : Nat) (hq : 5 ≤ q) : 5*q < q*q+5 := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, q = t+5 := ⟨q-5, by omega⟩
  simp [Nat.add_mul, Nat.mul_add]
  omega

/-- The normalized pair term plus bounds 8/3 and 1 is below 2q+2. -/
theorem normalizedBudget (q : Nat) (hq : 1 ≤ q) : 3*(2*q-2)+8+3 < 3*(2*q+2) := by omega

#print axioms exteriorCount
#print axioms tripleDenom
#print axioms largerBinStrict
#print axioms normalizedBudget
