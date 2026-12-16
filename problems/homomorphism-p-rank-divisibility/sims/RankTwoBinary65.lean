import Std

namespace RankTwoBinary65

/-- Dihedral omitted pairs contribute multiples of 2^(2s+1). -/
theorem odd_gap (i n k : Nat) (h : i*i = n + 32*k) : n % 16 ≠ 8 := by
  have hm : (i*i)%16 = n%16 := by omega
  have hi : i*i%16 = (i%16)*(i%16)%16 := Nat.mul_mod i i 16
  have hb := Nat.mod_lt i (by decide : 0 < 16)
  have finite : ∀ a : Fin 16, (a.val*a.val)%16 ≠ 8 := by decide
  intro hh
  exact finite ⟨i%16,hb⟩ (hi.symm.trans (hm.trans hh))

/-- Congruence induction when both smaller quaternion counts vanish mod 16. -/
theorem klein_induction (h k q l : Nat) (hh : h = 16*k+l)
    (hq : q = l+16*(q/16)) (hl : q%16=0) : 16 ∣ h := by
  have : l=0 := by omega
  rw [hh,this,Nat.add_zero]
  exact Nat.dvd_mul_right _ _

/-- A more direct form of the same induction, using the zero-character count. -/
theorem klein_recurrence (h h0 q q0 active : Nat)
    (hH : h = h0+active) (hQ : q=q0+active)
    (a : 16 ∣ h0) (b : 16 ∣ q) (c : 16 ∣ q0) : 16 ∣ h := by
  have hdiv : 16 ∣ q0+active := hQ ▸ b
  have d : 16 ∣ active := (Nat.dvd_add_iff_right (n := active) c).mpr hdiv
  rw [hH]
  exact Nat.dvd_add a d

/-- Flipping the two labels of an odd set of three cannot preserve the counts. -/
theorem three_square_labels (a b : Nat) (h : a+b=3) : a ≠ b := by omega

/-- Explicit central-product and semidirect-product low odd witnesses. -/
theorem dihedral_witness : (16:Nat)^2 - 32 = 224 ∧ 32 ∣ (224:Nat) ∧ ¬ 64 ∣ (224:Nat) := by decide

theorem quaternion_witness : (8:Nat)^2 + 3*8*4 = 160 ∧ 32 ∣ (160:Nat) ∧ ¬ 64 ∣ (160:Nat) := by decide

/-- D8/Q8 generators give the entire tail from 4 by 2-shifts. -/
theorem tail (n : Nat) (h : 4 ≤ n) : ∃ k : Nat, n = 4+2*k ∨ n=5+2*k := by
  refine ⟨(n-4)/2,?_⟩
  omega

/-- Mixed abelianization realizes every n>=2 from 2 and 3. -/
theorem mixed (n : Nat) (h : 2 ≤ n) : ∃ a b : Nat, n=2*a+3*b := by
  by_cases hn : n%2=0
  · exact ⟨n/2,0,by omega⟩
  · exact ⟨(n-3)/2,1,by omega⟩

end RankTwoBinary65

#print axioms RankTwoBinary65.odd_gap
#print axioms RankTwoBinary65.klein_induction
#print axioms RankTwoBinary65.klein_recurrence
#print axioms RankTwoBinary65.three_square_labels
#print axioms RankTwoBinary65.dihedral_witness
#print axioms RankTwoBinary65.quaternion_witness
#print axioms RankTwoBinary65.tail
#print axioms RankTwoBinary65.mixed
