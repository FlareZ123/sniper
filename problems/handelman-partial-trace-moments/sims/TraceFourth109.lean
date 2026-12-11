import Lean
namespace TraceFourth109
open Lean.Grind
variable {R : Type} [CommRing R]

theorem center_square (z r t s : R) (h : z*r = 1) :
    (z^2+t*z+s*r)^2 =
    z^4+2*t*z^3+2*s*z+t^2*z^2+2*t*s+s^2*r^2 := by grind

theorem center_cube (z r t s : R) (h : z*r = 1) :
    (z^2+t*z+s*r)^3 =
    z^6+3*t*z^5+3*t^2*z^4+(3*s+t^3)*z^3+
    6*t*s*z^2+3*t^2*s*z+3*s^2+3*t*s^2*r+s^3*r^3 := by grind

theorem center_fourth0 (z r s : R) (h : z*r = 1) :
    (z^2+s*r)^4 = z^8+4*s*z^5+6*s^2*z^2+4*s^3*r+s^4*r^4 := by grind

theorem third_diff (x v : R) :
    (x+v)^3-(x-v)^3 = 2*(3*x^2*v+v^3) := by grind
theorem fourth_diff (x v : R) :
    (x+v)^4-(x-v)^4 = 8*(x^3*v+x*v^3) := by grind
theorem fifth_diff (x v : R) :
    (x+v)^5-(x-v)^5 = 2*(5*x^4*v+10*x^2*v^3+v^5) := by grind

theorem solve_third {F : Type} [Field F] [IsCharP F 0] (u l : F) :
    let t := -(l^2*u)/6
    3*(2*t)+l^2*u=0 := by
  dsimp
  grind

theorem solve_fourth {F : Type} [Field F] [IsCharP F 0]
    (h2 h3 t l c2 c1 d : F) (hd : 3+l^2*d ≠ 0) :
    let s := -(h3+3*t*h2+t^3+l^2*(c2+t*c1))/(3+l^2*d)
    h3+3*t*h2+3*s+t^3+l^2*(c2+t*c1+s*d)=0 := by
  dsimp
  grind

theorem fourth_zero_limit (e2 e3 e5 : R) :
    3*(e5-2*e2*e3)+4*e3*e2=3*e5-2*e2*e3 := by grind

theorem limit_center_difference (z w s rz rw : R) (hz : z*rz=1) (hw : w*rw=1) :
    z^2+s*rz-(w^2+s*rw)=(z-w)*(z+w-s*rz*rw) := by grind

#print axioms center_square
#print axioms center_cube
#print axioms center_fourth0
#print axioms third_diff
#print axioms fourth_diff
#print axioms fifth_diff
#print axioms solve_third
#print axioms solve_fourth
#print axioms fourth_zero_limit
#print axioms limit_center_difference
end TraceFourth109
