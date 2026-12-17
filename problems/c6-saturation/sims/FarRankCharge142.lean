import Lean

/- Arithmetic portion of the strengthened far-component rank budget.
   Graph incidence and connector classification are supplied by the manuscript. -/
namespace FarRankCharge142

theorem doubled_rank (d f a r s : Int)
    (h : 2 * (d + 1 + f) = a + 2 * r + s) (hs : 0 ≤ s) :
    a + 2 * r ≤ 2 * (d + 1 + f) := by omega

theorem far_strict_budget (d f a r s : Int)
    (h : 2 * (d + 1 + f) = a + 2 * r + s) (hs : 2 ≤ s) :
    a + 2 * r ≤ 2 * (d + f) := by omega

theorem far_order (d f a r n : Int)
    (h : a + 2 * r ≤ 2 * (d + f))
    (hn : n = 3 * (a + r) - 3 - d) :
    n ≤ 5 * d + 6 * f - 3 * r - 3 := by omega

theorem far_defect (d f a r : Int)
    (h : a + 2 * r ≤ 2 * (d + f)) (ha : 2 ≤ a) :
    r + 1 - f ≤ d := by omega

theorem multiple_rank (d f a r : Int)
    (h : a + 2 * r ≤ 2 * (d + f)) (ha : 3 ≤ a) (hd : d ≤ 0) :
    r ≤ f - 2 := by omega

theorem extremal_marks_slack (d f a r s : Int)
    (h : 2 * (d + 1 + f) = a + 2 * r + s) (hs : 2 ≤ s)
    (ha : 3 ≤ a) (hnear : d + f ≤ r + 2) :
    (a = 3 ∧ s = 3 ∧ d + f = r + 2) ∨
    (a = 4 ∧ s = 2 ∧ d + f = r + 2) := by omega

theorem improved_rank (d f a r s : Int)
    (h : 2 * (d + 1 + f) = a + 2 * r + s) (hs : 2 ≤ s)
    (ha : 3 ≤ a) (hr : 3 ≤ r)
    (hsmall : a ≤ 4 → s ≤ 3 → r ≤ 2) :
    r + 3 ≤ d + f := by
  by_cases hc : r + 3 ≤ d + f
  · exact hc
  · have hcase := extremal_marks_slack d f a r s h hs ha (by omega)
    have hal : a ≤ 4 := by omega
    have hsl : s ≤ 3 := by omega
    have hsmallrank := hsmall hal hsl
    omega

theorem connector_slack (b eta rho act : Int)
    (hb : 2 ≤ b) (he : 0 ≤ eta) (hr : 0 ≤ rho) (ha : act ≤ 2 * eta) :
    0 ≤ 2 * (b - 2 + 2 * eta + 3 * rho) - act - 2 * rho := by omega

theorem connector_small_class (b eta rho act : Int)
    (hb : 2 ≤ b) (he : 0 ≤ eta) (hr : 0 ≤ rho) (ha : act ≤ 2 * eta)
    (hs : 2 * (b - 2 + 2 * eta + 3 * rho) - act - 2 * rho ≤ 3) :
    rho = 0 ∧ ((b = 2 ∧ eta = 0) ∨ (b = 2 ∧ eta = 1) ∨ (b = 3 ∧ eta = 0)) := by omega

theorem connector_one_b_cycle (eta rho act : Int)
    (he : 1 ≤ eta) (hr : 1 ≤ rho) (ha : act ≤ 2 * eta) :
    4 ≤ 2 * (-1 + 2 * eta + 3 * rho) - act - 2 * rho := by omega

theorem singleton_small (k : Int) (hk : 2 ≤ k) (hs : 3*k-6 ≤ 3) :
    k = 2 ∨ k = 3 := by omega

theorem no_small_multiple_far (d f r : Int)
    (hd : d ≤ 0) (hf : f ≤ 5)
    (hlarge : 3 ≤ r → r+3 ≤ d+f) : r ≤ 2 := by omega

end FarRankCharge142
