import Lean

/--
If every assignment of the three extension vertices to three pairwise-disjoint
(r-1)-sets gives an original matching inequality, summing the six permutations
bounds the sum of all nine link values by six times the original RHS.
This is the finite arithmetic core of the averaged-link projection.
-/
theorem sum_nine_link_values_le
    (D : Nat)
    (x00 x01 x02 x10 x11 x12 x20 x21 x22 : Nat)
    (h012 : x00 + x11 + x22 <= 2 * D)
    (h021 : x00 + x12 + x21 <= 2 * D)
    (h102 : x01 + x10 + x22 <= 2 * D)
    (h120 : x01 + x12 + x20 <= 2 * D)
    (h201 : x02 + x10 + x21 <= 2 * D)
    (h210 : x02 + x11 + x20 <= 2 * D) :
    x00 + x01 + x02 + x10 + x11 + x12 + x20 + x21 + x22 <= 6 * D := by
  omega

/-- The sum of the three averaged link values is at most 2D. -/
theorem averaged_link_matching_bound
    (D : Nat)
    (x00 x01 x02 x10 x11 x12 x20 x21 x22 : Nat)
    (h012 : x00 + x11 + x22 <= 2 * D)
    (h021 : x00 + x12 + x21 <= 2 * D)
    (h102 : x01 + x10 + x22 <= 2 * D)
    (h120 : x01 + x12 + x20 <= 2 * D)
    (h201 : x02 + x10 + x21 <= 2 * D)
    (h210 : x02 + x11 + x20 <= 2 * D) :
    x00 + x01 + x02 + x10 + x11 + x12 + x20 + x21 + x22 <= 6 * D := by
  exact sum_nine_link_values_le D x00 x01 x02 x10 x11 x12 x20 x21 x22
    h012 h021 h102 h120 h201 h210
