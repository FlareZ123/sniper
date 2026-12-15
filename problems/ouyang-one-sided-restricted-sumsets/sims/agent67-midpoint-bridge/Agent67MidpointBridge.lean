import Lean

/-
  Exact algebraic core of the direct n=16 frontier search.
  The native search groups the new cross-differences y - t by sign.
  For fixed y, the only nontrivial collisions are the involution
      t |-> 2*y - t,
  equivalently the midpoint relation 2*y = t + t'.
-/

def reflectAt (y t : Int) : Int := 2 * y - t

theorem reflect_involutive (y t : Int) :
    reflectAt y (reflectAt y t) = t := by
  unfold reflectAt
  exact Int.sub_sub_self (2 * y) t

theorem reflect_as_add (y t : Int) :
    reflectAt y t = y + (y - t) := by
  unfold reflectAt
  rw [Int.two_mul]
  exact Int.add_sub_assoc y y t

theorem reflected_difference_is_opposite (y t : Int) :
    y - reflectAt y t = -(y - t) := by
  rw [reflect_as_add]
  rw [← Int.sub_sub]
  simp

theorem reflect_eq_iff_midpoint (y t u : Int) :
    reflectAt y t = u <-> y + y = t + u := by
  unfold reflectAt
  constructor
  · intro h
    have h' := (Int.sub_eq_iff_eq_add).mp h
    simpa [Int.two_mul, Int.add_comm] using h'
  · intro h
    apply (Int.sub_eq_iff_eq_add).mpr
    simpa [Int.two_mul, Int.add_comm] using h

theorem midpoint_partner_unique (y t u v : Int)
    (hu : y + y = t + u) (hv : y + y = t + v) : u = v := by
  have h : t + u = t + v := hu.symm.trans hv
  exact Int.add_left_cancel h

theorem reflect_fixed_iff (y t : Int) :
    reflectAt y t = t <-> y = t := by
  rw [reflect_eq_iff_midpoint]
  constructor
  · intro h
    have h' : (2 : Int) * y = 2 * t := by
      simpa [Int.two_mul] using h
    exact Int.eq_of_mul_eq_mul_left (by decide) h'
  · intro h
    rw [h]

theorem symmetric_hit_is_reflection_invariant
    (D : Int -> Prop) (hD : forall z, D z -> D (-z))
    (y t : Int) (ht : D (y - t)) : D (y - reflectAt y t) := by
  rw [reflected_difference_is_opposite]
  exact hD (y - t) ht

theorem symmetric_hit_iff_reflection
    (D : Int -> Prop) (hD : forall z, D z -> D (-z))
    (y t : Int) : D (y - t) <-> D (y - reflectAt y t) := by
  constructor
  · exact symmetric_hit_is_reflection_invariant D hD y t
  · intro h
    have h' := symmetric_hit_is_reflection_invariant D hD y (reflectAt y t) h
    simpa [reflect_involutive] using h'

theorem no_fixed_point_when_y_not_t (y t : Int) (hyt : y ≠ t) :
    reflectAt y t ≠ t := by
  intro h
  exact hyt ((reflect_fixed_iff y t).mp h)

theorem midpoint_pairs_are_disjoint_at_shared_endpoint
    (y t u v : Int)
    (h1 : y + y = t + u) (h2 : y + y = t + v) : u = v :=
  midpoint_partner_unique y t u v h1 h2

theorem midpoint_pair_intersection
    (y t u v w : Int)
    (h1 : y + y = t + u) (h2 : y + y = v + w)
    (hshare : t = v \\or t = w \\or u = v \\or u = w) :
    (t = v ∧ u = w) \\or (t = w ∧ u = v) := by
  rcases hshare with h | h | h | h
  · left
    constructor
    · exact h
    · exact midpoint_partner_unique y t u w h1 (by simpa [h] using h2)
  · right
    constructor
    · exact h
    · have h2' : y + y = t + v := by
        calc
          y + y = v + t := by simpa [h] using h2
          _ = t + v := Int.add_comm v t
      exact midpoint_partner_unique y t u v h1 h2'
  · right
    constructor
    · have hh : t + u = u + w := h1.symm.trans (by simpa [h] using h2)
      have hh' : u + t = u + w := by simpa [Int.add_comm] using hh
      exact Int.add_left_cancel hh'
    · exact h
  · left
    constructor
    · have hh : t + u = v + u := h1.symm.trans (by simpa [h] using h2)
      have hh' : u + t = u + v := by simpa [Int.add_comm] using hh
      exact Int.add_left_cancel hh'
    · exact h

theorem determinant_bound_seven_rows (j : Nat) (hj : j <= 5) :
    7 * 2 ^ j <= 224 := by
  have hp : 2 ^ j <= 2 ^ 5 := Nat.pow_le_pow_right (by decide) hj
  have hm := Nat.mul_le_mul_left 7 hp
  simpa using hm

theorem determinant_bound_below_first_large_prime : 224 < 257 := by
  decide

theorem seven_start_pair_count : 7 * 6 / 2 = 21 := by
  decide
