import Std

theorem first_negative_dilate (b : Nat → Int) (q t : Nat)
    (hq : 0 < q) (hb : ∀ i, i < t → 0 ≤ b i) (ht : b t < 0) :
    (∀ i, i < q*t → 0 ≤ b (i/q)) ∧ b ((q*t)/q) < 0 := by
  constructor
  · intro i hi
    apply hb
    apply (Nat.div_lt_iff_lt_mul hq).2
    simpa [Nat.mul_comm] using hi
  · rw [Nat.mul_comm, Nat.mul_div_cancel _ hq]
    exact ht

theorem cutoff_excess (q : Nat) (hq : 0 < q) :
    (28*q+1) - (2*(13*q)-1) = 2*q+2 := by omega

theorem no_fixed_additive_cutoff (C : Nat) :
    ∃ q : Nat, 0 < q ∧ 2*(13*q)+C < 28*q+1 := by
  refine ⟨C+1, by omega, by omega⟩

#print axioms first_negative_dilate
#print axioms cutoff_excess
#print axioms no_fixed_additive_cutoff
