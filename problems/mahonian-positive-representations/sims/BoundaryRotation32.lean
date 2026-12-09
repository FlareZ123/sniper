import Std

namespace BoundaryRotation32

/-- The literal MAK descent contribution, with the prefix explicitly retained.
    Only order comparisons matter, so standardizing a distinct word preserves it. -/
def below (a : Nat) (w : List Nat) : Nat := w.countP (fun x => decide (x < a))

def makAux (p : List Nat) : List Nat → Nat
  | x :: y :: zs =>
    (if y < x then 1 + below y p + below x zs else 0) +
      makAux (p ++ [x]) (y :: zs)
  | _ => 0

def mak (w : List Nat) : Nat := makAux [] w

def bottoms (a : Nat) : List Nat → Nat
  | x :: y :: zs => (if y < x ∧ a < y then 1 else 0) + bottoms a (y :: zs)
  | _ => 0

def tops (a : Nat) : List Nat → Nat
  | x :: y :: zs => (if y < x ∧ a < x then 1 else 0) + tops a (y :: zs)
  | _ => 0

def crosses (a : Nat) : List Nat → Nat
  | x :: y :: zs => (if y < a ∧ a < x then 1 else 0) + crosses a (y :: zs)
  | _ => 0

def lastCost (p : List Nat) (a : Nat) : List Nat → Nat
  | [] => 0
  | [x] => if a < x then 1 + below a p else 0
  | x :: y :: zs => lastCost (p ++ [x]) a (y :: zs)

def headBelow (a : Nat) : List Nat → Bool
  | [] => false
  | x :: _ => decide (x < a)

def lastAbove (a : Nat) : List Nat → Bool
  | [] => false
  | [x] => decide (a < x)
  | _ :: y :: zs => lastAbove a (y :: zs)

@[simp] theorem below_cons (a x : Nat) (w : List Nat) :
    below a (x :: w) = (if x < a then 1 else 0) + below a w := by
  by_cases h : x < a <;> simp [below, h, Nat.add_comm]

@[simp] theorem below_append (a : Nat) (u v : List Nat) :
    below a (u ++ v) = below a u + below a v := by
  simp [below, List.countP_append]

@[simp] theorem below_nil (a : Nat) : below a [] = 0 := rfl

/-- Adding an earlier letter affects exactly the descents whose bottom exceeds it. -/
theorem prefix_effect (a : Nat) (p w : List Nat) :
    makAux (a :: p) w = makAux p w + bottoms a w := by
  induction w generalizing p with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => rfl
    | cons y zs =>
      simp only [makAux, bottoms, List.cons_append, below_cons]
      rw [ih]
      by_cases h : y < x <;> by_cases k : a < y <;> simp [h, k] <;> omega

/-- Appending a letter affects the old descents whose top exceeds it, plus the
    final adjacent descent. This is a literal occurrence calculation. -/
theorem suffix_effect (a : Nat) (p w : List Nat) :
    makAux p (w ++ [a]) = makAux p w + tops a w + lastCost p a w := by
  induction w generalizing p with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => simp [makAux, tops, lastCost, below]
    | cons y zs =>
      simp only [List.cons_append, makAux, tops, lastCost, below_append]
      -- The recursion on the retained suffix has the enlarged prefix.
      have hi := ih (p ++ [x])
      simp only [List.cons_append] at hi
      rw [hi]
      by_cases h : y < x <;> by_cases k : a < x <;> simp [h, k, below_cons] <;> omega

/-- A descender whose top is above the cut either stays above or crosses it.
    The no-equality assumption is exactly the distinct-letter requirement. -/
theorem top_split (a : Nat) (w : List Nat) (h : a ∉ w) :
    tops a w = bottoms a w + crosses a w := by
  induction w with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => rfl
    | cons y zs =>
      have hn : a ∉ y :: zs := fun k => h (List.mem_cons_of_mem _ k)
      have hx : a ≠ x := fun k => h (k ▸ List.mem_cons_self)
      have hy : a ≠ y := fun k => hn (k ▸ List.mem_cons_self)
      simp only [tops, bottoms, crosses]
      rw [ih hn]
      by_cases hxy : y < x <;> by_cases hax : a < x <;> by_cases hay : a < y <;>
        by_cases hya : y < a <;> simp [hxy, hax, hay, hya] <;> omega

/-- The last-pair increment is the rank plus one if the old last letter is
    above the appended value. The prefix is retained so the induction is exact. -/
