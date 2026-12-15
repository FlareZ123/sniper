import Std

/- Arithmetic interfaces for the rank/flag bijections. These do not formalize
   the determinant, beta integral, or FMP theorem. -/
namespace RankSplit16

theorem edge_rank_shift (f g a b : Int) (h : b = a + 1) :
    f < g ↔ f - a ≤ g - b := by omega

theorem middle_bounds (x k a y : Int) (ha : 1 ≤ a) (hk : a ≤ k + 1)
    (hy : 0 ≤ y) (hy' : y < x) : 1 ≤ y + a ∧ y + a ≤ k + x := by omega

theorem low_bounds (x k a y : Int) (hx : 1 ≤ x) (hk : a ≤ k + 1)
    (hy : y < 0) :
    (1 ≤ y + a ∧ y + a ≤ k + x) ↔ 1 - a ≤ y := by omega

theorem high_bounds (x k a y : Int) (hx : 1 ≤ x) (ha : 1 ≤ a)
    (hy : x ≤ y) :
    (1 ≤ y + a ∧ y + a ≤ k + x) ↔ (0 ≤ y - x ∧ y - x ≤ k - a) := by omega

theorem zones_order (x y z : Int)
    (h : (y < 0 ∧ 0 ≤ z) ∨ (y < x ∧ x ≤ z)) : y < z := by omega

theorem forbidden_bridge (f z c : Int) :
    c + 1 + z ≤ f ↔ z ≤ f - c - 1 := by omega

theorem forbidden_top_bound (x k r c y D : Int) (hD : D = c + r - k - 1) :
    y ≤ k + x - r - c ↔ y ≤ x - D - 1 := by omega

theorem forbidden_requires_ideal (x z y D : Int) (hD : 0 ≤ D)
    (hy : y ≤ x - D - 1) (hz : z ≤ y) : z < x := by omega

theorem top_row_flag (c r k D j : Int) (hD : D = c + r - k - 1)
    (h : 0 ≤ D) (hj : 1 ≤ j) :
    c + r - D = k + 1 ∧ k + 1 < c + r + j := by omega

theorem beta_parity (D L e : Int) (he : e = D + L - 1) :
    (L - 1 + e) % 2 = D % 2 := by omega

theorem negative_D_rank (c r k D H : Int) (hD : D = c + r - k - 1)
    (hn : D < 0) (hH : H ≤ k + 1) :
    c + r - 1 ≤ k + 1 ∧ H ≤ k + 1 := by omega

#print axioms edge_rank_shift
#print axioms middle_bounds
#print axioms low_bounds
#print axioms high_bounds
#print axioms zones_order
#print axioms forbidden_bridge
#print axioms forbidden_top_bound
#print axioms forbidden_requires_ideal
#print axioms top_row_flag
#print axioms beta_parity
#print axioms negative_D_rank
end RankSplit16
