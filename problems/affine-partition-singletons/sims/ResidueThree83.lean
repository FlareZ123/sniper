import Std

theorem residueThreeExcess (e D W : Nat) (hW : W = 84 + 11*e)
    (hD : 4*W ≤ D) (hbudget : D + 44*e ≤ 462) : e ≤ 1 := by omega

theorem cubicPairBound (m d R : Nat) (hbudget : 7*m+7*d ≤ 21)
    (hR : R + 15*m ≤ 52*m + 180 + 3*d) : R ≤ 291 := by omega

theorem pairDeficit (k : Nat) (h1 : 1 ≤ k) (h4 : k ≤ 4) :
    12*(11*k*(k-1)/2+3*k+3) < (11*k+3)*(11*k+2)/2 := by
  have hk : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases hk with h | h | h | h <;> subst k <;> decide

theorem oneExcessVariance (V D : Nat) (hD : 380 ≤ D)
    (hV : 11*V + D = 418) (hev : ∃ n : Nat, V = 2*n) : V = 0 ∨ V = 2 := by
  obtain ⟨n, hn⟩ := hev
  omega

#print axioms residueThreeExcess
#print axioms cubicPairBound
#print axioms pairDeficit
#print axioms oneExcessVariance
