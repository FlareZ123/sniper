import Std

/-!
Finite counting inequalities for production trees.

Only `Std` is imported. A finite rose tree stores its complete local child
lists, so a truncation used to count level `h` must retain the children of
level-`h` vertices as well when their terminal degree is relevant.

No positivity of degrees is needed: leaves are allowed. The drift condition
is checked on every edge through the requested depth.
-/

namespace ProductionTreeBounds

inductive Rose where
  | node : List Rose → Rose

def degree : Rose → Nat
  | .node children => children.length

def levelCount : Nat → Rose → Nat
  | 0, _ => 1
  | h + 1, .node children => (children.map (levelCount h)).sum

def lowCount (M : Nat) : Nat → Rose → Nat
  | 0, t => if degree t ≤ M then 1 else 0
  | h + 1, .node children => (children.map (lowCount M h)).sum

def Good : Nat → Rose → Prop
  | 0, _ => True
  | h + 1, .node children =>
      ∀ child ∈ children, children.length ≤ degree child + 1 ∧ Good h child

/-- Product of `d, d-1, ..., d-h+1`, with natural-number subtraction. -/
def falling : Nat → Nat → Nat
  | 0, _ => 1
  | h + 1, d => d * falling h (d - 1)

/-- Product of `M+1, M+2, ..., M+h`. -/
def rising : Nat → Nat → Nat
  | 0, _ => 1
  | h + 1, M => (M + h + 1) * rising h M

theorem falling_eq_prod_range (h d : Nat) :
    falling h d = ((List.range h).map (fun j => d - j)).prod := by
  induction h generalizing d with
  | zero => simp [falling]
  | succ h ih =>
      have hm : (List.range h).map (fun j => (d - 1) - j) =
          (List.range h).map (fun j => d - Nat.succ j) := by
        apply List.map_congr_left
        intro j _
        omega
      calc
        falling (h + 1) d = d * falling h (d - 1) := rfl
        _ = d * ((List.range h).map (fun j => (d - 1) - j)).prod := by rw [ih]
        _ = d * ((List.range h).map (fun j => d - Nat.succ j)).prod := by rw [hm]
        _ = ((List.range (h + 1)).map (fun j => d - j)).prod := by
          simp [List.range_succ_eq_map, List.map_map, Function.comp_def]

theorem rising_eq_prod_range (h M : Nat) :
    rising h M = ((List.range h).map (fun j => M + j + 1)).prod := by
  induction h with
  | zero => simp [rising]
  | succ h ih =>
      simp [rising, List.range_succ, List.map_append, List.prod_append,
        ih, Nat.mul_comm]

theorem falling_mono (h : Nat) {d e : Nat} (hde : d ≤ e) :
    falling h d ≤ falling h e := by
  induction h generalizing d e with
  | zero => simp [falling]
  | succ h ih =>
      exact Nat.mul_le_mul hde (ih (Nat.sub_le_sub_right hde 1))

private theorem sum_map_ge {α : Type} (xs : List α) (f : α → Nat) (k : Nat)
    (H : ∀ x ∈ xs, k ≤ f x) : xs.length * k ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : k ≤ f x := H x (by simp)
      have ht : ∀ y ∈ xs, k ≤ f y := by
        intro y hy
        exact H y (by simp [hy])
      have hs := ih ht
      simpa [Nat.add_mul, Nat.add_comm] using Nat.add_le_add hx hs

private theorem sum_map_le {α : Type} (xs : List α) (f : α → Nat) (k : Nat)
    (H : ∀ x ∈ xs, f x ≤ k) : (xs.map f).sum ≤ xs.length * k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : f x ≤ k := H x (by simp)
      have ht : ∀ y ∈ xs, f y ≤ k := by
        intro y hy
        exact H y (by simp [hy])
      have hs := ih ht
      simpa [Nat.add_mul, Nat.add_comm] using Nat.add_le_add hx hs

