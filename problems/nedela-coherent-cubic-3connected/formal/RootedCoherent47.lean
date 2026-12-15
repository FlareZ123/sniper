import Std

namespace RootedCoherent47

/-- Degree counting on A: A is a forest with c components, hence has a-c
    internal edges; cross counts the A-J edges. -/
theorem cubic_partition_degree_count
    (a j c k cross : Nat)
    (hc : c ≤ a)
    (hA : 3 * a = 2 * (a - c) + cross)
    (hJ : 3 * j = 2 * k + cross) :
    4 * j = (a + j) + 2 * c + 2 * k := by
  omega

/-- At order 2 mod 4, the stable two-component case and the one-J-edge
    case are both excluded by cubic degree counting. -/
theorem stable_order_two_mod_four_is_coherent
    (a j c k cross : Nat)
    (hc : c ≤ a)
    (hA : 3 * a = 2 * (a - c) + cross)
    (hJ : 3 * j = 2 * k + cross)
    (hn : (a + j) % 4 = 2)
    (hstable : (c = 1 ∧ k = 0) ∨ (c = 1 ∧ k = 1) ∨ (c = 2 ∧ k = 0)) :
    c = 1 ∧ k = 0 := by
  have hcount := cubic_partition_degree_count a j c k cross hc hA hJ
  rcases hstable with h | h | h
  · exact h
  · omega
  · omega

/-- In the order-2-mod-4 coherent case, |J|=(|V|+2)/4. -/
theorem order_two_mod_four_decycling_size
    (a j c k cross : Nat)
    (hc : c ≤ a)
    (hA : 3 * a = 2 * (a - c) + cross)
    (hJ : 3 * j = 2 * k + cross)
    (hcoherent : c = 1 ∧ k = 0)
    (hn : (a + j) % 4 = 2) :
    j = (a + j + 2) / 4 := by
  have hcount := cubic_partition_degree_count a j c k cross hc hA hJ
  omega

/-- In the order-0-mod-4 coherent case, |J|=(|V|+4)/4. -/
theorem order_zero_mod_four_decycling_size
    (a j c k cross : Nat)
    (hc : c ≤ a)
    (hA : 3 * a = 2 * (a - c) + cross)
    (hJ : 3 * j = 2 * k + cross)
    (hcoherent : c = 1 ∧ k = 1)
    (hn : (a + j) % 4 = 0) :
    j = (a + j + 4) / 4 := by
  have hcount := cubic_partition_degree_count a j c k cross hc hA hJ
  omega

end RootedCoherent47

#print axioms RootedCoherent47.cubic_partition_degree_count
#print axioms RootedCoherent47.stable_order_two_mod_four_is_coherent
#print axioms RootedCoherent47.order_two_mod_four_decycling_size
#print axioms RootedCoherent47.order_zero_mod_four_decycling_size
