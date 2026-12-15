import Std

theorem order329Survivors (H r : Nat)
    (hH : H ≤ 329)
    (htrace : 12*r = 1692 + H)
    (hquad : r % 4 = 0)
    (hcover : 329 ≤ 41*(329-H)) :
    H = 36 ∨ H = 84 ∨ H = 132 ∨ H = 180 ∨ H = 228 ∨ H = 276 := by
  omega

theorem order329FiveLoopImpossible : ¬ (329 ≤ 41*(329-324 : Nat)) := by decide

theorem order329SquareResidues :
    7^2 % 47 = (2 : Nat) ∧ 2^2 % 47 = (4 : Nat) ∧
    10^2 % 47 = (6 : Nat) ∧ 17^2 % 47 = (7 : Nat) := by decide

theorem minusOneNonsquare47 : ∀ a : Fin 47, (a.val*a.val)%47 ≠ 46 := by decide

#print axioms order329Survivors
#print axioms order329FiveLoopImpossible
#print axioms order329SquareResidues
#print axioms minusOneNonsquare47
