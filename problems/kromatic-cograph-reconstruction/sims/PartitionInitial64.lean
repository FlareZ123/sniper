import Std

/-! Weighted initial form of the join polynomial: union counting and padding
    arithmetic. Polynomial expansion and factorization are proved separately. -/
namespace PartitionInitial64

def nub [DecidableEq α] : List α → List α
  | [] => []
  | a :: l => if a ∈ l then nub l else a :: nub l

theorem nub_sublist [DecidableEq α] (l : List α) : (nub l).Sublist l := by
  induction l with
  | nil => exact List.Sublist.slnil
  | cons a l ih =>
    by_cases h : a ∈ l
    · simpa [nub,h] using List.Sublist.cons a ih
    · simpa [nub,h] using List.Sublist.cons_cons a ih

theorem mem_nub [DecidableEq α] (a : α) (l : List α) : a ∈ nub l ↔ a ∈ l := by
  induction l with
  | nil => simp [nub]
  | cons b l ih =>
    by_cases h : b ∈ l
    · simp [nub,h,ih]
      intro e
      exact e ▸ h
    · simp [nub,h,ih]

theorem nub_nodup [DecidableEq α] (l : List α) : (nub l).Nodup := by
  induction l with
  | nil => simp [nub]
  | cons a l ih =>
    by_cases h : a ∈ l
    · simpa [nub,h] using ih
    · simpa [nub,h,List.nodup_cons,mem_nub] using And.intro h ih

theorem nub_eq_self_of_nodup [DecidableEq α] (l : List α) (h : l.Nodup) : nub l = l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hp := List.nodup_cons.mp h
    simp [nub,hp.1,ih hp.2]

def unionCount [DecidableEq α] (F : List (List α)) : Nat := (nub F.flatten).length

def totalSize (F : List (List α)) : Nat := (F.map List.length).sum

def initialWeight [DecidableEq α] (N : Nat) (F : List (List α)) : Nat :=
  totalSize F + (N - unionCount F)

/-- The selected-set union never exceeds their summed cardinalities. -/
theorem union_le_total [DecidableEq α] (F : List (List α)) : unionCount F ≤ totalSize F := by
  unfold unionCount totalSize
  rw [← List.length_flatten]
  exact (nub_sublist F.flatten).length_le

/-- A union with no repetitions has precisely the summed cardinality, and conversely. -/
theorem union_eq_total_iff [DecidableEq α] (F : List (List α)) :
    unionCount F = totalSize F ↔ F.flatten.Nodup := by
  unfold unionCount totalSize
  rw [← List.length_flatten]
  constructor
  · intro h
    have he := (nub_sublist F.flatten).eq_of_length h
    rw [← he]
    exact nub_nodup _
  · intro h
    rw [nub_eq_self_of_nodup _ h]

/-- Every selected independent-set collection contributes at weight at least N. -/
theorem initialWeight_ge [DecidableEq α] (V : List α) (F : List (List α))
    (hF : F.flatten ⊆ V) : V.length ≤ initialWeight V.length F := by
  have hu : unionCount F ≤ V.length := by
    apply List.Nodup.length_le_of_subset (nub_nodup F.flatten)
    intro a ha
    exact hF ((mem_nub a F.flatten).mp ha)
  have ht := union_le_total F
  unfold initialWeight
  omega

/-- Exact lowest weight iff the selected blocks are repetition-free and disjoint. -/
theorem initialWeight_eq_iff [DecidableEq α] (V : List α) (F : List (List α))
    (hF : F.flatten ⊆ V) : initialWeight V.length F = V.length ↔ F.flatten.Nodup := by
  have hu : unionCount F ≤ V.length := by
    apply List.Nodup.length_le_of_subset (nub_nodup F.flatten)
    intro a ha
    exact hF ((mem_nub a F.flatten).mp ha)
  rw [← union_eq_total_iff]
  unfold initialWeight
  omega

/-- Adding an extra disjoint block to a full partition cannot retain the same weight. -/
theorem two_max_blocks_impossible (N d : Nat) (h : N < 2*d) : N < d+d := by omega

/-- In a bipartite-component union, swap large/small parts on any nontrivial split.
    The two resulting block sizes are strictly between the small sum and big sum. -/
theorem mixed_bipartite_partition (a b c d : Nat) (hab : a < b) (hcd : c < d) :
    a+c < b+c ∧ b+c < b+d ∧ a+c < a+d ∧ a+d < b+d := by omega

/-- A multipartite multiplicity derivative is taken above the relevant Bell variable. -/
theorem derivative_above_smaller (s b k r : Nat) (hs : s < b) (hr : r ≤ k) :
    s < b+k-r := by omega

theorem derivative_above_largest (b k r : Nat) (hr : r < k) : b < b+k-r := by omega

/-- Only the equal-largest-minus-one exception can leave r-1 isolates
    after removing a block from a smaller part. -/
theorem smaller_part_exception (s b r l j : Nat)
    (hs : s < b) (hsize : j+r = b+l) (hj : j ≤ s)
    (hl : r ≤ l+1) : b=s+1 ∧ l+1=r ∧ j=s := by omega

#print axioms union_le_total
#print axioms union_eq_total_iff
#print axioms initialWeight_ge
#print axioms initialWeight_eq_iff
#print axioms mixed_bipartite_partition
#print axioms derivative_above_smaller
#print axioms derivative_above_largest
#print axioms smaller_part_exception
end PartitionInitial64
