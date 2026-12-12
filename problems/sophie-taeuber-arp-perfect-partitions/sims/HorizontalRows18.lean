import Init.Omega
import Init.Grind

namespace HorizontalRows18

-- The degree 2d-2 coefficient of the area identity, before cancellation
-- by d, is 2*d*(d-1)*b*(a+c-2*b) - d*d*((a-b)^2+(c-b)^2).
theorem leading_coefficient (d a b c : Int) (hd : Not (d = 0))
    (h : 2*d*(d-1)*b*(a+c-2*b) = d*d*((a-b)*(a-b)+(c-b)*(c-b))) :
    2*(d-1)*b*(a+c-2*b) = d*((a-b)*(a-b)+(c-b)*(c-b)) := by
  have h' : d*(2*(d-1)*b*(a+c-2*b)) = d*(d*((a-b)*(a-b)+(c-b)*(c-b))) := by
    grind
  exact Int.eq_of_mul_eq_mul_left hd h'

-- A nonconstant polynomial leading-coefficient sequence of degree s
-- would require (d-1)s(s-1)=d*s^2, which cannot hold for d>=2,s>=1.
theorem no_positive_degree (d s : Int) (hd : 2 <= d) (hs : 1 <= s) :
    Not ((d-1)*s*(s-1) = d*s*s) := by
  have hpos : 0 < s*(d+s-1) := Int.mul_pos (by omega) (by omega)
  have hi : d*s*s-(d-1)*s*(s-1)=s*(d+s-1) := by grind
  omega

-- This is the basic positivity/convexity of the leading recurrence.
theorem recurrence_convex (d a b c : Int) (hd : 2 <= d) (hb : 0 < b)
    (h : 2*(d-1)*b*(a+c-2*b) = d*((a-b)*(a-b)+(c-b)*(c-b))) :
    2*b <= a+c := by
  by_cases hn : 2*b <= a+c
  · exact hn
  have hneg : a+c-2*b < 0 := by omega
  have hpos : 0 < 2*(d-1)*b := Int.mul_pos (by omega) hb
  have hl := Int.mul_neg_of_pos_of_neg hpos hneg
  have h1 : 0 <= (a-b)*(a-b) := by
    by_cases h0 : 0 <= a-b
    · exact Int.mul_nonneg h0 h0
    · have h0p : 0 <= -(a-b) := by omega
      have hp := Int.mul_nonneg h0p h0p
      have heq : -(a-b)*(-(a-b)) = (a-b)*(a-b) := by grind
      rwa [heq] at hp
  have h2 : 0 <= (c-b)*(c-b) := by
    by_cases h0 : 0 <= c-b
    · exact Int.mul_nonneg h0 h0
    · have h0p : 0 <= -(c-b) := by omega
      have hp := Int.mul_nonneg h0p h0p
      have heq : -(c-b)*(-(c-b)) = (c-b)*(c-b) := by grind
      rwa [heq] at hp
  have hr := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= (a-b)*(a-b)+(c-b)*(c-b) by omega)
  omega

-- Cleared numerator at the equal-successive-ratio test point.
-- k=d/(2(d-1)), t>=0. This identity gives F(t)<0 for t>0.
theorem ratio_numerator (d t : Int) :
    2*(d-1)*(1+t)-d*((1+t)*(1+t)+1) = -d*t*t-2*(1+t) := by grind

theorem ratio_numerator_negative (d t : Int) (hd : 2 <= d) (ht : 0 <= t) :
    2*(d-1)*(1+t)-d*((1+t)*(1+t)+1) < 0 := by
  have h1 := Int.mul_nonneg (show 0 <= d by omega) ht
  have h2 := Int.mul_nonneg h1 ht
  rw [ratio_numerator]
  have hi : -d*t*t = -(d*t*t) := by grind
  omega

-- Exponents for the unrestricted bad-neighborhood selection:
-- W = r^(3/4) n^(-1/2-z), B_bad <= n r^(-1/2) n^e.
theorem deep_chart (n r W z b e : Int)
    (hw : 4*W=3*r-2*n-4*z) (hb : 2*b<=2*n-r+2*e) :
    b+2*W-r<=e-2*z := by omega

theorem two_thirds_radius (n r W z eps : Int)
    (hr : 3*r>=2*n+3*eps) (hw : 4*W=3*r-2*n-4*z)
    (hz : 8*z<=3*eps) : 8*W>=3*eps := by omega

-- R >= W^(3/2), H=W^(1/2): the transverse cutoff scale
-- W/(sqrt(R)H) decays as W^(-1/4) or faster.
theorem transverse_cutoff (W R H t : Int)
    (_hw : 0 <= W) (hr : 2*R>=3*W) (hh : 2*H=W)
    (ht : 2*t=2*W-R-2*H) : 4*t<= -W := by omega

-- Counting norm sqrt(W*H), y0>=sqrt(A/2). At logarithmic scales
-- with A>=n^(1-e) and W<=n^(1/4+e), the projection error vanishes.
theorem horizontal_error (n W H a y err e : Int)
    (hw : 4*W<=n+4*e) (hh : 2*H=W)
    (ha : a>=n-e) (hy : 2*y>=a) (he : 2*err<=W+H-2*y) :
    16*err<= -5*n+20*e := by omega

#print axioms leading_coefficient
#print axioms no_positive_degree
#print axioms recurrence_convex
#print axioms ratio_numerator
#print axioms ratio_numerator_negative
#print axioms deep_chart
#print axioms two_thirds_radius
#print axioms transverse_cutoff
#print axioms horizontal_error

end HorizontalRows18
