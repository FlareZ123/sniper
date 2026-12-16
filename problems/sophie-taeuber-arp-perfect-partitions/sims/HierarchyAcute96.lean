import Std

namespace HierarchyAcute96

-- C: acute corners of leaves; L: leaves with at most four sides;
-- N: internal nodes; S: branching surplus; H: interior hexagonal children.
theorem nonbinary_surplus (r C L N S : Nat)
    (hc : C <= r + 2 * L) (hn : 2 * N <= C)
    (hs : r = N + S + 1) : r <= 2 * S + 2 * L + 2 := by
  omega

theorem interior_hex_budget (r C L N H : Nat)
    (hc : C <= r + 2 * L) (ht : r - 1 + N <= C + H)
    (hr : 1 <= r) : N <= H + 2 * L + 1 := by
  omega

theorem branching_six (r C L N : Nat)
    (hc : C <= r + 2 * L) (ht : r - 1 + N <= C)
    (hr : 1 <= r) (hb : r <= 5 * N + 1) : r <= 10 * L + 6 := by
  omega

theorem branching_bound (r C L N b : Nat)
    (hc : C <= r + 2 * L) (ht : r - 1 + N <= C)
    (hr : 1 <= r) (hb : r <= (b - 1) * N + 1) :
    r <= (b - 1) * (2 * L + 1) + 1 := by
  have hN : N <= 2 * L + 1 := by omega
  exact Nat.le_trans hb (Nat.add_le_add_right (Nat.mul_le_mul_left (b - 1) hN) 1)

theorem binary_bound (r C L N : Nat)
    (hc : C <= r + 2 * L) (hn : 2 * N <= C)
    (hr : r = N + 1) : r <= 2 * L + 2 := by
  omega

theorem exceptional_seven (r C L N E H : Nat)
    (hc : C <= r + 2 * L) (ht : r - 1 + N <= C + H)
    (hr : 1 <= r) (he : H <= E) : N <= E + 2 * L + 1 := by
  omega

theorem large_population_low_sides (r L S : Nat)
    (h : r <= 2 * S + 2 * L + 2) (hs : 4 * S + 4 <= r) : r <= 4 * L := by
  omega

theorem bounded_surplus_branching (S k : Nat) (hk : k - 2 <= S) : k <= S + 2 := by
  omega

theorem all_boundary_minimum (k b i h A P : Nat)
    (hk : k = b + i) (hi : i <= h + A) (ha : b + A <= P) : k <= h + P := by
  omega

end HierarchyAcute96
#print axioms HierarchyAcute96.nonbinary_surplus
#print axioms HierarchyAcute96.interior_hex_budget
#print axioms HierarchyAcute96.branching_six
#print axioms HierarchyAcute96.branching_bound
#print axioms HierarchyAcute96.binary_bound
#print axioms HierarchyAcute96.exceptional_seven
#print axioms HierarchyAcute96.large_population_low_sides
#print axioms HierarchyAcute96.bounded_surplus_branching
#print axioms HierarchyAcute96.all_boundary_minimum
