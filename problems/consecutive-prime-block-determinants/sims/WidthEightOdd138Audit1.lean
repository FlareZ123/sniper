import Std

namespace WidthEightOdd138Audit1

theorem two_A_plus_B_minus_impossible
    (L E target A1 A2 B : Int)
    (hL : 4*E < L) (ht : 2*L-E <= target)
    (_ha1lo : -E <= A1) (ha1hi : A1 <= E)
    (_ha2lo : -E <= A2) (ha2hi : A2 <= E)
    (hb : 0 <= B) : target ≠ A1+A2-B := by
  omega

theorem medium_plus_small_difference_impossible
    (L E target A1 A2 B : Int)
    (hE : 0 < E) (ht : 2*L-E <= target) (hb : B <= 2*L-12*E)
    (_ha1lo : -E <= A1) (ha1hi : A1 <= E)
    (ha2lo : -E <= A2) (_ha2hi : A2 <= E) :
    target ≠ B+A1-A2 := by
  omega

theorem mixed_CBA_plus_bound
    (L E M target A B C : Int)
    (ht : 2*L-E <= target) (htM : target <= M)
    (hc : 2*L-E <= C) (_ha : -E <= A) (ha' : A <= E)
    (h : target = C+B-A) : B <= M-2*L+2*E := by
  omega

theorem mixed_CBA_minus_bound
    (L E M target A B C : Int)
    (_ht : 2*L-E <= target) (hcM : C <= M) (ha' : A <= E)
    (h : target = C+A-B) : B <= M-2*L+2*E := by
  omega

theorem triangle_resultant_rederived (r d g m U s t v : Int) (hs : s*s = 1) :
    d*d*(r+d)*(U*(s-m*g)^2-v) -
      (r+g)*(U*(s-m*d)-t)*g*(2*s*d-(s+m*d)*g) =
    U*(d-g)*(d*d*g*g*m*m-2*s*d*d*g*m+d*d+d*g-g*g+r*(d-g)) +
      t*(r+g)*g*(2*s*d-(s+m*d)*g)-v*d*d*(r+d) := by
  grind

#print axioms two_A_plus_B_minus_impossible
#print axioms medium_plus_small_difference_impossible
#print axioms mixed_CBA_plus_bound
#print axioms mixed_CBA_minus_bound
#print axioms triangle_resultant_rederived

end WidthEightOdd138Audit1


/- Arithmetic sublemma for the proposed logarithmic width-slack extension.
   This proves only that the old uniqueness threshold remains above the
   distinguished low order; it does not discharge the band/error estimates. -/
theorem logarithmic_slack_threshold
    (L K W h : Int)
    (hW : W <= 8 * L - 64 * K)
    (hh : 2 * h <= W) :
    30 * K - 4 <= (4 * L - 2 * K - 4) - h := by
  omega

theorem logarithmic_slack_threshold_strict
    (L K W h : Int)
    (hK : 1 <= K)
    (hW : W <= 8 * L - 64 * K)
    (hh : 2 * h <= W) :
    0 < (4 * L - 2 * K - 4) - h := by
  omega


/- Integer-scaled envelope used in the simplified one-peak projection bound.
   X=64 r^2, Y=64 q^2, W=64 r^4, Z=64 (p*q)^2, with r=p+q.
   The geometric reductions give the hypotheses below; omega proves the
   resulting 13/64 positivity margin without nonlinear arithmetic. -/
theorem projection_factor_lower_bound
    (X Y W Z : Int)
    (hX0 : 0 <= X) (hX : X <= 32)
    (hY0 : 0 <= Y) (hY : 4 * Y <= X)
    (hW0 : 0 <= W) (hW : 2 * W <= X)
    (hZ0 : 0 <= Z) (hZ : 16 * Z <= W) :
    X + 2 * Y + 3 * Z <= 51 := by
  omega
