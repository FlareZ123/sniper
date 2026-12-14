import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 200000
namespace CapThirteenRevive65

theorem two_color (n J deleted M : Int)
    (hd : 2*deleted ≤ J) (hm : 2*M ≥ n-deleted) : 4*M ≥ 2*n-J := by omega

theorem half_ordered (G n22 F J n M K : Int)
    (hs : n≥G-2*n22-F) (hm : 4*M≥2*n-J) (hc : F+J≤K) :
    4*M≥2*G-4*n22-F-K := by omega

theorem zero_dirty (d D Dmin z : Int)
    (hd : D≥Dmin) (hz : z≥0) (hzd : z≥d-D) :
    2*D+2*z≥2*Dmin+2*max 0 (d-Dmin) := by omega

theorem shared_records (Q m k v r F J product h : Int)
    (hq : Q≥6*m-r) (hm : 2*m=2*k-v)
    (inc : 4*Q-12*k+2*(F+J)≤product+10*h) :
    2*(F+J)≤product-12*k+12*v+4*r+10*h := by omega

theorem missing_deficit (rx L h hxs hys hss : Int)
    (hdef : rx≥2*hss+2*hxs+h+hys-L) (hL : L≥0) :
    L≥max 0 (2*hss+2*hxs+h+hys-rx) := by omega

theorem directional_secondary (F N u P_G P_u Sx Sy bx csy : Int)
    (hf : F=P_G+P_u+Sx+Sy) (hu : P_u≤u)
    (hb : P_G+bx≤N) (hy : Sy≤csy+bx) : Sx≥F-N-u-csy := by omega

theorem revival_lower (F N u Sx Sy limX limY zx zy csy csx : Int)
    (hS : Sx+Sy≥F-N-u)
    (hX : Sx≥F-N-u-csy) (hY : Sy≥F-N-u-csx)
    (hx : zx≥0) (hy : zy≥0)
    (hlx : Sx≤limX+zx) (hly : Sy≤limY+zy) :
    zx+zy ≥ max 0 (max (F-N-u-limX-limY)
      (max 0 (F-N-u-csy-limX)+max 0 (F-N-u-csx-limY))) := by omega

theorem revived_half (G n22 F J n M K z : Int)
    (hs : n≥G-2*n22-F+3*z) (hm : 4*M≥2*n-J) (hc : F+J≤K) :
    4*M≥2*G-4*n22-F-K+6*z := by omega

theorem revival_gain (C W C' W' z : Int)
    (hc : C'≤C-2*z) (hw : W'≤W+3*z) :
    12*C'+13*W'≤12*C+13*W+15*z := by omega

#print axioms two_color
#print axioms half_ordered
#print axioms zero_dirty
#print axioms shared_records
#print axioms missing_deficit
#print axioms directional_secondary
#print axioms revival_lower
#print axioms revived_half
#print axioms revival_gain
end CapThirteenRevive65
