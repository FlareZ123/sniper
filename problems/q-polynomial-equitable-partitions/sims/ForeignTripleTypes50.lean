import Std

/-! A foreign triple with alphabet A,B,C,D (grade five) and no A on
its two-free boundaries. `bc` means B=C modulo the corresponding prime,
`ac` means A=C, `bd` means B=D, `ad` means A=D. A and B have distinct
residues at each foreign prime. `cl`, `dl` record C and D at the unit lift.
The Fourier argument supplies `matchA`, `noC`, and `D_to_B` below.
This file checks the logical classification, not the analytic bridge. -/
namespace ForeignTripleTypes50

abbrev I := Fin 3

theorem oneW_twoX (bc ac bd ad cl dl : I → Prop)
    (sepC : ∀ i, ¬ (bc i ∧ ac i))
    (sepD : ∀ i, ¬ (bd i ∧ ad i))
    (matchA : ∀ i, (ac i ∧ cl i) ∨ (ad i ∧ dl i))
    (noC : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → ¬ bc j → ¬ bc k → ¬ cl i)
    (D_to_B : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → dl i →
      (bc j ∨ ¬ bc k) → bd j) :
    (bc 0 ∧ ac 1 ∧ ac 2 ∧ bd 1 ∧ bd 2 ∧ ad 0) ∨
    (bc 1 ∧ ac 0 ∧ ac 2 ∧ bd 0 ∧ bd 2 ∧ ad 1) ∨
    (bc 2 ∧ ac 0 ∧ ac 1 ∧ bd 0 ∧ bd 1 ∧ ad 2) := by
  have WtoD : ∀ i, bc i → ad i ∧ dl i := by
    intro i hi
    rcases matchA i with h | h
    · exact False.elim (sepC i ⟨hi, h.1⟩)
    · exact h
  have not_two_W : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → bc i → bc j → False := by
    intro i j k hij hik hjk hi hj
    have di := WtoD i hi
    have dj := WtoD j hj
    have hbd := D_to_B i j k hij hik hjk di.2 (Or.inl hj)
    exact sepD j ⟨hbd, dj.1⟩
  have fromW : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → bc i →
      ac j ∧ ac k ∧ bd j ∧ bd k ∧ ad i := by
    intro i j k hij hik hjk hi
    have hnJ : ¬ bc j := fun hj => not_two_W i j k hij hik hjk hi hj
    have hnK : ¬ bc k := fun hk => not_two_W i k j hik hij (Ne.symm hjk) hi hk
    have di := WtoD i hi
    have bj := D_to_B i j k hij hik hjk di.2 (Or.inr hnK)
    have bk := D_to_B i k j hik hij (Ne.symm hjk) di.2 (Or.inr hnJ)
    have aj : ac j := by
      rcases matchA j with h | h
      · exact h.1
      · exact False.elim (sepD j ⟨bj, h.1⟩)
    have ak : ac k := by
      rcases matchA k with h | h
      · exact h.1
      · exact False.elim (sepD k ⟨bk, h.1⟩)
    exact ⟨aj, ak, bj, bk, di.1⟩
  by_cases h0 : bc 0
  · exact Or.inl ⟨h0, fromW 0 1 2 (by decide) (by decide) (by decide) h0⟩
  by_cases h1 : bc 1
  · exact Or.inr (Or.inl ⟨h1, fromW 1 0 2 (by decide) (by decide) (by decide) h1⟩)
  by_cases h2 : bc 2
  · exact Or.inr (Or.inr ⟨h2, fromW 2 0 1 (by decide) (by decide) (by decide) h2⟩)
  have c0 := noC 0 1 2 (by decide) (by decide) (by decide) h1 h2
  have c1 := noC 1 0 2 (by decide) (by decide) (by decide) h0 h2
  have d0 : ad 0 ∧ dl 0 := by
    rcases matchA 0 with h | h
    · exact False.elim (c0 h.2)
    · exact h
  have d1 : ad 1 ∧ dl 1 := by
    rcases matchA 1 with h | h
    · exact False.elim (c1 h.2)
    · exact h
  have b1 := D_to_B 0 1 2 (by decide) (by decide) (by decide) d0.2 (Or.inr h2)
  exact False.elim (sepD 1 ⟨b1, d1.1⟩)

-- If the two omitted foreign coordinates already merge A,C, neither
-- can be the unique W coordinate; one common coordinate is a third X.
theorem thirdX (bc ac bd ad cl dl : I → Prop)
    (sepC : ∀ i, ¬ (bc i ∧ ac i))
    (sepD : ∀ i, ¬ (bd i ∧ ad i))
    (matchA : ∀ i, (ac i ∧ cl i) ∨ (ad i ∧ dl i))
    (noC : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → ¬ bc j → ¬ bc k → ¬ cl i)
    (D_to_B : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → dl i →
      (bc j ∨ ¬ bc k) → bd j)
    (hx : ac 0) : ac 1 ∨ ac 2 := by
  rcases oneW_twoX bc ac bd ad cl dl sepC sepD matchA noC D_to_B with h | h | h
  · exact False.elim (sepC 0 ⟨h.1, hx⟩)
  · exact Or.inr h.2.2.1
  · exact Or.inl h.2.2.1

-- The two four-anchor transport constraints cannot hold for three
-- distinct odd foreign primes.
theorem alienProductConflict (x y z : Nat)
    (hx : 3 <= x) (hy : 3 <= y) (hz : 3 <= z)
    (ox : x % 2 = 1) (oy : y % 2 = 1) (oz : z % 2 = 1)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (h1 : x*z <= 16) (h2 : y*z <= 16) : False := by
  have zle : z <= 5 := by
    have h := Nat.mul_le_mul_right z hx
    omega
  have xle : x <= 5 := by
    have h := Nat.mul_le_mul_left x hz
    omega
  have yle : y <= 5 := by
    have h := Nat.mul_le_mul_left y hz
    omega
  omega

#print axioms oneW_twoX
#print axioms thirdX
#print axioms alienProductConflict

end ForeignTripleTypes50
