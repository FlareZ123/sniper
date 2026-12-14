import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 200000
namespace CapThirteenOrdered65

-- Hall deficiency estimate for any subset of blocked edges and intact cycles.
theorem hall_deficiency (e z J s w g : Int)
    (hz : 0 ≤ z) (he : e ≤ J) (hw : e+3*z ≤ w)
    (hg : w ≤ 2*g+s) : 2*(e+z-g) ≤ J+s := by omega

theorem selected_count (b s n J D M : Int)
    (hn : n=2*b+s) (hd : 2*D≤J+s) (hm : M≥b+s-D) :
    2*M ≥ n-J := by omega

-- Shared line corrections at most five times the summed pair deficits.
theorem joint_charge (Q m k v r F J product : Int)
    (hq : Q≥6*m-r) (hm : 2*m=2*k-v)
    (inc : 4*Q-12*k+2*(F+J)≤product+5*(6*m-Q)) :
    2*(F+J)≤product-12*k+12*v+9*r := by omega

theorem directional_charge (N u P_G P_u Sx Sy bx by_ A B sx sy : Int)
    (hp : P_u≤u) (bon : bx+by_≤N-P_G)
    (hx : Sx≤sx) (hxb : Sx≤B+by_)
    (hy : Sy≤sy) (hyb : Sy≤A+bx)
    (bn : 0≤bx ∧ 0≤by_) :
    P_G+P_u+Sx+Sy≤N+u+min sx B+min sy A := by omega

theorem split_deficit (a ax ay u ux uy d dx dy n22 nx ny H Hx Hy r rx ry : Int)
    (ha : a=ax+ay) (hu : u=ux+uy) (hd : d=dx+dy) (hn : n22=nx+ny)
    (hh : H=Hx+Hy) (hr : r=2*d+2*a-u-2*n22-H)
    (hX : rx=2*ax+ux+2*dx-2*uy-2*ny-Hy)
    (hY : ry=2*ay+uy+2*dy-2*ux-2*nx-Hx) : rx+ry=r := by omega

theorem ordered_lower (G n22 F J n M K : Int)
    (hs : n≥G-2*n22-F) (hm : 2*M≥n-J) (hc : F+J≤K) :
    2*M≥G-2*n22-K := by omega

theorem double_density (k c N M : Int)
    (hm : 2*M≥k-2*c-N) (hb : 11*M≤2*k+22-12*c) :
    7*k+2*c≤11*N+44 := by omega

theorem double_length52 (N c : Int)
    (hc : c≥0) (hd : 7*52+2*c≤11*N+44)
    (hi : 12*52+2*N≤26*26) : False := by omega

theorem double_minimum (k c N : Int)
    (hc : c≥0) (hk : k≥52) (even : k%2=0) (neq : k≠52)
    (hd : 7*k+2*c≤11*N+44) : 54≤k ∧ 31≤N := by omega

#print axioms hall_deficiency
#print axioms selected_count
#print axioms joint_charge
#print axioms directional_charge
#print axioms split_deficit
#print axioms ordered_lower
#print axioms double_density
#print axioms double_length52
#print axioms double_minimum
end CapThirteenOrdered65
