import Lean

-- Rational scalar identities underlying the real geometric proof.
theorem cyclic_rank_one (u r m Y B V E : Rat)
    (hm : m = r+u) (hv : m*V = B^2+m*E^2) :
    u*m*(Y-B)^2+u*r*m*E^2+r*m*Y^2-u*r*m*V = (m*Y-u*B)^2 := by grind

theorem cyclic_zero_power (r Y B V E : Rat)
    (hv : r*V = B^2+r*E^2) :
    (Y-B)^2+r*E^2-r*V = Y*(Y-2*B) := by grind

theorem same_ray_midpoint (a b k : Rat) :
    (b*k-a)^2-(b-a*k)^2 = (a^2-b^2)*(1-k^2) := by grind

theorem same_ray_half_angle (s t x y rp rq : Rat)
    (hxy : 2*x*y = -(2*s*t)) :
    4*s*t*((rq-rp)*x)*(-(rq+rp)*y) = (rq^2-rp^2)*(2*s*t)^2 := by grind

theorem cross_distance (r r' d d' L : Rat)
    (hd : r+d = 1/4) (hd' : r'+d' = 1/4) (hL : L=r+r') :
    L+d+d' = 1/2 := by grind

theorem opposite_spheres (S X : Rat) :
    (S-1/4-X^2)^2+4*X^2*(S-1/2) =
    (S-(1/4-X^2+X))*(S-(1/4-X^2-X)) := by grind

theorem opposite_cylinder_sum (J X L x r rp : Rat)
    (hL : L^2 = r+rp) (hX : X^2*L^2 = r*rp) :
    rp*(L*J-2*r*x)^2+r*(L*J+2*rp*x)^2 =
      L^4*J^2+4*X^2*L^4*x^2 := by grind

def Hexp : Rat := 3/11+1/1000
def Rexp : Rat := 5/11+1/1000
def Texp : Rat := 2/11+1/2000
def Eexp : Rat := 27/11
def Lexp : Rat := 2-6*Hexp-1/200
def Bexp : Rat := 6/11+6/1000
def Safe : Rat := Eexp-1/10000

theorem exponent_effective_partners : 1-3*Hexp < Lexp ∧ (2 : Rat)/200 < Lexp := by decide +kernel

theorem exponent_degree_tail : 6-(39/5)*Rexp < Safe ∧ (6 : Rat)/5 < Safe := by decide +kernel

theorem exponent_linear_and_K : 1+5*Hexp < Safe ∧ (2 : Rat) < Safe ∧ 5/2+(Texp-Hexp)/2 < Safe := by decide +kernel

theorem exponent_rich_circle_removal :
    (3 : Rat)/200+2*(6/11)+(1-Hexp)*(9/11)+6*Hexp*(5/11) < Safe ∧
    3/200+4/3+(1-Hexp)*(2/3)+6*Hexp*(1/3) < Safe ∧
    3/200+2 < Safe ∧ 3/200+1+5*Hexp < Safe := by decide +kernel

theorem exponent_cyclic_weights :
    (3+5*Hexp+(6/13)*Rexp+(12/13)*Lexp)/2 < Safe ∧
    (3+5*Hexp+(2/3)*Rexp+(2/3)*Lexp)/2 < Safe ∧
    (3+5*Hexp+Rexp)/2 < Safe := by decide +kernel

theorem exponent_opposite_tail : 6*Rexp-12*Texp ≤ Bexp ∧ 2*Rexp-2*Texp ≤ Bexp ∧ Rexp ≤ Bexp := by decide +kernel

theorem exponent_spatial_circle : (2 : Rat)/3+1+1/6 < 15/7 ∧ 6/11+30/22+3/22 < 15/7 := by decide +kernel

theorem exponent_opposite_energy :
    (1+5*Hexp+2+Rexp)/2 < Safe ∧
    (1+5*Hexp+15/7+Bexp/4+Rexp/2)/2 < Safe := by decide +kernel

theorem exponent_axis_sum :
    Safe+2/40000 < Eexp-1/100000 ∧
    Eexp-(29/44)*(1/40000) < Eexp-1/100000 ∧
    (11 : Rat)/5 < Eexp-1/100000 := by decide +kernel

theorem exponent_nonsupported_energy : 2*Eexp-(1+5*Hexp) = 28/11-1/200 := by decide +kernel

#print axioms cyclic_rank_one
#print axioms cyclic_zero_power
#print axioms same_ray_midpoint
#print axioms same_ray_half_angle
#print axioms cross_distance
#print axioms opposite_spheres
#print axioms opposite_cylinder_sum
#print axioms exponent_effective_partners
#print axioms exponent_degree_tail
#print axioms exponent_linear_and_K
#print axioms exponent_rich_circle_removal
#print axioms exponent_cyclic_weights
#print axioms exponent_opposite_tail
#print axioms exponent_spatial_circle
#print axioms exponent_opposite_energy
#print axioms exponent_axis_sum
#print axioms exponent_nonsupported_energy
