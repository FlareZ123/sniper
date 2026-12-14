import Lean.Elab.Tactic.Omega

namespace Cap20Boundary14

def targetNumerator (halfRootDegree : Nat) : Nat :=
  19 * 3 * 1674427 - halfRootDegree * 4172173

theorem exact_target_numerators :
    targetNumerator 1 = 91270166 ∧
    targetNumerator 2 = 87097993 ∧
    targetNumerator 3 = 82925820 ∧
    91270166 = 2 * 45635083 ∧
    26309700 = 2 * 13154850 ∧
    82925820 = 180 * 460699 ∧
    26309700 = 180 * 146165 := by decide

def rootShoreLower (s k : Nat) : Nat :=
  (s - 1) * (10 - s) + k - 2 * min k (s - 1)

theorem rootFree_shore_ge_eight (s : Nat) (hs : 2 ≤ s) (hs' : s ≤ 8) :
    8 ≤ s * (9 - s) := by
  have hcases : s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 ∨ s = 8 := by omega
  rcases hcases with h | h | h | h | h | h | h <;> subst s <;> decide

theorem rootContaining_shore_ge_eight (s k : Nat)
    (hs : 2 ≤ s) (hs' : s ≤ 8)
    (hk : k = 2 ∨ k = 4 ∨ k = 6) :
    8 ≤ rootShoreLower s k := by
  rcases hk with rfl | rfl | rfl
  all_goals
    have hcases : s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 ∨ s = 8 := by omega
    rcases hcases with h | h | h | h | h | h | h <;> subst s <;> decide

#print axioms exact_target_numerators
#print axioms rootFree_shore_ge_eight
#print axioms rootContaining_shore_ge_eight

end Cap20Boundary14
