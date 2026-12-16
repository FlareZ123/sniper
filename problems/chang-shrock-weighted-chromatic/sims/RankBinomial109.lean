import Lean

/-! Cleared rational identities for the rank-binomial Hessian proof.
The matroid rank classification and Lorentzian criterion are in the manuscript. -/
namespace RankBinomial109

private theorem square_nonnegative (a : Rat) : 0 ≤ a*a := by
  rcases (Rat.le_total (a:=0) (b:=a)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by grind
    have H := Rat.mul_nonneg hn hn
    grind

theorem coloop_square_identity (R t y S T : Rat) :
    R*R*(R-1)*t*y*y + 2*t*R*(R-1)*y*S +
      R*t*(t-1)*T + t*(R-t)*S*S =
    t*(R-1)*(R*y+S)*(R*y+S) + t*(t-1)*(R*T-S*S) := by
  grind

theorem coloop_block_nonnegative (R t y S T : Rat)
    (hR : 1 ≤ R) (ht : 1 ≤ t) (hC : S*S ≤ R*T) :
    0 ≤ R*R*(R-1)*t*y*y + 2*t*R*(R-1)*y*S +
      R*t*(t-1)*T + t*(R-t)*S*S := by
  rw [coloop_square_identity]
  have h1 : 0 ≤ R-1 := by grind
  have h2 : 0 ≤ t-1 := by grind
  have h3 : 0 ≤ t := by grind
  have h4 : 0 ≤ R*T-S*S := by grind
  have h5 := square_nonnegative (R*y+S)
  have h6 := Rat.mul_nonneg (Rat.mul_nonneg h3 h1) h5
  have h7 := Rat.mul_nonneg (Rat.mul_nonneg h3 h2) h4
  have H := Rat.add_nonneg h6 h7
  grind

theorem noncoloop_class_nonnegative (R t S T : Rat)
    (ht : 0 ≤ t) (hR : t ≤ R) (hT : 0 ≤ T) :
    0 ≤ t*T + (R-t)*S*S := by
  have h1 : 0 ≤ R-t := by grind
  have h2 := square_nonnegative S
  have h3 := Rat.mul_nonneg ht hT
  have h4 := Rat.mul_nonneg h1 h2
  have H := Rat.add_nonneg h3 h4
  grind

theorem coloop_offdiag_identity (R t : Rat) :
    t*t*(R-1)-R*t*(t-1)=t*(R-t) := by grind

theorem dual_rank_exponents (n N a k h r R c0 c1 rdual : Nat)
    (hn : N+c0+c1=n) (hR : R+k=N+c1)
    (ha : a ≤ N) (hr : r+k=a+h) (_hrA : r ≤ a)
    (hrr : r ≤ R) (hh : h ≥ c1)
    (hdual : rdual+R = (N-a)+r) :
    rdual = h-c1 ∧ n-a-h = c0+(N-a-rdual) := by omega

#print axioms coloop_square_identity
#print axioms coloop_block_nonnegative
#print axioms noncoloop_class_nonnegative
#print axioms coloop_offdiag_identity
#print axioms dual_rank_exponents
end RankBinomial109
