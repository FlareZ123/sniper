import Lean
set_option maxHeartbeats 1500000

-- The regular meridional center c=r e_rho has |X-c|^2=1/4.
-- The axial component of grad F is 8r (r+u) z.
theorem gradient_axial (r u z : Rat) :
    8*r*u*z+8*r*r*z=8*r*(r+u)*z := by grind

-- At a same-center tangency, the torus parallel curvature differs from
-- that of the radius-half sphere by -2r/A, where A=r+u.
theorem curvature_difference (r u A : Rat) (hA : A=r+u)
    : (2*u-2*A) = -2*r := by grind

-- Right-triangle edge with |p-x|=1: a q=t*n along the common normal
-- to three source differences has a unique nonzero t.
theorem right_neighbor_unique (t a : Rat) (ht : t != 0)
    (h : t*t=t*a) : t=a := by grind

-- K_(3,C)-free endpoint partner graph gives effective exponent (5/3)(1-3h).
theorem endpoint_energy_exponents :
    let r : Rat := 5/11+1/1000
    let h : Rat := 3/11+1/1000
    let l := (5/3)*(1-3*h)
    (3+5*h+(6/13)*r+(12/13)*l)/2 = (694121/286000 : Rat) /\
    (3+5*h+(2/3)*r+(2/3)*l)/2 = (482231/198000 : Rat) /\
    (3+5*h+r)/2 = (26533/11000 : Rat) /\
    (694121/286000 : Rat) < (27/11-1/10000 : Rat) /\
    (482231/198000 : Rat) < (27/11-1/10000 : Rat) /\
    (26533/11000 : Rat) < (27/11-1/10000 : Rat) := by grind

#print axioms gradient_axial
#print axioms curvature_difference
#print axioms right_neighbor_unique
#print axioms endpoint_energy_exponents
