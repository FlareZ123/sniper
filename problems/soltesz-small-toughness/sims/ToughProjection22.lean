import Std

namespace ToughProjection22

-- Only arithmetic kernels; the graph-theoretic lemmas are in the manuscript.
theorem union_deficit_disjoint (u q : Nat) (h : u + q = 1) : u = 0 ∨ u = 1 := by omega

theorem isolated_overlap (u i q : Nat) (h : u + i + q = 0) : u = 0 ∧ i = 0 ∧ q = 0 := by omega

theorem unique_defect (x y z : Nat) (h : x + y + z = 1) (hx : x > 0) : x = 1 ∧ y = 0 ∧ z = 0 := by omega

theorem incidence_tree_count (k r t c : Nat) (h : c + 1 = k * (r + t)) : c + 1 = k * r + k * t := by
  simpa [Nat.mul_add] using h

theorem low_singleton_impossible (k d : Nat) (hk : k ≥ 2) (hd : d ≤ k + 1) (hb : d ≥ 2 * k) : False := by omega

theorem reverse_compression_excess (q arcs bound : Nat) (hq : q ≥ 1) (ha : arcs ≥ 2*q) (hb : bound ≤ 2*q-1) : arcs > bound := by omega

theorem quotient_excess (k p h a : Nat) (hk : k ≥ 2) (hp : p ≥ 1) (hh : h < k) (ha : a + h ≥ k*p) : a ≥ 2*p-1 := by
  have hm : 0 ≤ (k-2)*(p-1) := Nat.zero_le _
  have he : k*p = (k-2)*(p-1) + k + 2*p - 2 := by
    have h1 : k = (k-2)+2 := by omega
    have h2 : p = (p-1)+1 := by omega
    calc
      k*p = ((k-2)+2)*((p-1)+1) := by conv => lhs; rw [h1,h2]
      _ = _ := by simp [Nat.add_mul, Nat.mul_add]; omega
  omega

theorem three_crossings (r i u q : Nat) (hr : r = i+u+q) (hr2 : r ≤ 2) (hi : i > 0) (hu : u > 0) : r = 2 ∧ i = 1 ∧ u = 1 ∧ q = 0 := by omega

theorem isolated_cut_edge_bound (k h m : Nat) (hh : h ≥ k) (hm : m ≥ 3*h) : m ≥ 3*k := by omega

#print axioms union_deficit_disjoint
#print axioms isolated_overlap
#print axioms unique_defect
#print axioms incidence_tree_count
#print axioms low_singleton_impossible
#print axioms reverse_compression_excess
#print axioms quotient_excess
#print axioms three_crossings
#print axioms isolated_cut_edge_bound

end ToughProjection22
