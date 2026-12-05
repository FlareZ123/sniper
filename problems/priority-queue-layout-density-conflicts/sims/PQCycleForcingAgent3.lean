import Std

namespace PQCycleForcingAgent3

structure IntervalEdge where
  left : Nat
  right : Nat
  weight : Nat
  proper : left < right

-- A chain of this strict order is a nested inversion.
def nestDown (a b : IntervalEdge) : Prop :=
  a.right < b.right ∧ b.left < a.left ∧ b.weight < a.weight

def conflict (a b : IntervalEdge) : Prop :=
  a.right < b.right ∧ a.left < a.right ∧ b.left < a.right ∧ b.weight < a.weight

theorem nestDown_trans {a b c : IntervalEdge} (hab : nestDown a b)
    (hbc : nestDown b c) : nestDown a c := by
  unfold nestDown at *
  omega

theorem nestDown_conflict {a b : IntervalEdge} (h : nestDown a b) : conflict a b := by
  unfold nestDown at h
  unfold conflict
  have ha := a.proper
  omega

-- At the cut immediately before the first right endpoint all edges of a
-- pairwise nestDown-chain are active. Distinct right endpoints and descending
-- weights are part of the relation itself.
theorem chain_common_cut {a : IntervalEdge} {es : List IntervalEdge}
    (h : (a :: es).Pairwise nestDown) :
    ∀ e ∈ a :: es, e.left < a.right ∧ a.right ≤ e.right := by
  intro e he
  simp only [List.mem_cons] at he
  rcases he with rfl | he
  · exact ⟨e.proper, Nat.le_refl _⟩
  · have hae : nestDown a e := (List.pairwise_cons.mp h).1 e he
    unfold nestDown at hae
    have ha := a.proper
    omega

-- Position comparison of two indexed vertices is true for increasing order.
-- rightNext says which endpoint is the right endpoint of each edge in its
-- orientation class. A nested-weight bad pair is excluded in a height label.
def nestedBad (prev next rightNext weightCmp : Bool) : Bool :=
  (prev != next) && (weightCmp != (if rightNext then next else prev))

theorem forbidden_flip (orientation : Bool) :
    nestedBad true false orientation orientation = true := by
  cases orientation <;> decide

theorem no_flip_forward (prev next orientation : Bool)
    (hprev : prev = true)
    (h : nestedBad prev next orientation orientation = false) : next = true := by
  cases prev <;> cases next <;> cases orientation <;> simp_all [nestedBad]

-- If each internal edge's sign is selected equal to its orientation, an
-- antichain label prevents every true-to-false step on the run.
theorem path_forward (n : Nat) (cmp orient : Nat → Bool)
    (hstart : cmp 0 = true)
    (hgood : ∀ j < n, nestedBad (cmp j) (cmp (j+1)) (orient j) (orient j) = false) :
    cmp n = true := by
  induction n with
  | zero => exact hstart
  | succ n ih =>
    have hp : cmp n = true := ih (fun j hj => hgood j (by omega))
    exact no_flip_forward (cmp n) (cmp (n+1)) (orient n) hp (hgood n (by omega))

theorem opposite_boundaries_impossible (n : Nat) (cmp orient : Nat → Bool)
    (hstart : cmp 0 = true) (hend : cmp n = false)
    (hgood : ∀ j < n, nestedBad (cmp j) (cmp (j+1)) (orient j) (orient j) = false) :
    False := by
  have h := path_forward n cmp orient hstart hgood
  rw [hend] at h
  contradiction

-- The rank permutations reverse selected digits. For two distinct words on
-- one coordinate line, all other digits remain equal; the comparison at
-- this coordinate has exactly the prescribed sign.
def signedDigit (L : Nat) (positive : Bool) (x : Nat) : Nat :=
  if positive then x else L - 1 - x

theorem signedDigit_order (L x y : Nat) (positive : Bool)
    (hxy : x < y) (hy : y < L) :
    (signedDigit L positive x < signedDigit L positive y) ↔ positive = true := by
  cases positive <;> simp [signedDigit] <;> omega

theorem signedDigit_injective_on_range (L x y : Nat) (positive : Bool)
    (hx : x < L) (hy : y < L)
    (he : signedDigit L positive x = signedDigit L positive y) : x = y := by
  cases positive <;> simp [signedDigit] at he <;> omega

-- The orientation comparison agrees with literal nesting and the weight
-- reversal whenever the selected endpoint orders differ.
theorem literal_bad_pair_next {a b : IntervalEdge}
    (hu : a.left < b.left) (hv : b.right < a.right)
    (hw : a.weight < b.weight) : nestDown b a := by
  exact ⟨hv, hu, hw⟩

theorem literal_bad_pair_prev {a b : IntervalEdge}
    (hu : a.right < b.right) (hv : b.left < a.left)
    (hw : b.weight < a.weight) : nestDown a b := by
  exact ⟨hu, hv, hw⟩

#print axioms nestDown_trans
#print axioms nestDown_conflict
#print axioms chain_common_cut
#print axioms forbidden_flip
#print axioms opposite_boundaries_impossible
#print axioms signedDigit_order
#print axioms signedDigit_injective_on_range
#print axioms literal_bad_pair_next
#print axioms literal_bad_pair_prev

end PQCycleForcingAgent3