theorem last_cost_rank (a : Nat) (p w : List Nat) :
    lastCost p a w = (if lastAbove a w then 1 + below a p + below a w else 0) := by
  induction w generalizing p with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil =>
      by_cases h : a < x
      · have hh : ¬ x < a := by omega
        simp [lastCost, lastAbove, h, hh]
      · simp [lastCost, lastAbove, h]
    | cons y zs =>
      simp only [lastCost, lastAbove]
      rw [ih]
      simp only [below_append, below_cons, below_nil]
      split <;> omega

/-- Exact first insertion, before the cyclic move. -/
theorem first_cost_rank (a : Nat) (w : List Nat) :
    mak (a :: w) = mak w + bottoms a w +
      (if headBelow a w then below a w else 0) := by
  cases w with
  | nil => rfl
  | cons x xs =>
    simp only [mak, makAux, headBelow, below_nil, List.nil_append]
    have he := prefix_effect a [] (x :: xs)
    simp only [below_cons]
    by_cases h : x < a <;> simp [h] at * <;> omega

/-- Main cyclic-rotation identity, proved for every distinct word, not sampled
    permutations. The three terms are precisely narrow anchored features. -/
theorem rotate_left_score (a : Nat) (w : List Nat) (h : a ∉ w) :
    (mak (w ++ [a]) : Int) - mak (a :: w) =
      (crosses a w : Int) +
      (if lastAbove a w then (below a w : Int) + 1 else 0) -
      (if headBelow a w then (below a w : Int) else 0) := by
  have hf := first_cost_rank a w
  have hl := suffix_effect a [] w
  have ht := top_split a w h
  have hr := last_cost_rank a [] w
  simp only [below_nil, Nat.add_zero] at hr
  change mak (w ++ [a]) = mak w + tops a w + lastCost [] a w at hl
  rw [hr] at hl
  cases hb : headBelow a w <;> cases he : lastAbove a w <;>
    simp [hb, he] at hf hl ⊢ <;> omega

/-- A feasible adjacency between two selected sites can depend on at most one
    nonadjacent optional deletion site: either one selected endpoint, or the
    unique intervening optional site. -/
theorem adjacency_switch (o : Nat → Prop)
    (sep : ∀ i, o i → ¬ o (i+1)) (l r : Nat) (hlt : l < r)
    (gap : ∀ j, l < j → j < r → o j) :
    (r = l+1 ∧ ¬ (o l ∧ o r)) ∨
    (r = l+2 ∧ o (l+1) ∧ ¬ o l ∧ ¬ o r) := by
  have hle : r ≤ l+2 := by
    by_cases hn : r ≤ l+2
    · exact hn
    · have h1 := gap (l+1) (by omega) (by omega)
      have h2 := gap (l+2) (by omega) (by omega)
      exact False.elim (sep (l+1) h1 h2)
  by_cases he : r = l+1
  · left
    refine ⟨he, ?_⟩
    rintro ⟨h1,h2⟩
    exact sep l h1 (he ▸ h2)
  · right
    have hr : r = l+2 := by omega
    have h1 := gap (l+1) (by omega) (by omega)
    refine ⟨hr, h1, ?_, ?_⟩
    · exact fun hl => sep l hl h1
    · exact fun h => sep (l+1) h1 (hr ▸ h)

/-- Abstract all-order bridge: once the third mixed deletion difference is
    known to vanish, the literal tests through length eight suffice. -/
theorem all_orders_of_three_deletions (W : Nat → Type) (R : {n : Nat} → W n → Int)
    (base : ∀ n (w : W n), 4 ≤ n → n ≤ 8 → R w = 0)
    (bridge : ∀ n (w : W n), 9 ≤ n →
      ∃ (d1 d2 d3 : W (n-1)) (e1 e2 e3 : W (n-2)) (f : W (n-3)),
        R w = R d1 + R d2 + R d3 - R e1 - R e2 - R e3 + R f) :
    ∀ n (w : W n), 4 ≤ n → R w = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro w hn
    by_cases he : n ≤ 8
    · exact base n w hn he
    · obtain ⟨d1,d2,d3,e1,e2,e3,f,hf⟩ := bridge n w (by omega)
      have h1 : n-1 < n := by omega
      have h2 : n-2 < n := by omega
      have h3 : n-3 < n := by omega
      rw [hf, ih (n-1) h1 d1 (by omega), ih (n-1) h1 d2 (by omega),
        ih (n-1) h1 d3 (by omega), ih (n-2) h2 e1 (by omega),
        ih (n-2) h2 e2 (by omega), ih (n-2) h2 e3 (by omega),
        ih (n-3) h3 f (by omega)]
      decide

#print axioms prefix_effect
#print axioms suffix_effect
#print axioms top_split
#print axioms last_cost_rank
#print axioms first_cost_rank
#print axioms rotate_left_score
#print axioms adjacency_switch
#print axioms all_orders_of_three_deletions
end BoundaryRotation32
