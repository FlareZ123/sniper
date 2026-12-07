import Std

-- Integer core only; finite-field geometry is in the manuscript and exact checker.
theorem residueTwo117Excess (e W D : Int) (hW : W = 126 + 13*e)
    (hLower : 3*W ≤ D) (hUpper : D ≤ 936 - 52*e) : e ≤ 6 := by omega

theorem residueTwo117DirectionMass (e T : Int) (he : e ≤ 6)
    (hT : T = 9 + 14*e) : T ≤ 93 := by omega

theorem oneDirtyBudgetImpossible (a b c : Nat)
    (h : 12*a + 30*b + 42*c = 182) : False := by omega

theorem activeDirectionsEnough (n : Nat) (hn : 14 ≤ n+6) : 8 ≤ n := by omega

theorem sixConstantDirectionsInsufficient (n : Nat) (h : n ≤ 6*2+1) : n ≠ 15 := by omega

#print axioms residueTwo117Excess
#print axioms residueTwo117DirectionMass
#print axioms oneDirtyBudgetImpossible
#print axioms activeDirectionsEnough
#print axioms sixConstantDirectionsInsufficient

theorem eSixImpossible (a b c E : Nat)
    (h : 5*a + 8*b + 9*c + 13*E = 12) : False := by
  have hE : E = 0 := by omega
  have hb : b ≤ 1 := by omega
  have hc : c ≤ 1 := by omega
  rcases Nat.eq_zero_or_pos b with h0 | hp
  · rcases Nat.eq_zero_or_pos c with h1 | hq <;> omega
  · omega

theorem residueTwo117ImprovedDirectionMass (e T : Int) (he : e ≤ 5)
    (hT : T = 9 + 14*e) : T ≤ 79 := by omega

#print axioms eSixImpossible
#print axioms residueTwo117ImprovedDirectionMass
