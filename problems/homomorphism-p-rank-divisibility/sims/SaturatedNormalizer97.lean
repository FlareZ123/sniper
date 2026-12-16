import Std

namespace SaturatedNormalizer97

variable {X : Type} [DecidableEq X]

/-- The nonzero coordinates of the sum of two distinct coordinate vectors. -/
def pairMark (a b x : X) : Bool := (decide (x = a) != decide (x = b))

theorem pairMark_true_iff {a b x : X} (hab : a ≠ b) :
    pairMark a b x = true <-> x = a \/ x = b := by
  by_cases ha : x = a <;> by_cases hb : x = b
  · exact False.elim (hab (ha.symm.trans hb))
  · simp [pairMark, ha, hab]
  · simp [pairMark, hb, Ne.symm hab]
  · simp [pairMark, ha, hb]

/-- Fixing the binary sum of a moved pair forces preservation of that pair. -/
theorem fixed_pair_forces_orbit_two {a b : X} (hab : a ≠ b) (p : X -> X)
    (hfix : forall x, pairMark a b (p x) = pairMark a b x) :
    (p a = a \/ p a = b) /\ (p b = a \/ p b = b) := by
  constructor
  · apply (pairMark_true_iff hab).mp
    rw [hfix]
    exact (pairMark_true_iff hab).mpr (Or.inl rfl)
  · apply (pairMark_true_iff hab).mp
    rw [hfix]
    exact (pairMark_true_iff hab).mpr (Or.inr rfl)

/-- A two-point swap. -/
def swap (a b x : X) : X := if x = a then b else if x = b then a else x

theorem swap_left (a b : X) : swap a b a = b := by simp [swap]

theorem swap_right {a b : X} (hab : a ≠ b) : swap a b b = a := by
  simp [swap, Ne.symm hab]

theorem swap_other {a b x : X} (ha : x ≠ a) (hb : x ≠ b) : swap a b x = x := by
  simp [swap, ha, hb]

/-- Swaps sharing exactly one point do not commute. -/
theorem shared_point_noncommuting {a b c : X} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) : exists x, swap a b (swap a c x) ≠ swap a c (swap a b x) := by
  refine ⟨a, ?_⟩
  rw [swap_left, swap_left, swap_other (Ne.symm hac) (Ne.symm hbc), swap_other (Ne.symm hab) hbc]
  exact Ne.symm hbc

/-- A product of disjoint nontrivial swaps moves all four indicated points. -/
theorem disjoint_product_moves_four {a b c d : X} (hab : a ≠ b) (hac : a ≠ c)
    (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    swap a b (swap c d a) ≠ a /\ swap a b (swap c d b) ≠ b /\
    swap a b (swap c d c) ≠ c /\ swap a b (swap c d d) ≠ d := by
  rw [swap_other hac had, swap_left, swap_other hbc hbd, swap_right hab,
      swap_left, swap_other (Ne.symm had) (Ne.symm hbd), swap_right hcd,
      swap_other (Ne.symm hac) (Ne.symm hbc)]
  exact ⟨Ne.symm hab, hab, Ne.symm hcd, hcd⟩

-- Residue comparisons in the critical orbit calculation, with n=8*m and m>=2.
theorem rank_four_symmetric_no_earlier (m : Nat) (hm : 2 <= m) :
    3 * (8*m) / 4 - 1 <= 7 * (8*m) / 8 - 2 := by omega

theorem rank_four_paired_no_earlier (m : Nat) :
    3 * (8*m) / 4 - 1 <= 3 * (8*m) / 4 := by omega

theorem first_saving_dimension_four : (6+1)*16-(16/4+1) = 107 := by decide

#print axioms pairMark_true_iff
#print axioms fixed_pair_forces_orbit_two
#print axioms shared_point_noncommuting
#print axioms disjoint_product_moves_four
#print axioms rank_four_symmetric_no_earlier
#print axioms rank_four_paired_no_earlier
#print axioms first_saving_dimension_four

end SaturatedNormalizer97
