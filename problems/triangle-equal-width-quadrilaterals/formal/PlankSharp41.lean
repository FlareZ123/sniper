import Std

namespace PlankSharp41

-- h is the altitude of either of the two residual trapezoidal
-- blocks.  m,r represent the integer/fractional parts of total/w.
theorem residual_balance (H w m r h : Rat)
    (hw : 0 < w) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hH : H=(m+r)*w) (hh : 2*h=(3+r)*w) :
    3*w ≤ 2*h ∧ h < 2*w ∧ (m-3)*w+2*h=H := by
  have h0 := Rat.mul_nonneg hr0 (show 0 ≤ w by grind)
  have h1 := Rat.mul_pos (show 0 < 1-r by grind) hw
  grind

-- For a diagonal triangle of a residual block: longest side
-- <= ell + c*h, with base ell, altitude h.  If c*h <= ell/4
-- and h >= 3w/2, the least width ell*h/(ell+c*h) is > w.
theorem diagonal_width_strict (ell c h w L : Rat)
    (hell : 0 < ell) (hw : 0 < w) (hh : 3*w ≤ 2*h)
    (hc : 4*c*h ≤ ell) (hL : L ≤ ell+c*h) : w*L < ell*h := by
  have h1 := Rat.mul_nonneg (show 0 ≤ ell-4*c*h by grind) (show 0 ≤ w by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ ell+c*h-L by grind) (show 0 ≤ w by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 2*h-3*w by grind) (show 0 ≤ ell by grind)
  have h4 := Rat.mul_pos hell hw
  grind

-- Normal to either leg of a horizontal slab: horizontal base
-- of length ell projects to ell/sqrt(1+s^2). The squared inequality
-- below is sufficient if |s|<=M.  It avoids using square roots.
theorem leg_normal_margin (ell w s M : Rat)
    (hs : -M ≤ s ∧ s ≤ M)
    (hw0 : 0 ≤ w) (hslack : w*w*(1+M*M) ≤ ell*ell) :
    w*w*(1+s*s) ≤ ell*ell := by
  have hn := Rat.mul_nonneg (show 0 ≤ M-s by grind) (show 0 ≤ M+s by grind)
  have hw := Rat.mul_nonneg (Rat.mul_nonneg hw0 hw0) (show 0 ≤ M*M-s*s by grind)
  grind

-- A subdivision chord at equal fractional positions on the two
-- bases has slope a convex combination of the two original slopes.
theorem interpolation_slope (l r f M s : Rat)
    (hf0 : 0 ≤ f) (hf1 : f ≤ 1) (hl : -M ≤ l ∧ l ≤ M)
    (hr : -M ≤ r ∧ r ≤ M) (hs : s=(1-f)*l+f*r) :
    -M ≤ s ∧ s ≤ M := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-f by grind) (show 0 ≤ l+M by grind)
  have h2 := Rat.mul_nonneg hf0 (show 0 ≤ r+M by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-f by grind) (show 0 ≤ M-l by grind)
  have h4 := Rat.mul_nonneg hf0 (show 0 ≤ M-r by grind)
  grind

-- A positive integer m with h/w=m+r, 0<=r<1; the construction
-- uses m+1 quads, which costs at most one additional unit of w.
theorem trapezoid_count (H w m r N : Rat)
    (hw : 0 < w) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hH : H=(m+r)*w) (hN : N=m+1) : H < N*w ∧ N*w ≤ H+w := by
  have h0 := Rat.mul_nonneg hr0 (show 0 ≤ w by grind)
  have h1 := Rat.mul_pos (show 0 < 1-r by grind) hw
  subst N
  subst H
  constructor <;> grind

-- Triangle cap: inner fan has width w0=beta*H; lambda=w/w0.
-- The A142 residual count floor((1-lambda)H/w)+4 is at most
-- H/w+3 since 0<beta<=1.  This uses only cross-multiplied data.
theorem triangle_count (H w m r lam beta N : Rat)
    (hH : 0 < H) (hw : 0 < w) (hb : 0 < beta) (hb1 : beta ≤ 1)
    (hl : lam*beta*H=w) (hr : 0 ≤ r)
    (hres : (1-lam)*H=(m+r)*w) (hN : N=m+4) :
    N*w ≤ H+3*w := by
  have hbh := Rat.mul_pos hb hH
  have hlpos : 0 < lam := by
    by_cases hn : 0 < lam
    · exact hn
    · have h := Rat.mul_nonneg (show 0 ≤ -lam by grind) (show 0 ≤ beta*H by grind)
      grind
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ lam by grind) (show 0 ≤ H by grind))
    (show 0 ≤ 1-beta by grind)
  have h2 := Rat.mul_nonneg hr (show 0 ≤ w by grind)
  have h3 : w ≤ lam*H := by grind
  have h4 : m*w ≤ (1-lam)*H := by grind
  subst N
  grind

-- Bang lower and slab upper give a bounded deficit at target
-- w=W/(n-C), so at most C extra equal-width subdivisions suffice.
theorem bounded_deficit (W w n C N : Rat)
    (hw : 0 < w) (hW : W=(n-C)*w)
    (hlo : W ≤ N*w) (hhi : N*w ≤ W+C*w) :
    n-C ≤ N ∧ N ≤ n := by
  have h1 : n-C ≤ N := by
    by_cases hn : n-C ≤ N
    · exact hn
    · have h := Rat.mul_pos (show 0 < n-C-N by grind) hw
      grind
  have h2 : N ≤ n := by
    by_cases hn : N ≤ n
    · exact hn
    · have h := Rat.mul_pos (show 0 < N-n by grind) hw
      grind
  exact ⟨h1,h2⟩

end PlankSharp41

#print axioms PlankSharp41.residual_balance
#print axioms PlankSharp41.diagonal_width_strict
#print axioms PlankSharp41.leg_normal_margin
#print axioms PlankSharp41.interpolation_slope
#print axioms PlankSharp41.trapezoid_count
#print axioms PlankSharp41.triangle_count
#print axioms PlankSharp41.bounded_deficit
