import Std

namespace CycleFlux99

-- The endpoint strictness for the independent review of A53's coefficient test.
theorem pow3_ge (k : Nat) : 5 <= (3 : Nat) ^ (4+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    simp only [Nat.add_succ, Nat.pow_succ]
    omega

theorem coefficient_strict (k : Nat) : 4 * (2 : Nat) ^ (4+k) < (3 : Nat) ^ (4+k) + 5 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := pow3_ge k
    simp only [Nat.add_succ, Nat.pow_succ]
    omega

-- Abstract cancellation of the two reciprocal norm inequalities. These are
-- the exact ordered-field algebraic implications, instantiated here over Rat.
theorem reciprocal_bound (R L U V : Rat) (hU : 0 < U) (hV : 0 < V)
    (hL : 0 <= L) (h1 : R * U <= L * V) (h2 : R * V <= L * U) : R <= L := by
  by_cases hRL : R <= L
  · exact hRL
  · have h := Rat.not_le.mp hRL
    have t1 := Rat.mul_lt_mul_of_pos_right h hU
    have t2 := Rat.mul_lt_mul_of_pos_right h hV
    rcases Rat.le_total (a:=U) (b:=V) with uv | vu
    · exact False.elim ((Rat.not_le.mpr t2) (Rat.le_trans h2 (Rat.mul_le_mul_of_nonneg_left uv hL)))
    · exact False.elim ((Rat.not_le.mpr t1) (Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_left vu hL)))

theorem reciprocal_equality (L U V : Rat) (hL : 0 < L)
    (h1 : L * U <= L * V) (h2 : L * V <= L * U) : U = V := by
  exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h1 hL) (Rat.le_of_mul_le_mul_left h2 hL)

-- If the two row/column summands at an edge are equal and the singular
-- equations hold, every powered magnitude is forced to r/2.
theorem edge_rigidity (a r x y : Rat) (hr : 0 < r)
    (hx : 0 < x) (hy : 0 < y)
    (h1 : 2 * a * x = r * y) (h2 : 2 * a * y = r * x) : 2 * a = r := by
  have hpos : 0 < 2 * a := by
    have hp := Rat.mul_pos hr hy
    rw [<- h1] at hp
    exact (Rat.mul_pos_iff_of_pos_right hx).mp hp
  have t1 : (2 * a) * (2 * a) * x = r * r * x := by
    calc
      (2 * a) * (2 * a) * x = (2 * a) * ((2 * a) * x) := Rat.mul_assoc _ _ _
      _ = (2 * a) * (r * y) := by rw [h1]
      _ = r * ((2 * a) * y) := by rw [<- Rat.mul_assoc, Rat.mul_comm (2*a) r, Rat.mul_assoc]
      _ = r * (r * x) := by rw [h2]
      _ = r * r * x := (Rat.mul_assoc _ _ _).symm
  have t2 : (2 * a) * (2 * a) = r * r := by
    apply Rat.le_antisymm
    · apply Rat.le_of_mul_le_mul_right (c:=x) _ hx
      rw [t1]; exact Rat.le_refl
    · apply Rat.le_of_mul_le_mul_right (c:=x) _ hx
      rw [t1]; exact Rat.le_refl
  apply Rat.le_antisymm
  · by_cases hle : 2*a <= r
    · exact hle
    · have h := Rat.not_le.mp hle
      have u := Rat.mul_lt_mul_of_pos_right h hr
      have v := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt h) (Rat.le_of_lt hpos)
      exact False.elim ((Rat.not_le.mpr u) (Rat.le_trans v (by rw [t2]; exact Rat.le_refl)))
  · by_cases hle : r <= 2*a
    · exact hle
    · have h := Rat.not_le.mp hle
      have u := Rat.mul_lt_mul_of_pos_right h hpos
      have v := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt h) (Rat.le_of_lt hr)
      exact False.elim ((Rat.not_le.mpr u) (Rat.le_trans v (by rw [t2]; exact Rat.le_refl)))

-- Additive phase-closure telescope (with an arbitrary rational lift of
-- the phases); the real/complex exponential instantiation is analytic.
def phases (d : Rat) : List Rat -> Rat -> Rat
  | [], s => s
  | a :: as, s => phases d as (s + d - a)

def increments (d : Rat) : List Rat -> Rat
  | [] => 0
  | a :: as => (d-a) + increments d as

theorem phases_closed (d : Rat) (as : List Rat) (s : Rat) :
    phases d as s = s + increments d as := by
  induction as generalizing s with
  | nil => simp [phases, increments, Rat.add_zero]
  | cons a as ih =>
    simp only [phases, increments]
    rw [ih]
    simp only [Rat.sub_eq_add_neg, Rat.add_assoc]

#print axioms pow3_ge
#print axioms coefficient_strict
#print axioms reciprocal_bound
#print axioms reciprocal_equality
#print axioms edge_rigidity
#print axioms phases_closed

end CycleFlux99
