import Std
namespace Anchor
variable {R : Type} [Lean.Grind.CommRing R]
structure V (R : Type) where
  x : R
  y : R
  z : R
@[ext] theorem V.ext' (u v : V R) (hx : u.x = v.x) (hy : u.y = v.y) (hz : u.z = v.z) : u = v := by
  cases u; cases v; simp_all
def add (u v : V R) : V R := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def smul (k : R) (u : V R) : V R := ⟨k*u.x,k*u.y,k*u.z⟩
def dot (a b c : R) (u v : V R) := a*u.x*v.x + b*u.y*v.y + c*u.z*v.z
def cross (ia ib ic : R) (u v : V R) : V R :=
  ⟨ia*(u.y*v.z-u.z*v.y), ib*(u.z*v.x-u.x*v.z), ic*(u.x*v.y-u.y*v.x)⟩
theorem triple (a b c ia ib ic d : R) (ha : a*ia=1) (hb : b*ib=1) (hc : c*ic=1) (hd : d=ia*ib*ic) (u v : V R) :
  cross ia ib ic (cross ia ib ic v u) u =
  add (smul (d*dot a b c v u) u) (smul (-d*dot a b c u u) v) := by
  apply V.ext' <;> simp [cross,add,smul,dot] <;> grind
theorem orthogonal (a b c ia ib ic : R) (ha : a*ia=1) (hb : b*ib=1) (hc : c*ic=1) (u v : V R) :
  dot a b c (cross ia ib ic v u) u = 0 := by
  simp [dot,cross]
  grind
theorem repeated_component (lambda delta q d r : R) :
  (r - lambda*lambda*d*q*r) - (1+delta*q)*r = -(lambda*lambda*d+delta)*q*r := by grind
structure H (R : Type) where
  w : R
  x : R
  y : R
  z : R
@[ext] theorem H.ext' (u v : H R) (hw : u.w=v.w) (hx : u.x=v.x) (hy : u.y=v.y) (hz : u.z=v.z) : u=v := by
  cases u; cases v; simp_all
def mulH (a b : R) (u v : H R) : H R :=
  ⟨u.w*v.w + a*u.x*v.x + b*u.y*v.y - a*b*u.z*v.z,
   u.w*v.x + u.x*v.w - b*u.y*v.z + b*u.z*v.y,
   u.w*v.y + u.y*v.w + a*u.x*v.z - a*u.z*v.x,
   u.w*v.z + u.z*v.w + u.x*v.y-u.y*v.x⟩
theorem assocH (a b : R) (u v w : H R) : mulH a b (mulH a b u v) w = mulH a b u (mulH a b v w) := by
  apply H.ext' <;> simp [mulH] <;> grind
theorem boost_det (r s u v : R) :
  (1+r*u+s*v)^2+(r*v-s*u)^2-(r+u)^2-(s+v)^2 = (1-r^2-s^2)*(1-u^2-v^2) := by grind
theorem boost_rotation_norm (r s u v : R) :
  (1+r*u+s*v)^2+(r*v-s*u)^2 = 1+2*(r*u+s*v)+(r^2+s^2)*(u^2+v^2) := by grind
theorem boost_polar_numerator (r s u v : R) :
  ((1+r*u+s*v)*(s+v)-(r*v-s*u)*(r+u))^2 +
  ((1+r*u+s*v)*(r+u)+(r*v-s*u)*(s+v))^2 =
  ((1+r*u+s*v)^2+(r*v-s*u)^2)*((r+u)^2+(s+v)^2) := by grind
#print axioms triple
#print axioms orthogonal
#print axioms repeated_component
#print axioms assocH
#print axioms boost_det
#print axioms boost_rotation_norm
#print axioms boost_polar_numerator
end Anchor
