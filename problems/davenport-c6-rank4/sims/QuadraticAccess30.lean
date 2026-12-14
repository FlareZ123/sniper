import Lean

-- Scalar arithmetic of the only characteristic-dependent mask branch.
theorem cubeTransform (t : Int) :
    (3*t-2)*(3*t-2)+(3*t-2)+1 = 3*(3*t*t-3*t+1) := by grind

theorem cubeCannotBeOne (p : Nat) (hp : 3 < p) : 0 < 3 % p := by rw [Nat.mod_eq_of_lt hp]; decide

theorem cubeNoF3 : ∀ t : Fin 3, 3*t*t-3*t+1 ≠ 0 := by decide

theorem cubeNoF5 : ∀ t : Fin 5, 3*t*t-3*t+1 ≠ 0 := by decide

theorem cubeYesF7 : ∃ t : Fin 7, 3*t*t-3*t+1 = 0 := by decide

theorem maskCounts : 304+26=330 ∧ 282+128+48+4=462 ∧
    12+6+24+6=48 ∧ 12+24=36 := by decide

#print axioms cubeTransform
#print axioms cubeCannotBeOne
#print axioms cubeNoF3
#print axioms cubeNoF5
#print axioms cubeYesF7
#print axioms maskCounts
