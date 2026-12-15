import Std
namespace TerminalBinomial139
-- The three constraints at a common zero of the leading factors.
theorem moment_elimination (I V W G M : Rat)
    (hS : I-V+W+G=0) (hC : -V+G=0) (ha : I-V+M*W=0) :
    I+W=0 ∧ (M-1)*W=G := by grind

-- If the root term is absent, the unmatched terminal moment is zero.
theorem no_root_terminal (W M : Rat) (hM : 1 < M) (h : (M-1)*W=0) : W=0 := by
  have hn : M-1 ≠ 0 := by grind
  exact (Rat.mul_eq_zero.mp h).resolve_left hn

-- In the nondegenerate even-degree case each left singleton has magnitude >1.
theorem normalized_strict (s k t : Rat) (hs : 1 ≤ s) (hk : 0 < k) (ht : 0 < t) :
    -s-k*t < -1 := by
  have h := Rat.mul_pos hk ht
  grind

-- The degenerate p=1 case allows equality only at the simultaneous endpoints.
theorem normalized_boundary (s k t : Rat) (hs : 0 ≤ s) (hk : 1 ≤ k) (ht : 1 ≤ t) :
    -s-k*t ≤ -1 ∧ (-s-k*t = -1 → s=0 ∧ k=1 ∧ t=1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hk (show 0 ≤ t by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left ht (show 0 ≤ k by grind)
  grind

-- A possible last negative slope is strictly dominated by every earlier slope.
theorem slope_domination (s p M : Rat) (hs : 0 < s) (_hp : 0 < p) (hM : 2*p ≤ M) :
    s+M-p > p ∧ -(s-p) < p := by grind

-- Exact determinant relation for the normalized a-coordinates.
theorem normalized_dot (p py M ry k : Rat) (_hp : p ≠ 0) (hdet : p*ry-py*M=1) :
    p*(-py-k*ry/p)+py*(p+k*M/p) = -k/p ∧
    M*(-py-k*ry/p)+ry*(p+k*M/p)=1 := by grind
#print axioms moment_elimination
#print axioms no_root_terminal
#print axioms normalized_strict
#print axioms normalized_boundary
#print axioms slope_domination
#print axioms normalized_dot
end TerminalBinomial139
