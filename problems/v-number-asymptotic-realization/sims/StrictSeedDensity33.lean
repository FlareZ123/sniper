import Std

/-! Scalar consequences of the strict-seed cycle-space and discharging bounds.
The graph, cycle-space, and witness arguments are in the companion manuscript. -/
namespace StrictSeedDensity33

theorem high_neighbor_charge (A L H Wh W : Int)
    (hA : A = L + H) (hW : W >= Wh + L)
    (hc : Wh >= A) (hh : Wh >= 2 * H) : 2 * W >= 3 * A := by
  omega

theorem low_degree_overlap (T E R p k r : Int)
    (h : 2*E >= 4*T - (4*r*R + (k-2*r)*p))
    (hE : 0 <= E) : 4*(T-E) <= 4*r*R + (k-2*r)*p := by
  omega

theorem weighted_cut (K R p r k : Int)
    (hr : 0 <= r) (hk : 0 <= k-2*r)
    (h1 : K <= r*(2*R-p))
    (h2 : 4*K <= 4*r*R+(k-2*r)*p) :
    (k+2*r)*K <= 2*r*k*R := by
  have a := Int.mul_le_mul_of_nonneg_left h1 hk
  have b := Int.mul_le_mul_of_nonneg_left h2 hr
  grind

theorem polynomial_cut (K R r k : Int)
    (hR : 0 < R) (hr : 0 <= r) (hk : 0 <= k+2*r)
    (h1 : (k-1-2*r)*R <= K)
    (h2 : (k+2*r)*K <= 2*r*k*R) :
    k*k-(2*r+1)*k-4*r*r-2*r <= 0 := by
  have a := Int.mul_le_mul_of_nonneg_left h1 hk
  have b : (k*k-(2*r+1)*k-4*r*r-2*r)*R <= 0 := by
    grind
  by_cases h : k*k-(2*r+1)*k-4*r*r-2*r <= 0
  · exact h
  · have hp : 0 < k*k-(2*r+1)*k-4*r*r-2*r := by omega
    have := Int.mul_pos hp hR
    omega

theorem quarter_to_three_tenths (R A S ell k r c : Int)
    (hR : R >= 1) (hr : r >= 1) (hc : c >= 1) (hell : ell >= 1)
    (hA : 3*A <= 4*R)
    (hS : S <= r*A-ell)
    (hRank : (k-1-2*r)*R+(k-1)*c-k <= S)
    (hk : k >= 3*r+1) : 3*k <= 10*r+3 := by
  have ra := Int.mul_le_mul_of_nonneg_left hA (by omega : 0 <= r)
  have rc : (k-1)*1 <= (k-1)*c := Int.mul_le_mul_of_nonneg_left hc (by omega)
  have h : (3*k-10*r-3)*R <= 0 := by grind
  by_cases hbad : 3*k <= 10*r+3
  · exact hbad
  · have hp : 0 < 3*k-10*r-3 := by omega
    have := Int.mul_pos hp (by omega : 0 < R)
    omega

theorem singleton_group (e n eB d : Int)
    (h : e = eB + d) (hB : eB >= 2*(n-1)-d)
    (rank : e <= 2*n-3) : False := by omega

theorem used_pair_count (n e a b u : Int)
    (hA : a = b+u) (hArcs : 2*b+u=8) (hb : b >= 0) (hu : u >= 0)
    (hEdges : e >= 2*(n-4)+a) (hRank : e <= 2*n-3) :
    (a=4 ∧ b=4 ∧ u=0 ∧ e <= 2*n-3) ∨ (a=5 ∧ b=3 ∧ u=2 ∧ e=2*n-3) := by
  omega

theorem five_pair_obstruction (b : Int) (h : b=3) (forced : b>=4) : False := by omega

theorem four_pair_slack (n e treeEdges off : Int)
    (hTree : treeEdges=2*n-4) (h : e=treeEdges+off)
    (rank : e<=2*n-3) : off<=1 := by omega

#print axioms high_neighbor_charge
#print axioms low_degree_overlap
#print axioms weighted_cut
#print axioms polynomial_cut
#print axioms quarter_to_three_tenths
#print axioms singleton_group
#print axioms used_pair_count
#print axioms five_pair_obstruction
#print axioms four_pair_slack
end StrictSeedDensity33
