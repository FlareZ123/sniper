import Lean

set_option warningAsError true

namespace ScalarUnitRank18

theorem smallRemainder (Q a b c d : Nat) (hq : 0 < Q)
    (hc : c < Q) (hd : d < Q) (h : Q*a+c = Q*b+d) : a=b ∧ c=d := by
  have hdiv := congrArg (fun t : Nat => t/Q) h
  rw [Nat.mul_add_div hq, Nat.mul_add_div hq, Nat.div_eq_of_lt hc,
    Nat.div_eq_of_lt hd] at hdiv
  simp at hdiv
  subst b
  exact ⟨rfl, by omega⟩

-- The two adjacent redundant-bit identities are incompatible with positive carries.
theorem adjacentImpossible (Q P S0 S1 S2 S3 : Nat)
    (hq : 0 < Q) (hp : 1 < P) (hs : 0 < S1)
    (h0 : P*S0 < Q) (h1 : S1 < Q) (h2 : S2 < Q)
    (e1 : Q*S2+P*S0 = Q*(P*S1)+S1)
    (e2 : Q*S3+P*S0 = Q*(P*S1)+S2) : False := by
  obtain ⟨a,b⟩ := smallRemainder Q S2 (P*S1) (P*S0) S1 hq h0 h1 e1
  obtain ⟨_,c⟩ := smallRemainder Q S3 (P*S1) (P*S0) S2 hq h0 h2 e2
  have hlt : S1 < P*S1 := by
    have := Nat.mul_lt_mul_of_pos_right hp hs
    simpa using this
  omega

theorem pivotGap (j : Nat) : 2^j+j+1 ≤ 2^(j+1) := by
  have hj : j+1 ≤ 2^j := by
    induction j with
    | zero => decide
    | succ j ih => rw [Nat.pow_succ]; omega
  rw [Nat.pow_succ]
  omega

theorem rankCharge (n m L : Nat)
    (h : n ≤ L+2*((m+1)+(m+L))+1) : n ≤ 4*m+3*L+3 := by omega

#print axioms adjacentImpossible
#print axioms pivotGap
#print axioms rankCharge
end ScalarUnitRank18
