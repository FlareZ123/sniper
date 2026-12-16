import Std

namespace TripleBlowup22

-- A partition is represented by its number of ones and the decreasing
-- list of its other parts.  This makes the hook obstruction explicit.
theorem sum_ge_two (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a) :
    2 * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, 2 ≤ b := by
      intro b hb
      exact h b (by simp [hb])
    have hs := ih hx
    simp only [List.length_cons, List.sum_cons]
    omega

theorem all_two_of_sum (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a)
    (he : xs.sum = 2 * xs.length) :
    xs = List.replicate xs.length 2 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, 2 ≤ b := by
      intro b hb
      exact h b (by simp [hb])
    have hs := sum_ge_two xs hx
    simp only [List.length_cons, List.sum_cons] at he
    have ha2 : a = 2 := by omega
    have he2 : xs.sum = 2 * xs.length := by omega
    have eq := ih hx he2
    simp only [List.length_cons, List.replicate_succ]
    rw [ha2, eq]
    simp

theorem all_two_of_bounds (xs : List Nat)
    (h : ∀ a ∈ xs, 2 ≤ a ∧ a ≤ 2) : xs.sum = 2 * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, 2 ≤ b ∧ b ≤ 2 := by
      intro b hb
      exact h b (by simp [hb])
    have hs := ih hx
    simp only [List.length_cons, List.sum_cons]
    omega

theorem one_three_of_sum (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a)
    (hs : xs.Pairwise (fun a b => b ≤ a))
    (he : xs.sum = 2 * xs.length + 1) :
    xs = 3 :: List.replicate (xs.length - 1) 2 := by
  cases xs with
  | nil => simp at he
  | cons a xs =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, 2 ≤ b := by
      intro b hb
      exact h b (by simp [hb])
    have ht := sum_ge_two xs hx
    simp only [List.length_cons, List.sum_cons] at he
    have ha3 : a = 3 := by
      by_cases hh : a = 3
      · exact hh
      · have ha2 : a = 2 := by omega
        have hb : ∀ b ∈ xs, 2 ≤ b ∧ b ≤ 2 := by
          intro b hm
          have hu := (List.pairwise_cons.mp hs).1 b hm
          exact ⟨hx b hm, by omega⟩
        have hz := all_two_of_bounds xs hb
        omega
    have he2 : xs.sum = 2 * xs.length := by omega
    simp only [List.length_cons, Nat.add_sub_cancel]
    rw [ha3, all_two_of_sum xs hx he2]
    simp

-- Exactly the two forbidden partitions of 2r+1 with at least r nonunit
-- parts are (2^r,1) and (3,2^(r-1)).  No finite bound on r is used.
theorem forbidden_shapes (r ones : Nat) (xs : List Nat) (_hr : 1 ≤ r)
    (h : ∀ a ∈ xs, 2 ≤ a) (hs : xs.Pairwise (fun a b => b ≤ a))
    (hw : ones + xs.sum = 2*r + 1) (hl : r ≤ xs.length) :
    (ones = 1 ∧ xs = List.replicate r 2) ∨
    (ones = 0 ∧ xs = 3 :: List.replicate (r-1) 2) := by
  have hsum := sum_ge_two xs h
  have hlen : xs.length = r := by omega
  by_cases ho : ones = 1
  · left
    refine ⟨ho, ?_⟩
    have he : xs.sum = 2 * xs.length := by omega
    simpa [hlen] using all_two_of_sum xs h he
  · right
    have ho0 : ones = 0 := by omega
    refine ⟨ho0, ?_⟩
    have he : xs.sum = 2 * xs.length + 1 := by omega
    simpa [hlen] using one_three_of_sum xs h hs he

-- The coefficient of Z_1^j in the formal power (1+Z)^ (3/2)
-- is prod_{i<j}(3-2i)/(2^j*j!), with no zero numerator.
def numerator : Nat → Int
  | 0 => 1
  | j+1 => numerator j * (3 - 2 * (j : Int))

theorem numerator_nonzero (j : Nat) : numerator j ≠ 0 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [numerator]
    apply Int.mul_ne_zero ih
    omega

#print axioms forbidden_shapes
#print axioms numerator_nonzero

end TripleBlowup22
