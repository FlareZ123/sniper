import Std
namespace PhaseBranches27

/-- The derivative-in-order weight is recovered from the elementary
    sine and cosine series without a new contour differentiation. -/
theorem series_weight (k : Rat) : 1-(k+1) = -k := by grind

/-- If each period increases D by at most 1/n and D>1, n/D increases. -/
theorem period_ratio (n D inc r : Rat) (hn : 0 < n) (hD : 1 < D)
    (hr : n*r=1) (hi : inc ≤ r) : n*(D+inc) < (n+1)*D := by
  have h := Rat.mul_le_mul_of_nonneg_left hi (Rat.le_of_lt hn)
  grind

/-- Combining the increasing positive factors n/D and Si_n. -/
theorem slope_order (n m D E S U : Rat) (_hn : 0 < n) (hm : 0 < m)
    (hD : 0 < D) (_hE : 0 < E) (hS : 0 < S) (hSU : S ≤ U)
    (h : n*E < m*D) : n*S*E < m*U*D := by
  have h1 := Rat.mul_lt_mul_of_pos_right h hS
  have h2 := Rat.mul_le_mul_of_nonneg_left hSU (Rat.le_of_lt hm)
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt hD)
  grind

/-- Positivity of the min-value linear term on the zero-free side. -/
theorem min_sign (e D cn c : Rat) (he : 0 < e) (hD : 0 < D) (hc : c < cn) :
    0 < e*D*(cn-c) := by
  exact Rat.mul_pos (Rat.mul_pos he hD) (by grind)

/-- A convex chord with its left value below 1 and a later value above 1
    excludes all subsequent negative-cosine zeros. -/
theorem tail_exclusion (a b c w : Rat) (ha : a < 1) (hb : 1 < b)
    (hw : 0 < w) (hw1 : w < 1) (hz : b ≤ (1-w)*a+w*c) : 1 < c := by
  apply Classical.byContradiction
  intro hc
  have hcl : c ≤ 1 := by grind
  have hp : 0 < 1-w := by grind
  have h1 := Rat.mul_lt_mul_of_pos_left ha hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hcl (Rat.le_of_lt hw)
  grind
end PhaseBranches27
#print axioms PhaseBranches27.series_weight
#print axioms PhaseBranches27.period_ratio
#print axioms PhaseBranches27.slope_order
#print axioms PhaseBranches27.min_sign
#print axioms PhaseBranches27.tail_exclusion
