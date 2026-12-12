import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PFJacobiRankStep90

/-- The Jacobi weight appearing in the exact adjacent-rank increment. -/
def weight (r A : Rat) (m j : Nat) : Rat :=
  r ^ (2*j+3) * (1-r^(m-j)) * (A+1+r^(m-j-1)) /
    (A*A * (1-r) * (1-r))

/-- Exact rank increment, valid for every admissible pair of indices. -/
theorem rank_step (r A : Rat) (m j : Nat)
    (hjm : j < m) (hr : r ≠ 0) (hA : A ≠ 0) (hr1 : r ≠ 1) :
    weight r A (m+1) j - weight r A m j =
      r^(m+j+3) / (A*A*(1-r)) * (A+1 - 1/r + (1+r)*r^(m-j-1)) := by
  let n := m-j-1
  have hmj : m-j = n+1 := by dsimp [n]; omega
  have hmp : m+1-j = n+2 := by dsimp [n]; omega
  have hexp : m+j+3 = (2*j+3)+(n+1) := by omega
  have hrsub : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact hr1 heq
  have hA2 : A*A ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA h0
    · exact hA h0
  have hd1 : A*A*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA2 h0
    · exact hrsub h0
  have hd2 : A*A*(1-r)*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hd1 h0
    · exact hrsub h0
  simp [weight, hmj, hmp, hexp]
  grind

/-- The newly appearing terminal Jacobi weight has a closed form. -/
theorem terminal_weight (r A : Rat) (m : Nat)
    (hA : A ≠ 0) (hr1 : r ≠ 1) :
    weight r A (m+1) m = (A+2)*r^(2*m+3)/(A*A*(1-r)) := by
  have hrsub : 1-r ≠ 0 := by
    intro h
    have h' := congrArg (fun x : Rat => x + r) h
    have hs : (1-r)+r = 1 := Rat.sub_add_cancel
    have hz : (1-r)+r = r := by
      calc (1-r)+r = 0+r := h'
           _ = r := Rat.zero_add r
    have heq : r = 1 := hz.symm.trans hs
    exact hr1 heq
  have hA2 : A*A ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA h0
    · exact hA h0
  have hd1 : A*A*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hA2 h0
    · exact hrsub h0
  have hd2 : A*A*(1-r)*(1-r) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h0 | h0
    · exact hd1 h0
    · exact hrsub h0
  simp [weight]
  grind

end PFJacobiRankStep90

#print axioms PFJacobiRankStep90.rank_step
#print axioms PFJacobiRankStep90.terminal_weight
