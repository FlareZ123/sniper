import Lean

theorem bipartite_ratio (k t : Rat) (ht : 1 <= t) (hk : t <= k) :
    (k-t)*(k-t+2) <= k*(k+1) := by
  have h1 : 0 <= t-1 := (Rat.le_iff_sub_nonneg 1 t).mp ht
  have h2 : 0 <= k-t := (Rat.le_iff_sub_nonneg t k).mp hk
  have h3 : 0 <= k := by grind
  have h4 : 0 <= (t-1)*(2*(k-t)+t+1) := Rat.mul_nonneg h1 (by grind)
  have he : k*(k+1)-(k-t)*(k-t+2) = (t-1)*(2*(k-t)+t+1)+k+1 := by grind
  have h5 : 0 <= k*(k+1)-(k-t)*(k-t+2) := by rw [he]; grind
  exact (Rat.le_iff_sub_nonneg _ _).mpr h5

#print axioms bipartite_ratio
