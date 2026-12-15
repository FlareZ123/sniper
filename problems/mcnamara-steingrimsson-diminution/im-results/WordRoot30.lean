import Std

namespace WordRoot30

/-- The arithmetic of an adjacent move of an occupied letter of weight `l`
from an occupied position of weight `b` to a vacant position of weight `a`.
Here `r` is the slack elsewhere. -/
theorem cross_boundary_slack (a b l r : Nat)
    (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hl : 1 ≤ l ∧ l ≤ a ∧ l ≤ b)
    (hc : ¬ (a = 1 ∧ b = 1))
    (hs : a + (b-l) + r = 2) : r = 0 := by omega

theorem cross_from_full_side (a b l : Nat)
    (hs : a + (b-l) = 2) (tight : b-l = 0) : a = 2 := by omega

/-- Sorted classes supporting the two units of slack; equality is allowed. -/
structure State where
  lo : Nat
  hi : Nat
  ordered : lo ≤ hi

def contains (x : State) (i : Nat) : Prop := x.lo = i ∨ x.hi = i

def inside (x : State) (a : Nat) : Prop := a ≤ x.lo ∧ x.hi ≤ a+1

/-- A move either preserves the class support or is localized at a single
boundary of consecutive coatom classes. The arithmetic lemma justifies
this abstract hypothesis for rank-two embeddings into binary words. -/
def Step (x y : State) : Prop :=
  x = y ∨ ∃ a : Nat, inside x a ∧ inside y a

inductive Walk : State → State → Prop where
  | nil (x : State) : Walk x x
  | cons {x y z : State} : Step x y → Walk y z → Walk x z

theorem step_nonadjacent (x y : State) (hgap : x.lo+1 < x.hi)
    (h : Step x y) : x = y := by
  rcases h with h | ⟨a, hx, _⟩
  · exact h
  · unfold inside at hx
    omega

theorem walk_nonadjacent {x y : State} (h : Walk x y)
    (hgap : x.lo+1 < x.hi) : x = y := by
  induction h with
  | nil => rfl
  | @cons a b c hab hbc ih =>
      have eq := step_nonadjacent a b hgap hab
      subst b
      exact ih hgap

theorem step_cross_right {x y : State} (h : Step x y) (hx : x.hi ≤ j)
    (hy : j < y.hi) : x.lo = j ∧ x.hi = j := by
  rcases h with h | ⟨a, ha, hb⟩
  · subst y
    omega
  · unfold inside at ha hb
    have ho := x.ordered
    omega

theorem step_cross_left {x y : State} (h : Step x y) (hx : j ≤ x.lo)
    (hy : y.lo < j) : x.lo = j ∧ x.hi = j := by
  rcases h with h | ⟨a, ha, hb⟩
  · subst y
    omega
  · unfold inside at ha hb
    have ho := x.ordered
    omega

/-- A path that sends slack to the right of a boundary must visit a state
with both units in the boundary class. -/
theorem walk_cross_right {x y : State} (h : Walk x y) (hx : x.hi ≤ j)
    (hy : j < y.hi) : ∃ z, Walk x z ∧ z.lo = j ∧ z.hi = j := by
  induction h with
  | nil => omega
  | @cons a b c hab hbc ih =>
      by_cases h : j < b.hi
      · exact ⟨a, Walk.nil a, step_cross_right hab hx h⟩
      · obtain ⟨z, hw, hzl, hzh⟩ := ih (by omega) hy
        exact ⟨z, Walk.cons hab hw, hzl, hzh⟩

theorem walk_cross_left {x y : State} (h : Walk x y) (hx : j ≤ x.lo)
    (hy : y.lo < j) : ∃ z, Walk x z ∧ z.lo = j ∧ z.hi = j := by
  induction h with
  | nil => omega
  | @cons a b c hab hbc ih =>
      by_cases h : b.lo < j
      · exact ⟨a, Walk.nil a, step_cross_left hab hx h⟩
      · obtain ⟨z, hw, hzl, hzh⟩ := ih (by omega) hy
        exact ⟨z, Walk.cons hab hw, hzl, hzh⟩

#print axioms cross_boundary_slack
#print axioms cross_from_full_side
#print axioms step_nonadjacent
#print axioms walk_nonadjacent
#print axioms step_cross_right
#print axioms step_cross_left
#print axioms walk_cross_right
#print axioms walk_cross_left
end WordRoot30
