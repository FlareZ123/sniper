import Std

theorem contractivity_numerator (r c1 c2 : Int) :
    (c1-r)*(1-2*r*c2+r^2)-(c2-r)*(1-2*r*c1+r^2)
      = (c1-c2)*(1-r^2) := by grind

theorem transport_cancel (k m b q V Q : Int)
    (hv : V = -m*(1+b)) (hq : Q = q) :
    k*q*V+k*m*(1+b)*Q = 0 := by grind

theorem seam_degree (J L : Int) :
    J+(J-1)+2*(L-J)=2*L-1 := by omega

theorem phase_endpoint (d t : Int) :
    (d*t+1)*(d-1)-(d-1)=d*t*(d-1) := by grind

theorem first_extremum_value :
    (54 : Int)-216+108-16+1 = -69 := by decide

#print axioms contractivity_numerator
#print axioms transport_cancel
#print axioms seam_degree
#print axioms phase_endpoint
#print axioms first_extremum_value
