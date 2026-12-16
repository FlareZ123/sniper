import Std
open Lean.Grind
namespace S5ReviewCore
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def U {R : Type u} [CommRing R] (x y z : R) : R := x+y+z
def V {R : Type u} [CommRing R] (x y z t : R) : R := x+t*t*y+t*z
def F {R : Type u} [CommRing R] (x y z t : R) : R := z*((1+t)*x+t*(1+t)*y-t*z)
def P {R : Type u} [CommRing R] (x y z t : R) : R := (1+2*t)*(x-y)-t*z
def Q {R : Type u} [CommRing R] (x y z t : R) : R := (-7-2*t)*x+(1+2*t)*y-z

theorem core_identities {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) :
    U x y z * P x y z t = F x y z t /\
    V x y z t * Q x y z t = F x y z t /\
    U x y z * V x y z t * F x y z t = 0 := by
  unfold U V F P Q
  constructor
  · grind
  constructor <;> grind

theorem extend_single {R : Type u} [CommRing R] (u v f p q w a b : R)
    (hup : u*p=f) (hvq : v*q=f) (huvf : u*v*f=0) (hw : w*w=0) :
    (u+a*w)*(v+b*w)*(f-w*(a*p+b*q))=0 := by grind

theorem append_pair {R : Type u} [CommRing R] (u v f r s a b : R)
    (h : u*v*f=0) (hr : r*r=0) (hs : s*s=0) :
    (u+a*(r+s))*(v+b*(r+s))*(f*(r-s))=0 := by grind

theorem all_restriction_identity {R : Type u} [CommRing R]
    (x y z t w b r s c d e h : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0)
    (hw : w*w=0) (hr : r*r=0) (hs : s*s=0) (hd : d*d=0) (he : e*e=0) :
    (U x y z+w+(r+s)+(d+e))*(V x y z t+b*w+c*(r+s)+h*(d+e))*
      ((F x y z t-w*(P x y z t+b*Q x y z t))*(r-s)*(d-e))=0 := by
  obtain ⟨hp,hq,hf⟩ := core_identities x y z t hx hy hz ht
  have h0 := extend_single (U x y z) (V x y z t) (F x y z t)
    (P x y z t) (Q x y z t) w 1 b hp hq hf hw
  have h0' : (U x y z+w)*(V x y z t+b*w)*(F x y z t-w*(P x y z t+b*Q x y z t))=0 := by
    simpa [Semiring.one_mul] using h0
  have h1 := append_pair (U x y z+w) (V x y z t+b*w)
    (F x y z t-w*(P x y z t+b*Q x y z t)) r s 1 c h0' hr hs
  have h1' : (U x y z+w+(r+s))*(V x y z t+b*w+c*(r+s))*
    ((F x y z t-w*(P x y z t+b*Q x y z t))*(r-s))=0 := by
    simpa [Semiring.one_mul] using h1
  have h2 := append_pair (U x y z+w+(r+s)) (V x y z t+b*w+c*(r+s))
    ((F x y z t-w*(P x y z t+b*Q x y z t))*(r-s)) d e 1 h h1' hd he
  simpa [Semiring.one_mul] using h2

#print axioms core_identities
#print axioms extend_single
#print axioms append_pair
#print axioms all_restriction_identity
def det4 {R : Type u} [CommRing R] (a b c d : R) : R :=
  let x := c+d
  let y := b+d
  let z := b+c
  let w := a+d
  let v := a+c
  let u := a+b
  x*x*u*u + y*y*v*v + z*z*w*w - 2*(x*y*v*u+x*z*w*u+y*z*w*v)

theorem det4_formula {R : Type u} [CommRing R] (a b c d : R) :
    det4 a b c d = 4*(4*a*b*c*d - (a+b+c+d)*(a*b*c+a*b*d+a*c*d+b*c*d)) := by
  unfold det4
  grind

#print axioms det4_formula

end S5ReviewCore
