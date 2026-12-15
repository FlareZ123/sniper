import Std

namespace HeptagonFarTie141

theorem tie_factor (k u v : Rat) :
  let A := 1 + k^2*v^2
  let B := k^2*(1+v^2)
  (B-A)*(B+u^2*A)+2*(1-k)*k*(1+u^2)*A =
    -(k-1)^2*(k^2*((1+u^2)*v^2-1)-2*k+u^2) := by grind

theorem tie_impossible (k u v : Rat)
    (hk : 1 < k) (hu : 0 < u) (hu1 : u < 1)
    (hv : (1+u^2)*v^2 < 1) :
    k^2*((1+u^2)*v^2-1)-2*k+u^2 < 0 := by
  have hk0 : 0 < k := by grind
  have hk2 := Rat.mul_pos hk0 hk0
  have hneg := Rat.mul_lt_mul_of_pos_left (show (1+u^2)*v^2-1 < 0 by grind) hk2
  have hus := Rat.mul_lt_mul_of_pos_left hu1 hu
  grind

theorem z_cap (u z : Rat) (hu : 0 < u) (hu1 : u < 50/79) (hz : 6/5 < z) :
    1+u^2 < z^2 := by
  have h1 := Rat.mul_lt_mul_of_pos_left hu1 hu
  have h2 := Rat.mul_lt_mul_of_pos_left hu1 (show (0:Rat)<50/79 by grind)
  have hz0 : 0 < z := by grind
  have h3 := Rat.mul_lt_mul_of_pos_left hz hz0
  have h4 := Rat.mul_lt_mul_of_pos_left hz (show (0:Rat)<6/5 by grind)
  grind

theorem far_poly (z j u c : Rat) (h : 2*u=j*(1+z^2)) :
  2*z^2*(1+u^2)+(1+z^2)*(1-u^2-2*c*u) =
  1+3*z^2+u^2*(z^2-1)-j*c*(1+z^2)^2 := by grind

end HeptagonFarTie141

#print axioms HeptagonFarTie141.tie_factor
#print axioms HeptagonFarTie141.tie_impossible
#print axioms HeptagonFarTie141.z_cap
#print axioms HeptagonFarTie141.far_poly
