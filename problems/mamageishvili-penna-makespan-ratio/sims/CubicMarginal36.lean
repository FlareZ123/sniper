import Lean

namespace CubicMarginal36

-- A cut of a cubic bipartite graph: e counts internal edges.
theorem cutSmall (a b e : Int) (he : e <= 3*b)
    (hc : 3*(a+b)-2*e <= 3) :
    a-b <= 1 ∧ (a=b → 3*a-1 <= e) ∧ (a=b+1 → e=3*b) := by omega

theorem equalSideCut (a e : Int) (he : e <= 3*a-2) :
    4 <= 3*(a+a)-2*e := by omega

theorem unequalSideCut (a b e : Int) (hab : b+1=a) (he : e < 3*b) :
    5 <= 3*(a+b)-2*e := by omega

-- Distinct integer potential thresholds give disjoint nontrivial cuts.
theorem oneThreshold (xs : List Nat) (h : ∀ x ∈ xs, 3 <= x)
    (hs : xs.sum <= 3) : xs.length <= 1 := by
  cases xs with
  | nil => simp
  | cons x ys =>
    cases ys with
    | nil => simp
    | cons y zs =>
      have hx := h x (by simp)
      have hy := h y (by simp)
      simp only [List.sum_cons] at hs
      omega

-- Any nonstar bin has error strictly exceeding the displayed candidate cap.
theorem largeGap (K B D s e : Int) (hK : K-B-s > D+s)
    (he : K-B-s <= e) (hD : 0 <= D) (hs : 0 <= s) :
    (D+s)*(D+s) < e*e := by
  have hpos : 0 < e-(D+s) := by omega
  have hpos' : 0 < e+(D+s) := by omega
  have hmul := Int.mul_pos hpos hpos'
  grind

end CubicMarginal36

#print axioms CubicMarginal36.cutSmall
#print axioms CubicMarginal36.equalSideCut
#print axioms CubicMarginal36.unequalSideCut
#print axioms CubicMarginal36.oneThreshold
#print axioms CubicMarginal36.largeGap
