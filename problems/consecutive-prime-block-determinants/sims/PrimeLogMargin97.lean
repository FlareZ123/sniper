import Std.Tactic

set_option autoImplicit false

namespace PrimeLogMargin97

-- All statements concern exact integer linear inequalities. Rational versions
-- follow by common denominator scaling. The analytic logarithmic estimates
-- and prime-order arithmetic are proved separately in the manuscript.

theorem short_is_short (L K W h S : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L - 2*K - 3)
    (hs : S <= W-h) :
    h + 2*L - (6*K+64) - S >= 10*K+186 := by omega

theorem stronger_low_bound (L K W h S : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hs : S >= 4*L - 2*K - 4)
    (hspan : h+S <= W) : h <= 4*L - 18*K - 252 := by omega

theorem a_is_lower (L K h H : Int)
    (hk : K >= 0)
    (hh : h <= 4*L - 18*K - 252)
    (ha : H <= h+2*L+(6*K+64)) :
    H <= 6*L - 8*K - 64 := by omega

theorem outer_two_a_minus (L K W h M A1 A2 B C1 C2 T : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L-2*K-3)
    (hm : M = W-h-2*L)
    (hk : K >= 0)
    (hl : L >= 20*K+200)
    (ha1 : A1 <= 6*K+64) (ha2 : A2 <= 6*K+64)
    (hb : B >= 0)
    (hc1 : C1 >= 2*L-(6*K+64))
    (hc2 : C2 >= 2*L-(6*K+64))
    (ht : T = B+C1+C2-A1-A2) (htm : T <= M) : False := by omega

theorem mixed_lower_b_plus (L K W h A B C T M : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hm : M = W-h-2*L)
    (ha : A <= 6*K+64)
    (hc : C >= 2*L-(6*K+64))
    (ht : T = B+C-A) (htm : T <= M) :
    h+2*L+B <= 6*L-8*K-64 := by omega

theorem mixed_lower_b_minus (L K W h A B C T M : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hm : M = W-h-2*L)
    (hk : K >= 0)
    (ha : A <= 6*K+64)
    (hc : C <= M)
    (ht : T = A+C-B) (htl : T >= 2*L-2*K-4) :
    h+2*L+B <= 6*L-8*K-64 := by omega

theorem two_c_b_minus (L K W h B C1 C2 T M : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L-2*K-3)
    (hk : K >= 0)
    (hm : M = W-h-2*L)
    (hc1 : C1 >= 2*L-(6*K+64))
    (hc2 : C2 >= 2*L-(6*K+64))
    (ht : T = C1+C2-B) (htm : T <= M) :
    h+2*L+B >= 6*L+2*K := by omega

theorem two_c_b_plus (L K W h B C1 C2 T M : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L-2*K-3)
    (hk : K >= 0)
    (hm : M = W-h-2*L)
    (hc1 : C1 <= M)
    (hc2 : C2 >= 2*L-(6*K+64))
    (ht : T = B+C1-C2) (htl : T >= 2*L-2*K-4) :
    h+2*L+B >= 6*L+2*K := by omega

-- The old fixed-margin two-lower-target estimate cannot exclude two left
-- targets at logarithmic slack. It DOES exclude opposite signs, since one
-- gap is at least L and one at least 10K+186 (integer multiplication check).
-- The following exact linear consequences supply those gap bounds.

theorem outer_left_gap (L K W h H : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L-2*K-3)
    (hH : H >= h+2*L-(6*K+64)) :
    h+H-W >= 10*K+186 := by omega

theorem outer_right_gap (L K W h H : Int)
    (hw : W <= 8*L - 20*K - 256)
    (hh : h >= 3*L-2*K-3)
    (hH : H >= h+2*L-(6*K+64)) :
    2*H-W >= 2*L+4*K+122 := by omega

#print axioms short_is_short
#print axioms stronger_low_bound
#print axioms a_is_lower
#print axioms outer_two_a_minus
#print axioms mixed_lower_b_plus
#print axioms mixed_lower_b_minus
#print axioms two_c_b_minus
#print axioms two_c_b_plus
#print axioms outer_left_gap
#print axioms outer_right_gap

end PrimeLogMargin97
