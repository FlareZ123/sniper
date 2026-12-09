import Std

namespace Agent5

def walk : List Int → Int → Int
  | [], x => x
  | s :: ss, x => walk ss (s - x)

theorem walk_affine (ss : List Int) (x : Int) :
    walk ss x = walk ss 0 + (if ss.length % 2 = 0 then x else -x) := by
  induction ss generalizing x with
  | nil => simp [walk]
  | cons s ss ih =>
    simp only [walk, List.length_cons, Int.sub_zero]
    rw [ih (s-x), ih s]
    split <;> split <;> omega

theorem walk_parity (ss : List Int) (x : Int) :
    (walk ss x) % 2 = (ss.sum + x) % 2 := by
  induction ss generalizing x with
  | nil => simp [walk]
  | cons s ss ih =>
    simp only [walk, List.sum_cons]
    rw [ih]
    omega

theorem odd_cycle_integer_lift (ss : List Int)
    (hodd : ss.length % 2 = 1) (heven : ss.sum % 2 = 0) :
    ∃ x : Int, walk ss x = x := by
  have hp := walk_parity ss 0
  have hw : walk ss 0 % 2 = 0 := by omega
  refine ⟨walk ss 0 / 2, ?_⟩
  rw [walk_affine]
  have hn : ¬ ss.length % 2 = 0 := by omega
  simp only [ite_eq_right hn]
  omega

theorem odd_cycle_integer_obstruction (ss : List Int)
    (_hodd : ss.length % 2 = 1) (hoddSum : ss.sum % 2 = 1) :
    ¬ ∃ x : Int, walk ss x = x := by
  intro ⟨x,hx⟩
  have hp := walk_parity ss x
  omega

/-- Local two-fold swap equations for a matching triangle force a diagonal
    simultaneous swap. Bool is the two-element swap group. -/
theorem matching_triangle_diagonal (a0 a1 a2 b0 b1 b2 : Bool)
    (h01 : a0 = b1) (h10 : a1 = b0)
    (h02 : a0 = b2) (h20 : a2 = b0)
    (h12 : a1 = b2) (h21 : a2 = b1) :
    a0 = a1 ∧ a1 = a2 ∧ a0 = b0 ∧ a0 = b1 ∧ a0 = b2 := by
  exact ⟨h02.trans h12.symm, h10.trans h20.symm,
    (h02.trans h12.symm).trans h10, h01, h02⟩

/-- Toggling all three perfect matching blocks changes the triangle parity.
    No choices of individual pair swaps can implement it. -/
theorem triangle_toggle_impossible (a b c : Bool) :
    ¬ ((a != b) = true ∧ (b != c) = true ∧ (c != a) = true) := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms odd_cycle_integer_lift
#print axioms odd_cycle_integer_obstruction
#print axioms matching_triangle_diagonal
#print axioms triangle_toggle_impossible
end Agent5
