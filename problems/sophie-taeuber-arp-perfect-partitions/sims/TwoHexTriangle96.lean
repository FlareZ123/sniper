import Std

namespace TwoHexTriangle96

set_option maxHeartbeats 10000000
set_option maxRecDepth 10000

-- Closure of the two outer chains when the second end is nonflat.
theorem nonflat_chain_bound (S h0 h1 h2 h3 h4 b k1 k3 k4 : Int)
    (hp1 : 0<h1) (hp2 : 0<h2) (hp4 : h4<=S)
    (hk4 : k4<=S) (hk : k3<k1) (hh : h3<h2)
    (hc1 : h1+h2=h4+b) (hc2 : h0+h1=h3+h4)
    (hc3 : b+k1=k3+k4) :
    b<S+1 ∧ h1<=2*S ∧ h2<=2*S ∧ h3<=2*S ∧ h0<=3*S := by omega

-- Closure of the flat-end chains forces the common side and K's first
-- outer side to exceed twice the H middle side minus its short end.
theorem flat_chain_bound (a b c h1 h2 h3 h4 k1 k2 k3 k4 : Int)
    (_ha : 0<a) (hh1 : h2<h1) (hh2 : h3<h2)
    (hk1 : k2<k1) (hk2 : k3<k2) (hk3 : k4<k3) (hk4 : 0<k4)
    (hc1 : h1+h2=h4+b) (hc2 : a+h1=h3+h4)
    (hc3 : k1+k2=k4+c) (hc4 : b+k1=k3+k4) :
    b<k4 ∧ k1<c ∧ c<2*k1 ∧ 2*h3-h4<k1 ∧ a<h4 := by omega

private theorem square_cancel (x y : Int) (_hx : 0<=x) (hy : 0<=y)
    (h : x*x<=y*y) : x<=y := by
  by_cases hh : x<=y
  · exact hh
  · have hs := Int.mul_self_lt_mul_self hy (show y<x by omega)
    omega

private theorem mul_bound (x y X Y : Int)
    (_hx : 0<=x) (hy : 0<=y) (hX : x<=X) (hY : y<=Y)
    (hX0 : 0<=X) : x*y<=X*Y := by
  have h1 := Int.mul_le_mul_of_nonneg_right hX hy
  have h2 := Int.mul_le_mul_of_nonneg_left hY hX0
  omega

-- The middle wedge is bounded above by 2*d*x+d^2 and the common
-- boundary tile has area at least 2*d*k.  At the flat end k>2*x-h4.
-- If x>=4 sqrt(M), the two near-equal areas cannot coexist.
theorem long_middle_bound (M A x d k h4 : Int)
    (hM : 0<M) (hx : 0<=x) (hd : 0<=d) (hh4 : 0<=h4)
    (hA : 2*M<=3*A) (hh4sq : h4*h4<=M)
    (hk : 2*x-h4<k) (hwedge : A<=2*d*x+d*d)
    (hbase : 2*d*x<=M) (hshared : 2*d*k<=M) : x*x<16*M := by
  by_cases h : x*x<16*M
  · exact h
  · have hs : (4*h4)*(4*h4)<=x*x := by grind
    have hshort := square_cancel (4*h4) x (by omega) hx hs
    have hkl : 7*x<4*k := by omega
    have hm := Int.mul_le_mul_of_nonneg_right (show 7*x<=4*k by omega) (show 0<=2*d by omega)
    have hb : 7*(2*d*x)<=4*M := by grind
    have hd0 := Int.mul_nonneg hd hd
    have hs2 := Int.mul_self_le_mul_self (Int.mul_nonneg (show 0<=2*d by omega) hx) hbase
    have hsq := Int.mul_le_mul_of_nonneg_left (show 16*M<=x*x by omega) (Int.mul_nonneg (show 0<=4*d by omega) hd)
    have hbd : 64*(d*d)<=M := by
      by_cases hg : 64*(d*d)<=M
      · exact hg
      · have ht := Int.mul_lt_mul_of_pos_right (show M<64*(d*d) by omega) hM
        grind
    grind

-- Once the first middle side is below 4 sqrt(M), its pentagon area
-- forces d>sqrt(M)/16, which controls the second chain's first side.
theorem middle_gap_lower (M A x d : Int)
    (hM : 0<M) (hx : 0<=x) (hd : 0<=d)
    (hA : 2*M<=3*A) (hxcap : x*x<=16*M)
    (hwedge : A<=2*d*x+d*d) : M<256*d*d := by
  by_cases h : M<256*d*d
  · exact h
  · have hp := mul_bound (256*d*d) (x*x) M (16*M)
          (Int.mul_nonneg (show 0<=256*d by omega) hd) (Int.mul_nonneg hx hx) (by omega) hxcap (by omega)
    have hs : (4*d*x)*(4*d*x)<=M*M := by grind
    have hprod := square_cancel (4*d*x) M (Int.mul_nonneg (show 0<=4*d by omega) hx) (by omega) hs
    grind

-- Lower bound for the common gap and the shared pentagon area imply
-- k<8 sqrt(M), without a restriction on the parent's aspect ratio.
theorem second_chain_cap (M d k : Int)
    (hM : 0<M) (hd : 0<=d) (hk : 0<=k)
    (hlower : M<256*d*d) (hshared : 2*d*k<=M) : k*k<64*M := by
  by_cases h : k*k<64*M
  · exact h
  · have hp := Int.mul_le_mul_of_nonneg_left (show 64*M<=k*k by omega) (Int.mul_nonneg (show 0<=256*d by omega) hd)
    have hs := Int.mul_self_le_mul_self (Int.mul_nonneg (show 0<=2*d by omega) hk) hshared
    have hlt := Int.mul_lt_mul_of_pos_right hlower (show 0<64*M by omega)
    grind

-- The exact shared-boundary formula is a lower bound with the same d
-- used for the previous middle wedge; this is the key cross-chain link.
theorem shared_boundary_lower (h4 d k K : Int)
    (hh4 : 0<=h4) (hd : 0<=d) (hk : 0<=k)
    (hK : K=h4*h4+2*d*h4+2*k*(d+h4)) : 2*d*k<=K := by
  have h1 := Int.mul_nonneg hh4 hh4
  have h2 := Int.mul_nonneg hd hh4
  have h3 := Int.mul_nonneg hk hh4
  grind

-- The ordinary middle wedge satisfies the two-sided area window.
theorem middle_wedge_window (x d e K : Int)
    (he : 0<=e) (hed : e<=d) (hK : K=2*d*(x+e)-e*e) :
    2*d*x<=K ∧ K<=2*d*x+d*d := by
  have h0 := Int.mul_nonneg he (show 0<=2*d-e by omega)
  have h1 := Int.mul_nonneg (show 0<=d-e by omega) (show 0<=d-e by omega)
  grind

end TwoHexTriangle96
#print axioms TwoHexTriangle96.nonflat_chain_bound
#print axioms TwoHexTriangle96.flat_chain_bound
#print axioms TwoHexTriangle96.long_middle_bound
#print axioms TwoHexTriangle96.middle_gap_lower
#print axioms TwoHexTriangle96.second_chain_cap
#print axioms TwoHexTriangle96.shared_boundary_lower
#print axioms TwoHexTriangle96.middle_wedge_window
