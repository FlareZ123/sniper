import Std

namespace PathTournament25
def arc (i j : Nat) : Prop := j + 1 = i ∨ i + 2 ≤ j
theorem triangle (a b c : Nat) (hab : a < b) (hbc : b < c) :
    ((arc a b ∧ arc b c ∧ arc c a) ∨ (arc a c ∧ arc c b ∧ arc b a)) ↔
    b = a + 1 ∧ c = b + 1 := by
  unfold arc
  omega
theorem reflection (n i j : Nat) (hi : i < n) (hj : j < n) :
    arc i j ↔ arc (n - 1 - j) (n - 1 - i) := by
  unfold arc
  omega
theorem max_deficit (p total : Nat) (h : total + 1 = 2 * (p + 1)) :
    total = 2 * p + 1 := by omega
theorem forward_gap (a b d : Nat) (hab : a < b) (hd : 2 ≤ d) :
    a + 3 ≤ b + d ∧ arc b (b+d) := by
  unfold arc
  omega
#print axioms triangle
#print axioms reflection
#print axioms max_deficit
#print axioms forward_gap
end PathTournament25
