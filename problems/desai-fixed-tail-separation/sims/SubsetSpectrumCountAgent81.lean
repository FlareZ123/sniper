import Lean

namespace SubsetSpectrumCountAgent81

theorem pow2_strict (s m : Nat) (h : s < m) : 2^s < 2^m := by
  induction m with
  | zero => omega
  | succ m ih =>
      by_cases hs : s = m
      · subst s
        have hp : 0 < 2^m := by simp
        have hmul := Nat.mul_lt_mul_of_pos_left (by decide : 1 < 2) hp
        simpa [Nat.pow_succ] using hmul
      · have hs' : s < m := by omega
        have hprev := ih hs'
        have hp : 0 < 2^m := by simp
        have hmul := Nat.mul_lt_mul_of_pos_left (by decide : 1 < 2) hp
        have hstep : 2^m < 2^(m+1) := by simpa [Nat.pow_succ] using hmul
        exact Nat.lt_trans hprev hstep

theorem fewerPartsFewerFoldedPairs (s m : Nat) (hs : 1 <= s) (hsm : s < m) :
    2^(s-1)-1 < 2^(m-1)-1 := by
  have hexp : s-1 < m-1 := by omega
  have hp := pow2_strict (s-1) (m-1) hexp
  omega

#print axioms pow2_strict
#print axioms fewerPartsFewerFoldedPairs

end SubsetSpectrumCountAgent81
