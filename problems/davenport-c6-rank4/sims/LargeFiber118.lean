import Std

private def dot (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2
private def rowWt (w : Nat) : Nat :=
  ((List.range 12).filter (fun i => dot w (i+4) == 1)).length

theorem familyBMinWeight :
  (List.range 16).all (fun w => w == 0 || rowWt w == 6 || rowWt w == 8) = true := by decide

theorem forbiddenBudget (p m_g M G k wt : Int)
    (hmg : m_g = p - 1 ∨ m_g = p)
    (hG : G + 1 + k = wt) (hw : wt >= 6) :
    M + k + G > M + m_g - p + 4 := by omega

theorem parityMatch (p M : Int) (hp : p % 2 = 1) :
    (4*p-7-(M+p-1)) % 2 = (1+M) % 2 := by omega

theorem fallingFactorialDenominator (p j : Nat) (hp : p >= 2)
    (hj : j + 1 < p) : (2*p-1-j) % p ≠ 0 := by
  have heq : 2*p-1-j = p+(p-1-j) := by omega
  rw [heq, Nat.add_mod, Nat.mod_self, Nat.zero_add]
  have hlt : p-1-j < p := by omega
  rw [Nat.mod_eq_of_lt hlt, Nat.mod_eq_of_lt hlt]
  have hpos : 0 < p-1-j := by omega
  exact Nat.ne_of_gt hpos

theorem degreeBudget (p m : Int) (h : m <= 2*p-5) :
    m-p+4 <= p-1 := by omega

#print axioms familyBMinWeight
#print axioms forbiddenBudget
#print axioms parityMatch
#print axioms fallingFactorialDenominator
#print axioms degreeBudget
