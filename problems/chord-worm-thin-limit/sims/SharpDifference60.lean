import Std

namespace SharpDifference60

theorem disjoint_identity (h r : Rat) :
    h*r^2-r-(4*h-2) = (r-2)*(h*(r+2)-1) := by grind

theorem equal_length_identity (h c v v0 r : Rat) :
    h*c*v^2-r*v-(h*c*v0^2-r*v0) =
      (v-v0)*(h*c*(v+v0)-r) := by grind

theorem low_height_identity (h r : Rat) :
    2*h-r-(4*h-2)*(1-r^2/2) =
      (1-r)*(2-2*h-(2*h-1)*r) := by grind

theorem high_height_identity (h r r0 : Rat)
    (hr : 2*h*r0 = 1+r0^2/2) :
    r0*(2*h-r)-(1-r^2/2) = (r-r0)^2/2 := by grind

theorem thickness_identity (h r t : Rat)
    (hr : 2*h*r = 1+r^2/2) (ht : t = 1-r^2/2) :
    2*h*r-t = r^2 := by grind

theorem trapezoid_energy (r : Rat) :
    2*(r/2)^2 = r^2/2 := by grind

end SharpDifference60

#print axioms SharpDifference60.disjoint_identity
#print axioms SharpDifference60.equal_length_identity
#print axioms SharpDifference60.low_height_identity
#print axioms SharpDifference60.high_height_identity
#print axioms SharpDifference60.thickness_identity
#print axioms SharpDifference60.trapezoid_energy
