import Lean

/-
The high/low-center counting step in Agent 93's disjoint-triple lift.
For two component boundaries Q,R among six centers, q=|Q|, r=|R|,
c=|Q ∩ R|. Inclusion-exclusion and |Q ∪ R| ≤ 6 give
q+r ≤ 6+c. Every center in Q ∩ R is high. A low center in Q
cannot belong to R, so the number low of low centers in Q is at
most |Q \\ R| = q-c. The graph-theoretic premises are established
in the manuscript; the arithmetic consequences below are kernel checked.
-/

set_option autoImplicit false

theorem dunkl_boundary_intersection_ge_two
    (q r c : Nat)
    (hq : 4 <= q)
    (hr : 4 <= r)
    (hunion : q + r <= 6 + c) :
    2 <= c := by
  omega

theorem dunkl_low_centers_per_component_le_two
    (q r c low : Nat)
    (hr : 4 <= r)
    (hunion : q + r <= 6 + c)
    (hlow : low <= q - c) :
    low <= 2 := by
  omega

theorem dunkl_no_third_low_center_on_Q
    (q r c : Nat)
    (hq : 4 <= q)
    (hr : 4 <= r)
    (hunion : q + r <= 6 + c)
    (hthree : 3 <= q - c) :
    False := by
  have hc : 2 <= c := dunkl_boundary_intersection_ge_two q r c hq hr hunion
  omega

#print axioms dunkl_boundary_intersection_ge_two
#print axioms dunkl_low_centers_per_component_le_two
#print axioms dunkl_no_third_low_center_on_Q
