import Std
namespace HampBias40

theorem absence_exact (n x d : Nat) (hx : x < 2^n) :
  x.land (x >>> d) = 0 ↔ ¬ (∃ i : Nat, i+d<n ∧ x.testBit i=true ∧ x.testBit (i+d)=true) := by
  constructor
  · intro h ⟨i,hi,ha,hb⟩
    have he := congrArg (fun y : Nat => y.testBit i) h
    simp [Nat.land_eq, Nat.testBit_and, Nat.testBit_shiftRight, ha] at he
    rw [Nat.add_comm d i, hb] at he
    contradiction
  · intro h
    by_cases hz : x.land (x >>> d) = 0
    · exact hz
    · obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero hz
      have hab : x.testBit i = true ∧ x.testBit (i+d) = true := by
        simpa [Nat.land_eq, Nat.testBit_and, Nat.testBit_shiftRight, Nat.add_comm] using hi
      have hbound : i+d<n := by
        by_cases hb : i+d<n
        · exact hb
        · have hn : n<=i+d := by omega
          have hp : (2:Nat)^n <= 2^(i+d) := Nat.pow_le_pow_right (by decide) hn
          have hfalse := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx hp)
          rw [hab.2] at hfalse
          contradiction
      exact False.elim (h ⟨i,hbound,hab.1,hab.2⟩)

theorem chunk_cover (K x : Nat) (hx : x < 256*K) :
  x/256 < K ∧ x%256 < 256 ∧ 256*(x/256)+x%256=x := by omega

theorem chunk_unique (j i j' i' : Nat) (hi : i<256) (hi' : i'<256)
  (h : 256*j+i=256*j'+i') : j=j' ∧ i=i' := by omega

#print axioms absence_exact
#print axioms chunk_cover
#print axioms chunk_unique
end HampBias40
