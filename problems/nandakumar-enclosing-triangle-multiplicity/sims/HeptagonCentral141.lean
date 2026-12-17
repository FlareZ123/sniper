import Std

namespace HeptagonCentral141

-- Numerator identity behind the positive same-contact displacement.
theorem tie_displacement (k t : Rat) :
  (1 + k^2*t)^2 + k^2*(1+t)*(2*k+1-k^2*t)
    - k*(1+t)*(k+1)^2 = (k-1)^2*(k+1)*(1-k*t) := by grind

-- Stable sine numerator: avoid subtraction of nearly equal square roots.
theorem rotation_numerator (a b l r : Rat)
    (h : l^2-r^2 = a^2-b^2) :
    (a*l-b*r)*(l+r) = (a-b)*(l*(l+r)+b*(a+b)) := by grind

-- At a stationary singleton, (uv)^2 <= 2 u J/(1+u^2)
-- after clearing denominators; strict stability gives the strict inequality.
theorem stationarity_bound (u v j : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hj : j*(1+v^2)=2*u*v^2)
    (hs : (1+u^2)*(1+v^2)<4) :
    (u*v)^2*(1+u^2) < 2*u*j := by
  have hv2 : 0 < v*v := Rat.mul_pos hv hv
  have hp : 0 < 1+v^2 := by grind
  have huv : 0 < u*v := Rat.mul_pos hu hv
  have hm : 0 < (u*v)^2 := by
    have hh := Rat.mul_pos huv huv
    grind
  have h2 := Rat.mul_lt_mul_of_pos_left hs hm
  have h3 : 2*u*j*(1+v^2)=4*(u*v)^2 := by grind
  by_cases hn : (u*v)^2*(1+u^2) < 2*u*j
  · exact hn
  · have hn' : 2*u*j ≤ (u*v)^2*(1+u^2) := by grind
    have h4 := Rat.mul_le_mul_of_nonneg_right hn' (Rat.le_of_lt hp)
    grind

theorem tangent_cap (u V : Rat) (h0 : 0 < u) (h1 : u ≤ V) (h2 : V < 1) :
    u*(1+V^2) ≤ V*(1+u^2) := by
  have h : V*(1+u^2)-u*(1+V^2)=(V-u)*(1-u*V) := by grind
  have hv : 0 < V := by grind
  have huv : u*V < V := by
    have hh := Rat.mul_lt_mul_of_pos_right (show u < 1 by grind) hv
    grind
  have hprod := Rat.mul_nonneg (show 0 ≤ V-u by grind) (show 0 ≤ 1-u*V by grind)
  grind

end HeptagonCentral141

#print axioms HeptagonCentral141.tie_displacement
#print axioms HeptagonCentral141.rotation_numerator
#print axioms HeptagonCentral141.stationarity_bound
#print axioms HeptagonCentral141.tangent_cap
