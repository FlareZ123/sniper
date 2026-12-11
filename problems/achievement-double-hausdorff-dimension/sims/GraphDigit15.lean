import Std

namespace GraphDigit15

-- A path in the equal-weight edge graph, with parity of its length.
inductive Walk (e : Nat → Nat → Prop) : Nat → Nat → Bool → Prop where
  | nil (u : Nat) : Walk e u u false
  | step {u v w : Nat} {b : Bool} (h : e u v) (p : Walk e v w b) :
      Walk e u w (!b)

-- Equal edge observations imply alternating differences along every walk.
theorem walk_difference {e : Nat → Nat → Prop} (d : Nat → Int)
    (hd : ∀ u v, e u v → d u + d v = 0)
    {u v : Nat} {b : Bool} (p : Walk e u v b) :
    d u = if b then -d v else d v := by
  induction p with
  | nil => simp
  | @step u v w b he hp ih =>
    have h := hd u v he
    cases b <;> simp_all <;> omega

-- An odd closed walk, or one pinned vertex, kills the entire component kernel.
theorem odd_walk_zero {e : Nat → Nat → Prop} (d : Nat → Int)
    (hd : ∀ u v, e u v → d u + d v = 0)
    {u : Nat} (p : Walk e u u true) : d u = 0 := by
  have h := walk_difference d hd p
  simp at h
  omega

theorem propagate_zero {e : Nat → Nat → Prop} (d : Nat → Int)
    (hd : ∀ u v, e u v → d u + d v = 0)
    {u v : Nat} {b : Bool} (p : Walk e u v b) (h : d v = 0) : d u = 0 := by
  have h' := walk_difference d hd p
  cases b <;> simp_all

-- The two unequal positive weights encode the two binary bits injectively.
theorem unequal_binary_injective (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hab : a ≠ b) (x y x' y' : Nat)
    (hx : x ≤ 1) (hy : y ≤ 1) (hx' : x' ≤ 1) (hy' : y' ≤ 1)
    (h : a*x + b*y = a*x' + b*y') : x = x' ∧ y = y' := by
  have hx0 : x = 0 ∨ x = 1 := by omega
  have hy0 : y = 0 ∨ y = 1 := by omega
  have hx1 : x' = 0 ∨ x' = 1 := by omega
  have hy1 : y' = 0 ∨ y' = 1 := by omega
  rcases hx0 with rfl | rfl <;> rcases hy0 with rfl | rfl <;>
    rcases hx1 with rfl | rfl <;> rcases hy1 with rfl | rfl <;>
    simp_all <;> omega

-- Complementing the second color changes edge sums into differences.
theorem reflection_edge (k x y x' y' : Int) :
    x + y = x' + y' ↔ x - (k-y) = x' - (k-y') := by omega

-- After reflection on one color, every edge observation determines an edge
-- difference. Connected components then determine the vector up to translation.
inductive Reach (e : Nat → Nat → Prop) : Nat → Nat → Prop where
  | nil (u : Nat) : Reach e u u
  | step {u v w : Nat} (h : e u v) (p : Reach e v w) : Reach e u w

theorem constant_difference {e : Nat → Nat → Prop} (x y : Nat → Int)
    (he : ∀ u v, e u v → x u - x v = y u - y v)
    {u v : Nat} (p : Reach e u v) : x u - y u = x v - y v := by
  induction p with
  | nil => rfl
  | @step u v w h p ih => have h' := he u v h; omega

-- A normalized nonnegative vector (with a zero coordinate) is the unique
-- representative of its translation orbit, even for an arbitrary index type.
theorem normalized_unique {α : Type} (x y : α → Int)
    (hx : ∀ i, 0 ≤ x i) (hy : ∀ i, 0 ≤ y i)
    (hx0 : ∃ i, x i = 0) (hy0 : ∃ i, y i = 0)
    (c : Int) (h : ∀ i, x i = y i + c) : x = y := by
  obtain ⟨i, hi⟩ := hx0
  obtain ⟨j, hj⟩ := hy0
  have hi' := h i
  have hj' := h j
  have hyi := hy i
  have hxj := hx j
  have hc : c = 0 := by omega
  funext t
  have ht := h t
  omega

-- In the binary case a nontrivial translation equivalence class consists
-- exactly of the all-zero and all-one vectors after reflection.
theorem binary_translation_nonzero {α : Type} (x y : α → Int)
    (hx : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (hy : ∀ i, 0 ≤ y i ∧ y i ≤ 1)
    (c : Int) (hc : c ≠ 0) (h : ∀ i, x i = y i + c) :
    ((∀ i, x i = 1 ∧ y i = 0) ∨ (∀ i, x i = 0 ∧ y i = 1)) := by
  by_cases hp : 0 < c
  · left
    intro i
    have hi := h i
    have hxi := hx i
    have hyi := hy i
    omega
  · right
    intro i
    have hi := h i
    have hxi := hx i
    have hyi := hy i
    omega

-- Exact arithmetic at the only small exceptional case v=2, and the bound
-- for v>=3 used to compare binary entropy to ternary support.
theorem v2_support : (3^2 - 2^2 : Nat)^2 ≤ 3^3 := by decide

theorem pow_ratio_ge (v : Nat) (hv : 3 ≤ v) : 27 * 4^v ≥ 64 * 3^v := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hv
  rw [Nat.pow_add, Nat.pow_add]
  have h : 3^j ≤ 4^j := Nat.pow_le_pow_left (by decide) j
  simp at *
  omega

theorem tail_slope_bound (v : Nat) : 3^v ≤ 4^v :=
  Nat.pow_le_pow_left (by decide) v

-- Number of words with at least one zero, by choosing the first symbol.
-- The recurrence is algebraic; the orbit count uses the bijection above.
def zeroWords (k : Nat) : Nat → Nat
  | 0 => 0
  | v+1 => (k+1)^v + k * zeroWords k v

theorem zeroWords_add (k v : Nat) : zeroWords k v + k^v = (k+1)^v := by
  induction v with
  | zero => simp [zeroWords]
  | succ v ih =>
    simp only [zeroWords, Nat.pow_succ]
    calc
      (k + 1)^v + k * zeroWords k v + k^v * k =
          (k + 1)^v + k * (zeroWords k v + k^v) := by
            rw [Nat.mul_add, Nat.mul_comm k (k^v), Nat.add_assoc]
      _ = (k+1)^v * (k+1) := by rw [ih, Nat.mul_comm k, Nat.mul_add]; simp [Nat.add_comm]

theorem zeroWords_formula (k v : Nat) : zeroWords k v = (k+1)^v - k^v := by
  have h := zeroWords_add k v
  omega

#print axioms walk_difference
#print axioms odd_walk_zero
#print axioms propagate_zero
#print axioms unequal_binary_injective
#print axioms reflection_edge
#print axioms constant_difference
#print axioms normalized_unique
#print axioms binary_translation_nonzero
#print axioms v2_support
#print axioms pow_ratio_ge
#print axioms tail_slope_bound
#print axioms zeroWords_add
#print axioms zeroWords_formula

end GraphDigit15
