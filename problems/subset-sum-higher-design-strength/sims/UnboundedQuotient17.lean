import DistanceReduction17
set_option maxHeartbeats 1500000
namespace Near17

theorem n0_smallProduct (q r e : Int) (hq : r*r<q) (hr : 1<=r) (he : 1<=e)
    (hs : 4*e<3*r) (hd : q ∣ (2*e-r)*(4*e-r)) : r=2*e ∨ r=4*e := by
  have hr2 := Int.mul_pos (show 0<r by omega) (show 0<r by omega)
  have hp := Int.mul_pos (show 0<2*e by omega) (show 0<3*r-4*e by omega)
  have hh : r*r-(2*e-r)*(4*e-r)=2*e*(3*r-4*e) := by grind
  have hh2 : (2*e-r)*(4*e-r)+r*r=2*((2*e-r)*(2*e-r)+r*e) := by grind
  have hsquare : 0<=(2*e-r)*(2*e-r) := by
    by_cases h : 0<=2*e-r
    · exact Int.mul_nonneg h h
    · have h' := Int.mul_nonneg (show 0<= -(2*e-r) by omega) (show 0<= -(2*e-r) by omega)
      have hh : (-(2*e-r))*(-(2*e-r))=(2*e-r)*(2*e-r) := by grind
      omega
  have hpos := Int.mul_pos (show 0<r by omega) (show 0<e by omega)
  have hz := dvd_small q _ (by omega) (by omega) (by omega) hd
  have h := Int.mul_eq_zero.mp hz
  omega

theorem zero_factor_identity (q r e ell F a : Int)
    (h1 : r*r=ell*q+F) (h2 : 2*F=(a*r-ell)*e) :
    F*(2*q-e)=r*(a*q-r)*e := by grind

theorem zero_factor_ratio (q r e ell F a c t : Int) (he : e≠0)
    (h1 : r*r=ell*q+F) (h2 : 2*F=(a*r-ell)*e)
    (hct : c*F=t*e*(e+2*q)) : c*(r*(a*q-r))=t*(4*q*q-e*e) := by
  have hF := zero_factor_identity q r e ell F a h1 h2
  have hz : e*(c*(r*(a*q-r))-t*(4*q*q-e*e))=0 := by
    calc
      _ = c*(F*(2*q-e))-t*e*(e+2*q)*(2*q-e) := by rw [hF]; grind
      _ = 0 := by rw [← hct]; grind
  have hh := (Int.mul_eq_zero.mp hz).resolve_left he
  omega

theorem zero_factor_order (q r e ell F a D : Int) (hq : q≠0)
    (h1 : r*r=ell*q+F) (h2 : 2*F=(a*r-ell)*e)
    (hres : (2*D*q+e)*F=(2*q-r)*(4*q-r)*(e+2*q)) :
    (2*r*(a*q-r)*e)*D=4*q*((2*q-r)*(4*q-r))-e*e*(8*q+(a-6)*r) := by
  have hF := zero_factor_identity q r e ell F a h1 h2
  have h3 : (2*D*q+e)*(r*(a*q-r)*e)=(2*q-r)*(4*q-r)*(4*q*q-e*e) := by
    calc
      _ = ((2*D*q+e)*F)*(2*q-e) := by rw [← hF]; grind
      _ = _ := by rw [hres]; grind
  have hz : q*((2*r*(a*q-r)*e)*D-(4*q*((2*q-r)*(4*q-r))-e*e*(8*q+(a-6)*r)))=0 := by grind
  have hh := (Int.mul_eq_zero.mp hz).resolve_left hq
  omega

#print axioms n0_smallProduct
#print axioms zero_factor_identity
#print axioms zero_factor_ratio
#print axioms zero_factor_order
end Near17
