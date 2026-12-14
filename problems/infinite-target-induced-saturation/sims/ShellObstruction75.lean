import Lean

/-! Numerical core of the countable near-clique reservoir shell obstruction.
The graph-theoretic finite-shell construction and the path-endpoint count are
proved in the companion note. No Mathlib is required. -/
namespace ShellObstruction75

def Far (a b : Nat) : Prop := a + 2 <= b ∨ b + 2 <= a

def Near (a b : Nat) : Prop := ¬ Far a b

-- At most two mutually far shell ranks can be near one fixed rank.
theorem no_three_near {a b c z : Nat}
    (hab : Far a b) (hac : Far a c) (hbc : Far b c)
    (haz : Near a z) (hbz : Near b z) (hcz : Near c z) : False := by
  unfold Near at *
  unfold Far at *
  omega

-- If two mutually far ranks are near z, they bound z in a gap of length two.
theorem midpoint {a b z : Nat}
    (hab : Far a b) (haz : Near a z) (hbz : Near b z) :
    (a + 1 = z ∧ z + 1 = b) ∨ (b + 1 = z ∧ z + 1 = a) := by
  unfold Near at *
  unfold Far at *
  omega

-- Two vertices in the same gap cannot belong to a shell-edited clique.
theorem same_gap_not_far {a b z w : Nat}
    (hab : Far a b) (haz : Near a z) (hbz : Near b z)
    (haw : Near a w) (hbw : Near b w) : ¬ Far z w := by
  unfold Near at *
  unfold Far at *
  omega

-- Any rank strictly between the endpoints of a length-two gap is its midpoint.
theorem no_far_middle {a b z : Nat}
    (hab : b = a + 2) (hal : a < z) (hzb : z < b) :
    ¬ Far a z ∧ ¬ Far b z := by
  unfold Far
  omega

-- A strictly increasing finite list of selected gap indices gives distinct
-- right endpoints, all strictly beyond the first left endpoint. This is the
-- injection underlying the k+1 forbidden endpoint count.
theorem left_endpoint_not_right (g : Nat → Nat) (k : Nat)
    (hmono : ∀ i j, i < j → j < k → g i < g j)
    (_hk : 0 < k) : ∀ i, i < k → g 0 ≠ g i + 1 := by
  intro i hi
  by_cases h : i = 0
  · subst i; omega
  · have hh := hmono 0 i (by omega) hi
    omega

theorem right_endpoint_injective (g : Nat → Nat) (k : Nat)
    (hmono : ∀ i j, i < j → j < k → g i < g j) :
    ∀ i j, i < k → j < k → g i + 1 = g j + 1 → i = j := by
  intro i j hi hj he
  by_cases hn : i = j
  · exact hn
  · rcases Nat.lt_or_gt_of_ne hn with h | h
    · have hh := hmono i j h hj
      omega
    · have hh := hmono j i h hi
      omega

#print axioms no_three_near
#print axioms midpoint
#print axioms same_gap_not_far
#print axioms no_far_middle
#print axioms left_endpoint_not_right
#print axioms right_endpoint_injective
end ShellObstruction75
