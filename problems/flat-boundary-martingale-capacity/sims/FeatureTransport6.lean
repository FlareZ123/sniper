import Std
open Lean.Grind Std
namespace FeatureTransport6
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A common terminal error majorizes a truncated dual objective on all source
-- points; no boundedness of the original terminal feature is used.
theorem lift_truncated_majorant (a g L L0 E : R)
    (hdual : L0 <= a+g) (herr : L-L0 <= E) : L <= a+(g+E) := by grind

-- Both errors in the finite approximation (primal and majorant) are paid.
theorem primal_dual_truncation (P P0 D0 D E eps : R)
    (hp : P0 <= P+E) (hd0 : D0 <= P0+eps) (hd : D <= D0+E) :
    D <= P+2*E+eps := by grind

-- A convex-order margin buys a nonnegative residual after removal of a
-- uniformly bounded reference terminal marginal.
theorem margin_residual (U V W eta eps M : R)
    (hU : 0 <= U) (hV : 0 <= V) (he : 0 <= eps)
    (hm : U <= (1-eta)*V) (hw : W <= M*V)
    (hr : eps*M <= eta) : (1-eps)*U <= V-eps*W := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hw he
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hr hV
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hU he
  grind

-- One positive component of a countable mixture suffices for positivity.
theorem mixture_reserve_positive (w c m total : R)
    (hw : 0 < w) (hc : 0 < c) (hm : 0 < m)
    (ht : w*c*m <= total) : 0 < total := by
  have h1 := OrderedRing.mul_pos hw hc
  have h2 := OrderedRing.mul_pos h1 hm
  grind

-- Matching all finite partition cell masses gives a small cell-cost bound;
-- the unmatched compactness tail is controlled by its two first moments.
-- Here L is a list of (cell mass, cost on that cell) entries.
def masses (L : List (R × R)) : R := (L.map Prod.fst).sum
def costs (L : List (R × R)) : R := (L.map Prod.snd).sum

theorem cells_cost_bound (L : List (R × R)) (delta : R)
    (h : ∀ a ∈ L, a.2 <= delta*a.1) : costs L <= delta*masses L := by
  induction L with
  | nil => simp [costs,masses]; grind
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ b ∈ L, b.2 <= delta*b.1 := by
      intro b hb
      exact h b (by simp [hb])
    have hs := ih hL
    simp [costs,masses] at *
    grind

theorem total_cell_and_tail (L : List (R × R)) (delta tailA tailB err : R)
    (h : ∀ a ∈ L, a.2 <= delta*a.1)
    (hm : masses L <= 1) (hd : 0 <= delta)
    (he : err <= costs L+tailA+tailB) : err <= delta+tailA+tailB := by
  have hc := cells_cost_bound L delta h
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hm hd
  grind

theorem adapted_error_bound (approx mix dist delta tail eps moment : R)
    (ha : approx <= delta+2*tail)
    (hm : mix <= 2*eps*moment)
    (ht : dist <= approx+mix) : dist <= delta+2*tail+2*eps*moment := by grind
end Ordered

-- q cell indicators contribute at most q-1 independent affine coordinates.
theorem support_budget (k q r : Nat) (hq : 1 <= q) (hr : r <= k+q-1) : r+1 <= k+q := by omega

#print axioms lift_truncated_majorant
#print axioms primal_dual_truncation
#print axioms margin_residual
#print axioms mixture_reserve_positive
#print axioms cells_cost_bound
#print axioms total_cell_and_tail
#print axioms adapted_error_bound
#print axioms support_budget
end FeatureTransport6
