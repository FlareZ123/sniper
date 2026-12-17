import Std

/-! Scalar arithmetic for the unrestricted threshold-zero penultimate-rank theorem.
The manuscript proves the weighted orbit, occupancy-coupling and thinning steps. -/
namespace RankPenultimateZero41
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false

-- The loss factor n*b*(1-b)/(n-1) is at most c*delta, c=(n-2)/(n-1).
theorem loss_factor (n b delta : F) (hn : 4 ≤ n) (hb : 0 ≤ b)
    (hd : 2*b ≤ delta) : n*b*(1-b) ≤ (n-2)*delta := by
  have h1 := OrderedRing.mul_nonneg (a := n-2) (b := delta-2*b) (by grind) (by grind)
  have h2 := OrderedRing.mul_nonneg (a := n-4) (b := b) (by grind) hb
  have h3 := OrderedRing.mul_nonneg (a := n*b) (b := b)
    (OrderedRing.mul_nonneg (by grind) hb) hb
  grind

-- (n-1)/n >= (n-2)/(n-1), in cleared form.
theorem positive_weight_factor (n : F) : n*(n-2) ≤ (n-1)^2 := by grind

-- Gain from a boundary profile is at least c times its exit mass:
-- (n-1)*2E[p_i*p_j] <= E[p_i+p_j].
theorem boundary_gain (n m q : F) (hq : (n-1)*q ≤ m) :
    (n-2)*m ≤ (n-1)*(m-q) := by grind

-- The occupancy-coupling loss and gain comparison pays the desired determinant.
theorem drift (A A1 D h c L G : F) (hh : 0 ≤ h)
    (ha : c*(1-D) ≤ A) (hl : L ≤ c*h) (hg : c*h*D ≤ G)
    (hd : A-L+G ≤ A1) : A*(1-h) ≤ A1 := by
  have h1 := OrderedRing.mul_nonneg (a := A-c*(1-D)) (b := h) (by grind) hh
  grind

#print axioms loss_factor
#print axioms positive_weight_factor
#print axioms boundary_gain
#print axioms drift
end RankPenultimateZero41
