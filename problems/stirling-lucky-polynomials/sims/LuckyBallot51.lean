import Std

namespace LuckyBallot51

/-- Number of the two new adjacent copies before the cut t. -/
def copiesBefore (g t : Nat) : Nat :=
  if g + 2 ≤ t then 2 else if g + 1 = t then 1 else 0

/-- The gap intervals in the deletion transition. -/
theorem both_before_iff (g t : Nat) : copiesBefore g t = 2 ↔ g + 2 ≤ t := by
  unfold copiesBefore
  split <;> simp_all
  split <;> simp_all

theorem split_iff (g t : Nat) : copiesBefore g t = 1 ↔ g + 1 = t := by
  unfold copiesBefore
  split <;> rename_i h
  · omega
  · split <;> simp_all

theorem both_after_iff (g t : Nat) : copiesBefore g t = 0 ↔ t ≤ g := by
  unfold copiesBefore
  split <;> rename_i h
  · omega
  · split <;> omega

/-- The forward path's weights agree with the reverse gap counts. -/
theorem before_weight (j b : Int) : (j + b + 1) - 1 = j + b := by omega

theorem after_weight (j b : Int) : 2*j - (j - 1 + b) - 1 = j - b := by omega

/-- For an interior cut all gap counts are nonnegative and total 2j−1. -/
theorem gap_partition (j t : Int) (h1 : 0 < t) (h2 : t < 2*j) :
    0 ≤ t-1 ∧ 0 ≤ 2*j-t-1 ∧ (t-1)+1+(2*j-t-1)=2*j-1 := by omega

/-- The exact cross-multiplied stopped-cut martingale identity. -/
theorem martingale_numerator (j t : Int) :
    (t-1)*(2*(t-2)-1) + (2*(t-1)-1) + (2*j-t-1)*(2*t-1) =
      (2*j-3)*(2*t-1) := by grind

/-- Algebra for the single-step change of the normalized cut. -/
theorem increment_numerator (j t c : Int) :
    (2*(t-c)-1)*(2*j-1) - (2*t-1)*(2*j-3) =
      2*(2*t-1)-2*c*(2*j-1) := by grind

/-- Beyond the original cut length, suffix excess cannot be positive. -/
theorem tail_safe (r k t : Int) (h : r ≤ t) (h' : t ≤ k) : r-k ≤ 0 := by omega

/-- Prefix/suffix excess split: endpoint-min condition is suffix nonpositivity. -/
theorem endpoint_min_iff (a b : List Int) :
    (a++b).sum ≤ a.sum ↔ b.sum ≤ 0 := by
  simp [List.sum_append]
  omega

/-- Marking all old labels by a placeholder commutes with adjacent insertion. -/
def insertPair (xs : List Nat) (g j : Nat) : List Nat :=
  xs.take g ++ [j,j] ++ xs.drop g

theorem mark_insert (mark : Nat → Nat) (xs : List Nat) (g j : Nat) :
    (insertPair xs g j).map mark = insertPair (xs.map mark) g (mark j) := by
  simp [insertPair, List.map_take, List.map_drop]

/-- If all initial labels are below the retained cutoff, their marking is
    the length-determined placeholder list. -/
theorem old_mark_empty (xs : List Nat) (k : Nat) (h : ∀ x ∈ xs, x < k) :
    xs.map (fun x => if x < k then 0 else x) = List.replicate xs.length 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ x ∈ xs, x < k := fun x hx => h x (by simp [hx])
    simp [ha, ih hx, List.replicate_succ]

end LuckyBallot51

#print axioms LuckyBallot51.both_before_iff
#print axioms LuckyBallot51.split_iff
#print axioms LuckyBallot51.both_after_iff
#print axioms LuckyBallot51.before_weight
#print axioms LuckyBallot51.after_weight
#print axioms LuckyBallot51.gap_partition
#print axioms LuckyBallot51.martingale_numerator
#print axioms LuckyBallot51.increment_numerator
#print axioms LuckyBallot51.tail_safe
#print axioms LuckyBallot51.endpoint_min_iff
#print axioms LuckyBallot51.mark_insert
#print axioms LuckyBallot51.old_mark_empty
