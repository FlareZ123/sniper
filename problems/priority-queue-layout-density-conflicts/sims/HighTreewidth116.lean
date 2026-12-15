import Std

namespace HighTreewidth116

/-- The first m vertices are the initial B block; the next m are P.
B vertices reach all P vertices, and the two blocks have heights 0 and 1. -/
def reach (m i : Nat) : Nat := if i < m then 2 * m else i + 1
def height (m i : Nat) : Nat := if i < m then 0 else 1

def directedEdge (m i j : Nat) : Prop :=
  i < j ∧ j + 1 ≤ reach m i ∧ height m i < height m j

def edge (m i j : Nat) : Prop := directedEdge m i j ∨ directedEdge m j i

theorem directed_edge_iff (m i j : Nat) (hi : i < 2 * m) (hj : j < 2 * m) :
    directedEdge m i j ↔ i < m ∧ m ≤ j := by
  constructor
  · intro h
    rcases h with ⟨hij, hreach, hheight⟩
    by_cases hiL : i < m
    · by_cases hjL : j < m
      · simp [height, hiL, hjL] at hheight
      · exact ⟨hiL, Nat.le_of_not_gt hjL⟩
    · have hjL : j < m ∨ m ≤ j := Nat.lt_or_ge j m
      rcases hjL with hjL | hjR
      · simp [height, hiL, hjL] at hheight
      · simp [height, hiL, Nat.not_lt_of_ge hjR] at hheight
  · rintro ⟨hiL, hjR⟩
    refine ⟨by omega, ?_, ?_⟩
    · simp [reach, hiL]
      omega
    · have hjNot : ¬ j < m := Nat.not_lt_of_ge hjR
      simp [height, hiL, hjNot]

theorem edge_iff_cross (m i j : Nat) (hi : i < 2 * m) (hj : j < 2 * m) :
    edge m i j ↔ (i < m ∧ m ≤ j) ∨ (j < m ∧ m ≤ i) := by
  unfold edge
  rw [directed_edge_iff m i j hi hj, directed_edge_iff m j i hj hi]

theorem crossing_edges_complete (m i j k l : Nat)
    (horder : i < j ∧ j < k ∧ k < l)
    (hi : i < 2 * m) (hj : j < 2 * m)
    (hk : k < 2 * m) (hl : l < 2 * m)
    (hik : edge m i k) (hjl : edge m j l) :
    edge m i l ∧ edge m j k := by
  rw [edge_iff_cross m i k hi hk] at hik
  rw [edge_iff_cross m j l hj hl] at hjl
  rw [edge_iff_cross m i l hi hl, edge_iff_cross m j k hj hk]
  rcases hik with ⟨hiL, hkR⟩ | ⟨hkL, hiR⟩ <;>
    rcases hjl with ⟨hjL, hlR⟩ | ⟨hlL, hjR⟩ <;> omega

/-- The support graph is exactly complete bipartite K_{m,m}. -/
theorem support_graph_is_complete_bipartite (m i j : Nat)
    (hi : i < 2 * m) (hj : j < 2 * m) :
    edge m i j ↔ (i < m ∧ m ≤ j) ∨ (j < m ∧ m ≤ i) :=
  edge_iff_cross m i j hi hj

#print axioms directed_edge_iff
#print axioms crossing_edges_complete

end HighTreewidth116
