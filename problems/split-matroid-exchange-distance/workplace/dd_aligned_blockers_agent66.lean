import Lean

namespace SplitMatroidExchangeDistance
namespace DDAlignedBlockers

/-- Normalized labels: b=0, t_p=1, t_q=2, u=3, v=4, p=5, q=6. -/
def F1 : List Nat := [0, 1, 3]
def F2 : List Nat := [0, 2, 4]
def G1 : List Nat := [0, 5, 2]
def G2 : List Nat := [0, 6, 1]

def intersectionCount (A B : List Nat) : Nat :=
  (A.filter (fun x => B.contains x)).length

def sparsePavingFamily (H : List (List Nat)) : Prop :=
  ∀ A, A ∈ H → ∀ B, B ∈ H → A ≠ B → intersectionCount A B ≤ 1

/-- Incompatible blockers share the two labels b,t_p or b,t_q. -/
theorem F1_G2_intersection : intersectionCount F1 G2 = 2 := by
  decide

theorem F2_G1_intersection : intersectionCount F2 G1 = 2 := by
  decide

/-- If both the source filler swap and target filler swap are blocked,
sparse-paving intersection constraints force one of the two aligned
blocker pairs. -/
theorem aligned_blockers (H : List (List Nat))
    (hSparse : sparsePavingFamily H)
    (hSource : F1 ∈ H ∨ F2 ∈ H)
    (hTarget : G1 ∈ H ∨ G2 ∈ H) :
    (F1 ∈ H ∧ G1 ∈ H) ∨ (F2 ∈ H ∧ G2 ∈ H) := by
  rcases hSource with hF1 | hF2
  · rcases hTarget with hG1 | hG2
    · exact Or.inl ⟨hF1, hG1⟩
    · have hne : F1 ≠ G2 := by decide
      have h := hSparse F1 hF1 G2 hG2 hne
      rw [F1_G2_intersection] at h
      omega
  · rcases hTarget with hG1 | hG2
    · have hne : F2 ≠ G1 := by decide
      have h := hSparse F2 hF2 G1 hG1 hne
      rw [F2_G1_intersection] at h
      omega
    · exact Or.inr ⟨hF2, hG2⟩

end DDAlignedBlockers
end SplitMatroidExchangeDistance
