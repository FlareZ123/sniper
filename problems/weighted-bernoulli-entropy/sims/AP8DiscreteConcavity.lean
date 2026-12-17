set_option maxRecDepth 10000
set_option exponentiation.threshold 1024
namespace AP8Certificate
def c0 : List Nat := [1]
def c1 : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def c2 : List Nat := [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4]
def c3 : List Nat := [1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 6, 6]
def c4 : List Nat := [1, 1, 1, 1, 2, 2, 3, 3, 5, 5, 5, 5, 7, 7, 7, 7, 8]
def c5 : List Nat := [1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 6, 6]
def c6 : List Nat := [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4]
def c7 : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def c8 : List Nat := [1]
theorem total_0 : c0.foldl (· + ·) 0 = 1 := by decide
theorem total_1 : c1.foldl (· + ·) 0 = 8 := by decide
theorem total_2 : c2.foldl (· + ·) 0 = 28 := by decide
theorem total_3 : c3.foldl (· + ·) 0 = 56 := by decide
theorem total_4 : c4.foldl (· + ·) 0 = 70 := by decide
theorem total_5 : c5.foldl (· + ·) 0 = 56 := by decide
theorem total_6 : c6.foldl (· + ·) 0 = 28 := by decide
theorem total_7 : c7.foldl (· + ·) 0 = 8 := by decide
theorem total_8 : c8.foldl (· + ·) 0 = 1 := by decide
def multProduct (L C : Nat) (cs : List Nat) : Nat :=
  cs.foldl (fun acc c => acc * c ^ (L * c / C)) 1
def lhs0 : Nat := 1^56 * 28^56 * (multProduct 56 8 c1)^2
def rhs0 : Nat := 8^112 * multProduct 56 1 c0 * multProduct 56 28 c2
theorem strict_0 : lhs0 < rhs0 := by decide
def lhs1 : Nat := 8^56 * 56^56 * (multProduct 56 28 c2)^2
def rhs1 : Nat := 28^112 * multProduct 56 8 c1 * multProduct 56 56 c3
theorem strict_1 : lhs1 < rhs1 := by decide
def lhs2 : Nat := 28^280 * 70^280 * (multProduct 280 56 c3)^2
def rhs2 : Nat := 56^560 * multProduct 280 28 c2 * multProduct 280 70 c4
theorem strict_2 : lhs2 < rhs2 := by decide
def lhs3 : Nat := 56^280 * 56^280 * (multProduct 280 70 c4)^2
def rhs3 : Nat := 70^560 * multProduct 280 56 c3 * multProduct 280 56 c5
theorem strict_3 : lhs3 < rhs3 := by decide
def lhs4 : Nat := 70^280 * 28^280 * (multProduct 280 56 c5)^2
def rhs4 : Nat := 56^560 * multProduct 280 70 c4 * multProduct 280 28 c6
theorem strict_4 : lhs4 < rhs4 := by decide
def lhs5 : Nat := 56^56 * 8^56 * (multProduct 56 28 c6)^2
def rhs5 : Nat := 28^112 * multProduct 56 56 c5 * multProduct 56 8 c7
theorem strict_5 : lhs5 < rhs5 := by decide
def lhs6 : Nat := 28^56 * 1^56 * (multProduct 56 8 c7)^2
def rhs6 : Nat := 8^112 * multProduct 56 28 c6 * multProduct 56 1 c8
theorem strict_6 : lhs6 < rhs6 := by decide
end AP8Certificate
