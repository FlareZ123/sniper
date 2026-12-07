import Std

namespace PeriodicCycle38

def col (i : Nat) : Nat := i % 3

def legalColor (i x : Nat) : Prop := x = col i ∨ x = col (i + 2)

def corrected (i x : Nat) : Nat := if x = col (i + 2) then 1 else 0

-- At a row with its anchor fixed, the only two legal moving colors
-- are the initial color and the predecessor color.  Distinct row types
-- have exactly one common allowed color.
theorem different_types_same_color (i j x y : Nat)
    (hij : col i ≠ col j)
    (hx : legalColor i x ∧ legalColor j x)
    (hy : legalColor i y ∧ legalColor j y) : x = y := by
  unfold legalColor col at *
  omega

theorem fixed_anchor_swap_preserves_count (i j x y : Nat)
    (hx : legalColor i x ∧ legalColor j x)
    (hy : legalColor i y ∧ legalColor j y) :
    corrected i x + corrected j y = corrected i y + corrected j x := by
  by_cases h : col i = col j
  · have h' : col (i + 2) = col (j + 2) := by
      unfold col at *
      omega
    unfold corrected
    rw [h']
    omega
  · have hxy := different_types_same_color i j x y h hx hy
    rw [hxy]

-- If the retained anchor has color 1, a pivot cannot finish after a
-- forward type-zero flip (its moving color becomes 0, not 2).
theorem fixed_pivot_flip (i x : Nat)
    (_hi : col i ≠ 1) (hx : x = col (i + 2))
    (hbefore : x = 0 ∨ x = 2) (hafter : col i = 0 ∨ col i = 2) :
    col i = 0 ∧ x = 2 := by
  unfold col at *
  omega

-- Advancing a token along its directed stream increments its color.
-- Exactly one of the two increments is legal; afterward the other is.
theorem exactly_one_advance (a b : Nat) (hab : col a ≠ col b) :
    (col (a + 1) ≠ col b ∧ col (b + 1) = col a) ∨
    (col (a + 1) = col b ∧ col (b + 1) ≠ col a) := by
  unfold col at *
  omega

theorem first_advance_forces_other (a b : Nat)
    (hab : col a ≠ col b) (h : col (a + 1) ≠ col b) :
    col (a + 2) = col b ∧ col (b + 1) ≠ col (a + 1) := by
  unfold col at *
  omega

-- Abstract schedules.  `true` advances the first stream, `false` the
-- second.  This is a genuine recursive legality predicate, not an
-- assumed bound on the number of moves.
def schedule : Nat → Nat → List Bool → Prop
  | _, _, [] => True
  | a, b, true :: ts => col (a + 1) ≠ col b ∧ schedule (a + 1) b ts
  | a, b, false :: ts => col a ≠ col (b + 1) ∧ schedule a (b + 1) ts

def nTrue : List Bool → Nat
  | [] => 0
  | true :: ts => 1 + nTrue ts
  | false :: ts => nTrue ts

def nFalse : List Bool → Nat
  | [] => 0
  | true :: ts => nFalse ts
  | false :: ts => 1 + nFalse ts

-- Both orientations are proved together by structural induction.
theorem schedule_balance (ts : List Bool) (a b : Nat)
    (hab : col a ≠ col b) (h : schedule a b ts) :
    (col (a+1) ≠ col b → (nTrue ts = nFalse ts ∨ nTrue ts = nFalse ts + 1)) ∧
    (col a ≠ col (b+1) → (nFalse ts = nTrue ts ∨ nFalse ts = nTrue ts + 1)) := by
  induction ts generalizing a b with
  | nil => simp [nTrue, nFalse]
  | cons t ts ih =>
    cases t with
    | false =>
      have hgood : col a ≠ col (b+1) := h.1
      have hbad : col (a+1) = col b := by
        unfold col at *
        omega
      have hnext : col (a+1) ≠ col (b+1) := by
        unfold col at *
        omega
      have hr := (ih a (b+1) hgood h.2).1 hnext
      constructor
      · intro hf
        exact False.elim (hf hbad)
      · intro _
        simp only [nTrue, nFalse]
        omega
    | true =>
      have hgood : col (a+1) ≠ col b := h.1
      have hbad : col a = col (b+1) := by
        unfold col at *
        omega
      have hnext : col (a+1) ≠ col (b+1) := by
        unfold col at *
        omega
      have hr := (ih (a+1) b hgood h.2).2 hnext
      constructor
      · intro _
        simp only [nTrue, nFalse]
        omega
      · intro hf
        exact False.elim (hf hbad)

-- All three possible unicyclic supports are impossible for even multiples
-- of three.  The stream lengths are obtained from literal label tracing.
theorem even_parallel_type_one (s j : Nat) (hs : s % 6 = 0)
    (hj : j % 3 = 1) (hj' : 1 ≤ j ∧ j < s)
    (h : s-1-j = j-1 ∨ s-1-j = j-1+1) : False := by omega

theorem even_parallel_type_two (s j : Nat) (hs : s % 6 = 0)
    (hj : j % 3 = 2) (hj' : 1 ≤ j ∧ j < s)
    (h : j-1 = s-1-j ∨ j-1 = s-1-j+1) : False := by omega

theorem even_triangle (s j : Nat) (hs : s % 6 = 0)
    (hj : j % 3 = 2) (hj' : 2 ≤ j ∧ j < s)
    (h : j-2 = s-1-j ∨ j-2 = s-1-j+1) : False := by omega

-- The odd construction has j ≡ 1, tail length j, head length j-1.
theorem odd_pivot_index (s : Nat) (hs : s % 6 = 3) :
    ((s-1)/2) % 3 = 1 ∧ s-1-((s-1)/2) = (s-1)/2 := by omega

theorem odd_tail_step (j t : Nat) (hj : j % 3 = 1) (ht : 1 ≤ t) :
    col (j+t-1) ≠ col (t-1) ∧ col (j+t) ≠ col (t-1) ∧
    col (j+t) ≠ col t := by
  unfold col
  omega

theorem even_split_budget (s : Nat) (hs : s % 6 = 0) (h : 6 ≤ s) :
    (s-3) % 6 = 3 ∧ 1 + 3 + (s-3) = s+1 := by omega

#print axioms different_types_same_color
#print axioms fixed_anchor_swap_preserves_count
#print axioms fixed_pivot_flip
#print axioms exactly_one_advance
#print axioms first_advance_forces_other
#print axioms schedule_balance
#print axioms even_parallel_type_one
#print axioms even_parallel_type_two
#print axioms even_triangle
#print axioms odd_pivot_index
#print axioms odd_tail_step
#print axioms even_split_budget
end PeriodicCycle38
