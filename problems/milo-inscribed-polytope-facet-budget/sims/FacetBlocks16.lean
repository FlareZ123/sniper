import Std

namespace FacetBlocks16

-- Unit-vector distance identity reduces the spherical net step to this inequality.
theorem net_dot (distSq dot deltaSq : Rat)
    (h : distSq = 2 - 2*dot) (hd : distSq <= deltaSq) :
    1 - deltaSq/2 <= dot := by
  grind

-- One block radius is sqrt(d/n); the sum of all squared radii is one.
theorem budget_add (x y a b : Rat) (hx : x <= a) (hy : y <= b) :
    x+y <= a+b := by grind

theorem sum_ratio (ds : List Rat) (n : Rat) :
    (ds.map (fun d => d/n)).sum = ds.sum/n := by
  induction ds with
  | nil => simp [Rat.div_def]
  | cons d ds ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]

theorem block_sum_le (ps : List (Rat × Rat)) (n : Rat)
    (h : ∀ p ∈ ps, p.1 <= p.2/n) :
    (ps.map Prod.fst).sum <= ((ps.map Prod.snd).map (fun d => d/n)).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem block_norm_budget (ps : List (Rat × Rat)) (n : Rat)
    (h : ∀ p ∈ ps, p.1 <= p.2/n) (hs : (ps.map Prod.snd).sum = n) (hn : 0 < n) :
    (ps.map Prod.fst).sum <= 1 := by
  have hh := block_sum_le ps n h
  rw [sum_ratio, hs, Rat.div_def, Rat.mul_inv_cancel n (by grind)] at hh
  exact hh

-- Additive facet count for q blocks, with q*d <= n.
theorem facet_budget (q d n f k : Nat) (hq : q*d <= n) (hk : k <= d*f) :
    q*k <= n*f := by
  calc
    q*k <= q*(d*f) := Nat.mul_le_mul_left q hk
    _ = (q*d)*f := (Nat.mul_assoc q d f).symm
    _ <= n*f := Nat.mul_le_mul_right f hq

-- Balanced simplex blocks: one extra facet per block.
theorem simplex_budget (n q N : Nat) (hq : q <= N-n) (hn : n <= N) : n+q <= N := by
  omega

end FacetBlocks16
#print axioms FacetBlocks16.net_dot
#print axioms FacetBlocks16.budget_add
#print axioms FacetBlocks16.sum_ratio
#print axioms FacetBlocks16.block_sum_le
#print axioms FacetBlocks16.block_norm_budget
#print axioms FacetBlocks16.facet_budget
#print axioms FacetBlocks16.simplex_budget
