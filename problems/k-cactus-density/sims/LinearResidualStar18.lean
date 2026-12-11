import Lean
namespace LinearResidualStar18

-- Difference g_u(k*l+1)-g_(k*u)(l+1), multiplied by denominator v.
theorem score_difference (k l v u : Int) :
  v*(k*l+1)-u*(k*l+1)*(k*l) - (v*(l+1)-k*u*(l+1)*l)
    = (k-1)*l*(v-k*u*l) := by grind

-- For 0 <= k*u*l <= v/2, l >= 1, the preceding difference
-- exceeds the per-vertex complete-component allowance unless l=1 and equality.
theorem score_strict (k l v u : Int) (hk : k>=2) (hl : l>=1) (hv : v>0)
    (hu : 2*k*u*l<=v) (hs : l>=2 ∨ 2*k*u*l<v) :
    (k-1)*v < 2*(k-1)*l*(v-k*u*l) := by
  have p := Int.mul_nonneg (show 0 <= l-1 by omega) (show 0 <= v by omega)
  have t := Int.mul_nonneg (show 0 <= l by omega) (show 0 <= v-2*k*u*l by omega)
  have h : v < 2*l*(v-k*u*l) := by
    rcases hs with a|a
    · have h2 := Int.mul_pos (show 0<l-1 by omega) hv
      grind
    · have h2 := Int.mul_pos (show 0<l by omega) (show 0<v-2*k*u*l by omega)
      grind
  have h3 := Int.mul_lt_mul_of_pos_left h (by omega : 0<k-1)
  grind

-- Packing bound at a=kp+r: interpolation between consecutive terminal counts.
theorem interpolation (k p r v u : Int) :
  v*(k*p+r)-u*(k*k*p*(p-1)+2*k*p*r)
  = k*(v*p-k*u*p*(p-1))+r*(v-2*u*k*p) := by grind

-- Exact second difference of (t-k-1) times a quadratic plus a quadratic;
-- binomial k 2 has been cleared by multiplying all values by two.
theorem mixed_difference (t k a0 a1 a2 b0 b1 b2 : Int) :
  ((t-(k+2)-1)*(2*a0+2*(k+2)*a1+(k+2)*(k+1)*a2)+2*b0+2*(k+2)*b1+(k+2)*(k+1)*b2)
  -2*((t-(k+1)-1)*(2*a0+2*(k+1)*a1+(k+1)*k*a2)+2*b0+2*(k+1)*b1+(k+1)*k*b2)
  +((t-k-1)*(2*a0+2*k*a1+k*(k-1)*a2)+2*b0+2*k*b1+k*(k-1)*b2)
  = 2*((t-3*k-3)*a2-2*a1+b2) := by grind

-- At the reciprocal boundary u=1/(2s), the leading mixed curvature is negative.
theorem mixed_margin (s : Int) (hs : s>=1) : s-1-4*s<0 := by omega

-- At u=1/(2q), q*g_u(q)=q*g_u(q+1)=binom(q+1,2).
theorem threshold_score (q : Int) :
  2*q*q-q*(q-1)=q*(q+1) ∧
  2*q*(q+1)-(q+1)*q=q*(q+1) := by grind

#print axioms score_difference
#print axioms score_strict
#print axioms interpolation
#print axioms mixed_difference
#print axioms mixed_margin
#print axioms threshold_score
end LinearResidualStar18
