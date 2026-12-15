import Std

/-! Exact rational polynomial identities underlying the parabolic-arc
construction in agent57-area-second-order.md. Integrals, line laws,
Hausdorff entropy, and probability remain proved in prose. -/
namespace WulffCap57

def areaInf : Rat := 61/432
def c0 : Rat := 1/(12*areaInf)
def h (s : Rat) : Rat := c0*(s*s-s/2+5/2)
def px (s : Rat) : Rat := c0*(1/2-2*s)
def py (s : Rat) : Rat := c0*(5/2-s*s)
def qx (r s : Rat) : Rat := r*px s
def qy (r s d : Rat) : Rat := r*(py s+c0*d*d)

theorem c0_exact : c0 = 36/61 := by grind [c0,areaInf]

theorem contact (s : Rat) : py s-s*px s = h s := by
  grind [py,px,h]

theorem tangent_gap (r s d u : Rat) :
    qy r s d-u*qx r s-r*h u = r*c0*(d*d-(u-s)*(u-s)) := by
  grind [qx,qy,h,px,py]

theorem contact_left (r s d : Rat) :
    qy r s d-(s-d)*qx r s = r*h (s-d) := by
  have t := tangent_gap r s d (s-d)
  grind

theorem contact_right (r s d : Rat) :
    qy r s d-(s+d)*qx r s = r*h (s+d) := by
  have t := tangent_gap r s d (s+d)
  grind

theorem left_x_difference (r s d : Rat) :
    qx r s-r*px (s-d) = -2*r*c0*d := by grind [qx,px]

theorem right_x_difference (r s d : Rat) :
    qx r s-r*px (s+d) = 2*r*c0*d := by grind [qx,px]

-- Polynomial antiderivatives evaluated at endpoints, not an integral API.
def capPrimitive (d u : Rat) : Rat := d*d*u-u*u*u/3

theorem cap_mass (r d : Rat) :
    (r*c0/6)*(capPrimitive d d-capPrimitive d (-d)) = (2*c0/9)*r*d*d*d := by
  grind [capPrimitive]

def areaPrimitive (d u : Rat) : Rat := d*d*u-d*u*u+u*u*u/3

theorem cap_area (r d : Rat) :
    4*r*r*c0*c0*(areaPrimitive d d-areaPrimitive d 0) = (4/3)*r*r*c0*c0*d*d*d := by
  grind [areaPrimitive]

theorem cap_rate (n r d : Rat) (hn : n*r*d*d*d = 1) :
    n*((2*c0/9)*r*d*d*d) = 2*c0/9 := by grind

#print axioms c0_exact
#print axioms contact
#print axioms tangent_gap
#print axioms contact_left
#print axioms contact_right
#print axioms left_x_difference
#print axioms right_x_difference
#print axioms cap_mass
#print axioms cap_area
#print axioms cap_rate
end WulffCap57
