import Std

namespace PackingStability50

-- A greedy minimum-degree part of size a has at least twice as many
-- crossing edges as internal missing pairs.
theorem part_charge (k e c b : Nat)
    (he : e+b=k) (hd : 2*k ≤ 2*e+c) : 2*b ≤ c := by omega

-- From aggregated pair counts and the balanced lower bound, obtain
-- the separate missing/crossing bounds and the edit-distance estimate.
theorem greedy_edit (edges balanced partCost missing cross : Nat)
    (hp : balanced ≤ partCost) (hc : 2*missing ≤ cross)
    (he : edges+missing = partCost+cross) :
    missing ≤ edges-balanced ∧ cross ≤ 2*(edges-balanced) ∧
      missing+cross ≤ 3*(edges-balanced) := by omega

-- Dominating disjoint closed neighborhoods: summing degree-plus-one
-- contributes at most 2q+h and gives the packing-size bound.
theorem packing_bound (p n q h : Nat) (hn : 0 < n)
    (hH : h ≤ n) (hp : p*n ≤ 2*q+h) : p ≤ (2*q+n)/n := by
  apply (Nat.le_div_iff_mul_le hn).2
  omega

-- If many cases require at least one witness, excess beyond one is
-- bounded by the aggregate budget plus the count of empty cases.
theorem witness_uniqueness (total empty single multi budget slack : Nat)
    (ht : total=empty+single+multi)
    (hb : single+2*multi ≤ budget) (hs : budget ≤ total+slack) :
    multi ≤ empty+slack := by omega

-- The exact block-twin comparison uses integer algebra; no graph
-- completeness or path-counting assumption is hidden in this identity.
theorem block_twin_identity (p L H mixed : Int) :
    2*mixed+(p-1)*L+p*(p-1) - (p*(L+H-1)+mixed)
      = mixed-L-p*(H-p) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.one_mul, Int.mul_one]
  omega

theorem block_twin_surplus (p l h : Int) (hl : p ≤ l) (hh : 1 ≤ h) :
    0 ≤ (h-1)*(l-p) := by
  exact Int.mul_nonneg (by omega) (by omega)

-- A common-neighbor incidence mass dominates the off-part pairs by
-- the product of total neighbors and neighbors outside the main part.
theorem cross_incidence (s a x y : Nat)
    (hs : a ≤ s) (hxy : y ≤ s*a) (hdef : 2*x+y=s*s) :
    s*(s-a) ≤ 2*x := by
  have hsub : s*(s-a)+s*a=s*s := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

#print axioms part_charge
#print axioms greedy_edit
#print axioms packing_bound
#print axioms witness_uniqueness
#print axioms block_twin_identity
#print axioms block_twin_surplus
#print axioms cross_incidence
end PackingStability50
