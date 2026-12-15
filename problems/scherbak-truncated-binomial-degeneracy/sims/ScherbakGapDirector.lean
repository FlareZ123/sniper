import Lean

theorem cube_family_product (s : Int) :
    (s*s+s+1)*(s*s-s) = s*(s*s*s-1) := by grind

theorem cube_family_linear (s : Int) :
    (s*s+s+1)+(s*s-s)-1 = 2*s*s := by grind

theorem cube_discriminant (s : Int) :
    (2*s*s)^2*(s^3-1) = 4*((s*s+s+1)*(s*s-s))*s^3 := by grind

theorem gap_prefix_size (s : Int) :
    s^3+s^2+s-(2*s+s*(s-1)) = s^3 := by grind

theorem gap_upper_bound (s g : Int) (h : (s-1)^3 < g) :
    s^3+s^2+s-g <= 4*s^2-2*s := by grind

theorem divisor_rearrangement (r e d : Int)
    (h : r^2*(d-r-1) = e*(r^2+4*d)) :
    (r^2-4*e)*(4*d+r^2) = r^2*(r+2)^2 := by grind

theorem divisor_rearrangement_back (r e d : Int)
    (h : (r^2-4*e)*(4*d+r^2) = r^2*(r+2)^2) :
    r^2*(d-r-1) = e*(r^2+4*d) := by grind

#print axioms cube_family_product
#print axioms cube_family_linear
#print axioms cube_discriminant
#print axioms gap_prefix_size
#print axioms gap_upper_bound
#print axioms divisor_rearrangement
#print axioms divisor_rearrangement_back
