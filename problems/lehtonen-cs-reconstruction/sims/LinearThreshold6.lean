import Std
namespace LinearThreshold6
theorem triple_deficit (e n l d t : Nat)
    (he : e = l + d + t) (hn : n = l + 2*d + 3*t)
    (h : 2*e ≤ n) : l ≤ t := by omega
theorem two_triples_above_boundary (e n d t : Nat)
    (he : e = 1 + d + t) (hn : n = 1 + 2*d + 3*t)
    (h : 2*e < n) : 2 ≤ t := by omega
theorem one_triple_boundary (e n d t : Nat)
    (he : e = 1 + d + t) (hn : n = 1 + 2*d + 3*t)
    (h : 2*e = n) : t = 1 := by omega
theorem zero_singletons_boundary (e n d t : Nat)
    (he : e = d + t) (hn : n = 2*d + 3*t)
    (h : 2*e = n) : t = 0 := by omega
theorem one_surplus (e n d t : Nat)
    (he : e = d + t) (hn : n = 2*d + 3*t)
    (h : n = 2*e + 1) : t = 1 := by omega
theorem two_surplus (e n d t : Nat)
    (he : e = d + t) (hn : n = 2*d + 3*t)
    (h : 2*e+2 ≤ n) : 2 ≤ t := by omega
theorem slots_unit (e n l : Nat) (he : 2 ≤ e) (hn : 2*e ≤ n)
    (hn5 : 5 ≤ n) (hl : l < e) : l ≤ n-4 := by omega
theorem slots_two_promotions (e n l : Nat) (hn : 2*e ≤ n)
    (hl : l < e) (h2 : 2 ≤ l) : l ≤ n-3 := by omega
theorem boundary_third_letter (e n : Nat) (h : n=2*e) (hn : 5 ≤ n) : 3 ≤ e := by omega
theorem boundary_common_slot (e n : Nat) (h : n=2*e) (hn : 5 ≤ n) : 1 ≤ n-5 := by omega
theorem unique_repeat_disjoint (k n l : Nat) (hk : 3 ≤ k)
    (hn : 2*k ≤ n) (hl : l < k) : 4 ≤ n-l := by omega
theorem arity_reassembly (k r n s : Nat) (hk : 2 ≤ k)
    (hr : r+1=k) (hn : 2*k ≤ n) (hs : s ≤ r) : r+s ≤ n-2 := by omega
theorem boundary_bridge : (2+2+2 = 4+1+1) ∧ (4+1+1 = 3+2+1) := by decide
#print axioms triple_deficit
#print axioms two_triples_above_boundary
#print axioms one_triple_boundary
#print axioms zero_singletons_boundary
#print axioms one_surplus
#print axioms two_surplus
#print axioms slots_unit
#print axioms slots_two_promotions
#print axioms boundary_third_letter
#print axioms boundary_common_slot
#print axioms unique_repeat_disjoint
#print axioms arity_reassembly
#print axioms boundary_bridge
end LinearThreshold6
