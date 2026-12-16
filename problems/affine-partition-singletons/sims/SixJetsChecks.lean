import Lean

-- Scalar arithmetic used in the exceptional sextic argument.
theorem pole_case_one : (2^4+9^4+8^4+15^4 : Nat) % 17 = 13 := by decide
theorem pole_case_two : (13^4+4^4+1^4+16^4 : Nat) % 17 = 4 := by decide
def maskWeight (n : Nat) : Nat := (List.range 18).foldl (fun s i => s + (n / 2^i) % 2) 0
theorem twelve_genuine : maskWeight 178013 = 12 := by decide
theorem twelve_directions : maskWeight 49140 = 12 := by decide
theorem ten_mask_cases : 66*6 = 396 := by decide
theorem eleven_mask_cases : 12*6 = 72 := by decide
theorem insufficient_bad_times (l : Nat) (h : 7 ≤ l) : ¬ l ≤ 18-12 := by omega
#print axioms pole_case_one
#print axioms pole_case_two
#print axioms twelve_genuine
#print axioms twelve_directions
#print axioms ten_mask_cases
#print axioms eleven_mask_cases
#print axioms insufficient_bad_times