private theorem sum_map_eq_zero {α : Type} (xs : List α) (f : α → Nat)
    (H : ∀ x ∈ xs, f x = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : f x = 0 := H x (by simp)
      have ht : ∀ y ∈ xs, f y = 0 := by
        intro y hy
        exact H y (by simp [hy])
      simp [hx, ih ht]

/-- A root of degree `d` has at least the falling product of `d`
    descendants at depth `h`, when degrees decrease by at most one. -/
theorem levelCount_ge_falling (h : Nat) (t : Rose) (hg : Good h t) :
    falling h (degree t) ≤ levelCount h t := by
  induction h generalizing t with
  | zero => simp [falling, levelCount]
  | succ h ih =>
      cases t with
      | node children =>
          change children.length * falling h (children.length - 1) ≤
            (children.map (levelCount h)).sum
          apply sum_map_ge
          intro child hmem
          have hc : children.length ≤ degree child + 1 ∧ Good h child :=
            hg child hmem
          have hdec : children.length - 1 ≤ degree child := by omega
          exact Nat.le_trans (falling_mono h hdec) (ih child hc.2)

/-- The same descendant lower bound for any integer lower threshold
    on the root degree. -/
theorem levelCount_ge_threshold (h M : Nat) (t : Rose)
    (hg : Good h t) (hM : M ≤ degree t) :
    falling h M ≤ levelCount h t := by
  exact Nat.le_trans (falling_mono h hM) (levelCount_ge_falling h t hg)

/-- A root too large to decrease to `M` in `h` steps has no qualifying
    low-degree terminal descendants. -/
theorem lowCount_eq_zero_of_degree_gt (h M : Nat) (t : Rose)
    (hg : Good h t) (hgt : M + h < degree t) : lowCount M h t = 0 := by
  induction h generalizing t with
  | zero =>
      have hn : ¬degree t ≤ M := by omega
      simp [lowCount, hn]
  | succ h ih =>
      cases t with
      | node children =>
          change (children.map (lowCount M h)).sum = 0
          apply sum_map_eq_zero
          intro child hmem
          have hc : children.length ≤ degree child + 1 ∧ Good h child :=
            hg child hmem
          have hchild : M + h < degree child := by
            change M + (h + 1) < children.length at hgt
            omega
          exact ih child hc.2 hchild

/-- At most the rising product `(M+1)...(M+h)` terminal descendants
    can have degree at most `M`. -/
theorem lowCount_le_rising (h M : Nat) (t : Rose) (hg : Good h t) :
    lowCount M h t ≤ rising h M := by
  induction h generalizing t with
  | zero =>
      simp only [lowCount, rising]
      split <;> omega
  | succ h ih =>
      by_cases hlarge : M + (h + 1) < degree t
      · rw [lowCount_eq_zero_of_degree_gt (h + 1) M t hg hlarge]
        exact Nat.zero_le _
      · cases t with
        | node children =>
            have hd : children.length ≤ M + h + 1 := by
              change ¬M + (h + 1) < children.length at hlarge
              omega
            change (children.map (lowCount M h)).sum ≤
              (M + h + 1) * rising h M
            have hs : (children.map (lowCount M h)).sum ≤
                children.length * rising h M := by
              apply sum_map_le
              intro child hmem
              exact ih child (hg child hmem).2
            exact Nat.le_trans hs (Nat.mul_le_mul_right (rising h M) hd)

def forestLevelCount (h : Nat) (roots : List Rose) : Nat :=
  (roots.map (levelCount h)).sum

def forestLowCount (h M : Nat) (roots : List Rose) : Nat :=
  (roots.map (lowCount M h)).sum

def highRootCount (M : Nat) (roots : List Rose) : Nat :=
  (roots.filter (fun t => decide (M ≤ degree t))).length

private theorem sum_filter_le {α : Type} (xs : List α) (p : α → Bool)
    (f : α → Nat) : ((xs.filter p).map f).sum ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      cases hp : p x with
      | false =>
          simp only [List.filter_cons, hp, Bool.false_eq_true, ↓reduceIte,
            List.map_cons, List.sum_cons]
          omega
      | true =>
          simpa [List.filter_cons, hp] using Nat.add_le_add_left ih (f x)

/-- High roots have disjoint descendant lists, giving the finite numerator
    inequality for the forward tail estimate. -/
theorem forest_high_roots_bound (h M : Nat) (roots : List Rose)
    (hg : ∀ t ∈ roots, Good h t) :
    highRootCount M roots * falling h M ≤ forestLevelCount h roots := by
  let selected := roots.filter (fun t => decide (M ≤ degree t))
  have hs : selected.length * falling h M ≤
      (selected.map (levelCount h)).sum := by
    apply sum_map_ge
    intro t ht
    have hm : t ∈ roots ∧ M ≤ degree t := by simpa [selected] using ht
    exact levelCount_ge_threshold h M t (hg t hm.1) hm.2
  exact Nat.le_trans hs (sum_filter_le roots _ (levelCount h))

/-- Finite numerator inequality for the backward low-terminal-degree tail
    estimate, for an arbitrary finite collection of starting vertices. -/
theorem forest_low_terminals_bound (h M : Nat) (roots : List Rose)
    (hg : ∀ t ∈ roots, Good h t) :
    forestLowCount h M roots ≤ roots.length * rising h M := by
  apply sum_map_le
  intro t ht
  exact lowCount_le_rising h M t (hg t ht)

#print axioms falling_eq_prod_range
#print axioms rising_eq_prod_range
#print axioms falling_mono
#print axioms levelCount_ge_falling
#print axioms levelCount_ge_threshold
#print axioms lowCount_eq_zero_of_degree_gt
#print axioms lowCount_le_rising
#print axioms forest_high_roots_bound
#print axioms forest_low_terminals_bound

end ProductionTreeBounds
