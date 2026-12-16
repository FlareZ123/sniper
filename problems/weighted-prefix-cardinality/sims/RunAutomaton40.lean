import Std

namespace RunAutomaton40

-- Integer-scaled row certificate for x=2/3 and y=11/32.
-- Scale x^k by 3^8, valid for 0 <= k <= 8.
def p (k : Nat) : Nat := 2^k * 3^(8-k)
def q (u : Nat) : Nat := [11498,11313,11037,10622,10000][u]!
def row (u : Nat) : Nat :=
  q 0 * ((List.range (5-u)).map p).sum +
  ((List.range 4).map (fun v => q (v+1) * p (4-u+v+1))).sum

theorem row0 : 11 * row 0 < 32 * 3^8 * q 0 := by decide
theorem row1 : 11 * row 1 < 32 * 3^8 * q 1 := by decide
theorem row2 : 11 * row 2 < 32 * 3^8 * q 2 := by decide
theorem row3 : 11 * row 3 < 32 * 3^8 * q 3 := by decide
theorem row4 : 11 * row 4 < 32 * 3^8 * q 4 := by decide

-- Largest of r_j(4), j=1..4, and exact gap for minimum B=3.
theorem gap3 : 577 * 35937 < 3169 * 6561 := by decide
-- Largest of r_j(j+1), j=1..4, and gap for minimum B=2.
theorem gap2 : 11 * 1089 < 65 * 243 := by decide

-- Direct integer low-degree bounds for min B=3.
-- g(j,3)-g(j,0) minus the literal multiplicity cost of B=3.
theorem low1 : 40 - 1 - 4 = (35 : Nat) := by decide
theorem low2_exact : 58 - 1 - 4 - 10 = (43 : Nat) := by decide
theorem low3 : 82 - 1 - 4 - 10 - 20 = (47 : Nat) := by decide
theorem low4 : 113 - 1 - 4 - 10 - 20 - 35 = (43 : Nat) := by decide

#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms gap3
#print axioms gap2
#print axioms low1
#print axioms low2_exact
#print axioms low3
#print axioms low4
end RunAutomaton40
