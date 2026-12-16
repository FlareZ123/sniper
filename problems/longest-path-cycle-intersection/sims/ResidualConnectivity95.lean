import Std

namespace LongestPathCycle

/-- `connectedAfter D` means deleting the listed vertices leaves a connected graph. -/
def KConnected {V : Type} (connectedAfter : List V → Prop) (k : Nat) : Prop :=
  ∀ D, D.Nodup → D.length < k → connectedAfter D

/-- Deleting S from a k-connected graph leaves a (k-|S|)-connected graph.
The extra deletion X is disjoint from S, as required in the residual induced graph. -/
theorem residual_connected {V : Type} (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S X : List V) (hS : S.Nodup)
    (hX : X.Nodup)
    (hdisj : ∀ a, a ∈ S → ∀ b, b ∈ X → a ≠ b)
    (hsmall : X.length < k - S.length) :
    connectedAfter (S ++ X) := by
  apply hk
  · exact (List.nodup_append).2 ⟨hS, hX, hdisj⟩
  · rw [List.length_append]
    simpa [Nat.add_comm] using Nat.add_lt_of_lt_sub hsmall

/-- Any separator X in the residual graph has at least k-|S| vertices. -/
theorem residual_separator_lower_bound {V : Type}
    (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S X : List V) (hS : S.Nodup)
    (hX : X.Nodup)
    (hdisj : ∀ a, a ∈ S → ∀ b, b ∈ X → a ≠ b)
    (hcut : ¬ connectedAfter (S ++ X)) :
    k - S.length ≤ X.length := by
  apply Nat.le_of_not_gt
  intro hsmall
  exact hcut (residual_connected connectedAfter k hk S X hS hX hdisj hsmall)

/-- The two colors' singleton-interior sets are separately large whenever
both are separators between the interiors of an occupied double track. -/
theorem paired_singleton_separator_bounds {V : Type}
    (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S redSingles blueSingles : List V)
    (hS : S.Nodup) (hR : redSingles.Nodup) (hB : blueSingles.Nodup)
    (hRS : ∀ a, a ∈ S → ∀ b, b ∈ redSingles → a ≠ b)
    (hBS : ∀ a, a ∈ S → ∀ b, b ∈ blueSingles → a ≠ b)
    (hcutR : ¬ connectedAfter (S ++ redSingles))
    (hcutB : ¬ connectedAfter (S ++ blueSingles)) :
    k - S.length ≤ redSingles.length ∧ k - S.length ≤ blueSingles.length := by
  constructor
  · exact residual_separator_lower_bound connectedAfter k hk S redSingles hS hR hRS hcutR
  · exact residual_separator_lower_bound connectedAfter k hk S blueSingles hS hB hBS hcutB

#print axioms residual_connected
#print axioms residual_separator_lower_bound
#print axioms paired_singleton_separator_bounds

end LongestPathCycle
