import Std

/-! Arithmetic and entrywise algebra for a prime-wheel forest reduction.
The determinant argument in the accompanying note uses ordinary integral
row subtraction and cofactor expansion. The declarations below check
its arithmetic and entrywise cancellation, not an imported determinant.
-/
namespace WheelForest92

theorem three_terms_exact_steps {a b x y z h : Nat}
    (hax : a ≤ x) (hxy : x < y) (hyz : y < z) (hzb : z ≤ b)
    (hspan : b - a < 3 * h)
    (hdy : h ∣ y - x) (hdz : h ∣ z - y) :
    y = x + h ∧ z = y + h := by
  obtain ⟨i, hi⟩ := hdy
  obtain ⟨j, hj⟩ := hdz
  have hip : 0 < i := by
    rcases Nat.eq_zero_or_pos i with hz | hp
    · subst i; simp at hi; omega
    · exact hp
  have hjp : 0 < j := by
    rcases Nat.eq_zero_or_pos j with hz | hp
    · subst j; simp at hj; omega
    · exact hp
  have hsum : h * (i + j) < 3 * h := by
    rw [Nat.mul_add]
    omega
  have hij : i + j < 3 := by
    by_cases hn : i + j < 3
    · exact hn
    · have hge : 3 ≤ i + j := by omega
      have hm := Nat.mul_le_mul_left h hge
      rw [Nat.mul_comm h 3] at hm
      omega
  have hi1 : i = 1 := by omega
  have hj1 : j = 1 := by omega
  rw [hi1, Nat.mul_one] at hi
  rw [hj1, Nat.mul_one] at hj
  omega

theorem three_terms_one_divisible_three {x h : Nat}
    (hh : h % 3 ≠ 0) :
    x % 3 = 0 ∨ (x+h) % 3 = 0 ∨ (x+h+h) % 3 = 0 := by
  have hm1 : (x+h) % 3 = (x % 3 + h % 3) % 3 := Nat.add_mod x h 3
  have hm2 : (x+h+h) % 3 = ((x+h) % 3 + h % 3) % 3 := Nat.add_mod (x+h) h 3
  rw [hm1] at hm2
  by_cases hx : x % 3 = 0
  · exact Or.inl hx
  · have hx' : x % 3 = 1 ∨ x % 3 = 2 := by omega
    have hh' : h % 3 = 1 ∨ h % 3 = 2 := by omega
    rcases hx' with h1 | h1 <;> rcases hh' with h2 | h2 <;>
      simp [h1,h2] at hm1 hm2 <;> omega

theorem wheel_three_excludes_three {a b x y z h : Nat}
    (hax : a ≤ x) (hxy : x < y) (hyz : y < z) (hzb : z ≤ b)
    (hspan : b - a < 3 * h) (hh : h % 3 ≠ 0)
    (hdy : h ∣ y - x) (hdz : h ∣ z - y)
    (hx : x % 3 ≠ 0) (hy : y % 3 ≠ 0) (hz : z % 3 ≠ 0) : False := by
  obtain ⟨h1,h2⟩ := three_terms_exact_steps hax hxy hyz hzb hspan hdy hdz
  subst y; subst z
  rcases three_terms_one_divisible_three hh (x := x) with h | h | h
  · exact hx h
  · exact hy h
  · exact hz h

-- For an order twice the lower order, exact-span mutual arcs and the
-- prime wheel force the same two possible prime supports.
theorem double_step_midpoint_composite {x h : Nat}
    (hh : h % 3 ≠ 0) (hx : x % 3 ≠ 0) (hy : (x+h+h) % 3 ≠ 0) :
    (x+h) % 3 = 0 := by
  rcases three_terms_one_divisible_three hh (x := x) with h | h | h
  · exact False.elim (hx h)
  · exact h
  · exact False.elim (hy h)

-- If a forest column has just the row v and its parent p, the elementary
-- row subtraction makes it a standard basis column.  This is the exact
-- entrywise identity used in the integral leaf-contraction proof.
def rowSub {α β : Type} [DecidableEq α]
    (A : α → β → Int) (p v : α) : α → β → Int :=
  fun i j => if i = p then A p j - A v j else A i j

theorem row_sub_unique_parent_column {α β : Type} [DecidableEq α]
    (A : α → β → Int) (p v : α) (c : β) (hpv : p ≠ v)
    (hcol : ∀ i, A i c = if i = v ∨ i = p then 1 else 0) :
    ∀ i, rowSub A p v i c = if i = v then 1 else 0 := by
  intro i
  by_cases hip : i = p
  · subst i
    simp [rowSub, hcol, hpv]
  · by_cases hiv : i = v
    · subst i; simp [rowSub, hcol, Ne.symm hpv]
    · simp [rowSub, hcol, hip, hiv]

-- A second forest column whose child and parent are different from the
-- removed row is unchanged except for deletion of that row/column.
theorem row_sub_preserves_column_if_child_zero {α β : Type} [DecidableEq α]
    (A : α → β → Int) (p v : α) (c : β) (hv : A v c = 0) :
    ∀ i, rowSub A p v i c = A i c := by
  intro i; by_cases h : i = p
  · subst i; simp [rowSub,hv]
  · simp [rowSub,h]

def paritySign (d : Nat) : Int := if d % 2 = 0 then 1 else -1

theorem parity_sign_successor (d : Nat) : paritySign (d+1) = -paritySign d := by
  unfold paritySign
  split <;> split <;> omega

def basinCoeff {α : Type} [DecidableEq α]
    (root : α → Option α) (depth : α → Nat) (u y : α) : Int :=
  if root y = some u then paritySign (depth y) else 0

theorem basin_edge_cancellation {α : Type} [DecidableEq α]
    (root : α → Option α) (depth : α → Nat) (u p v : α)
    (hr : root v = root p) (hd : depth v = depth p + 1) :
    basinCoeff root depth u v + basinCoeff root depth u p = 0 := by
  simp only [basinCoeff, hr, hd, parity_sign_successor]
  split <;> omega

-- Exact sign of a root-to-exit path of length d when every edge flips a
-- binary half label. This checks the algebraic recurrence; induction along
-- a graph path in the note supplies the recurrence hypothesis.
theorem half_step_sign (d : Nat) (rootHalf parentHalf childHalf : Int)
    (hc : childHalf = -parentHalf)
    (hp : rootHalf * parentHalf = paritySign d) :
    rootHalf * childHalf = paritySign (d+1) := by
  rw [hc, Int.mul_neg, hp, parity_sign_successor]

#print axioms three_terms_exact_steps
#print axioms wheel_three_excludes_three
#print axioms double_step_midpoint_composite
#print axioms row_sub_unique_parent_column
#print axioms row_sub_preserves_column_if_child_zero
#print axioms parity_sign_successor
#print axioms basin_edge_cancellation
#print axioms half_step_sign
end WheelForest92
