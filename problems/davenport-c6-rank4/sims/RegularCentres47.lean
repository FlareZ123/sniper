import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace RegularCentres47
variable {K : Type} [Field K]

theorem uDirection (x y z f g a b c : K)
 (h2 : (2:K) ≠ 0)
 (hf : f*(1+x+z)=1) (hg : g*(1+x+y)=1)
 (h0 : (2-x*(f+g))*a-y*g*b-z*f*c=0)
 (h1 : x*(f-g)*a-y*g*b+z*f*c=0) :
 y*b=(1+y)*a ∧ z*c=(1+z)*a := by
 have h3 : (2:K)*(y*g*b-(1-x*g)*a)=0 := by grind
 have h4 : (2:K)*(z*f*c-(1-x*f)*a)=0 := by grind
 have h5 : y*g*b=(1-x*g)*a := by grind
 have h6 : z*f*c=(1-x*f)*a := by grind
 grind

theorem vDirection (y z f a b c : K) (h2 : (2:K) ≠ 0)
 (hf : f ≠ 0)
 (h0 : f*(y*b+z*c)=0)
 (h1 : 2*a-f*(y*b+z*c)=0) :
 a=0 ∧ y*b+z*c=0 := by grind

theorem uScale (y z f a b c : K)
 (hf : f*(1+y+z)=1)
 (h0 : (1-y*f)*b+(1-z*f)*c=2)
 (h1 : y*b=(1+y)*a) (h3 : z*c=(1+z)*a) :
 a*(1+y)*(1+z)*(y+z)=2*(1+y+z)*y*z := by
 have hb : (1+y+z)*(1-y*f)=1+z := by grind
 have hc : (1+y+z)*(1-z*f)=1+y := by grind
 have hh : (1+z)*b+(1+y)*c=2*(1+y+z) := by grind
 grind

theorem vScale (x y z f g a b c v : K)
 (hf : f*(1+x+z)=1) (hg : g*(1+x+y)=1)
 (h0 : (1-y*g)*b+(1-z*f)*c=2)
 (h1 : y*b=v) (h3 : z*c= -v) :
 v*(z-y)*(1+x)*(1+x+y+z)=2*y*z*(1+x+z)*(1+x+y) := by
 have hh : y*z*((1-y*g)*b+(1-z*f)*c)=v*(z-y+y*z*(f-g)) := by grind
 have hfgh : (1+x+z)*(1+x+y)*(f-g)=y-z := by grind
 have h4 : v*(z-y)*((1+x+z)*(1+x+y)-y*z)=2*y*z*(1+x+z)*(1+x+y) := by grind
 grind

theorem oddCenter (x y z a b c : K) :
 let u := (y+z)*(z+x)*(x-y)
 u = (x-y)*x*y+(z+x)*z*x-(y+z)*y*z := by grind

theorem allVCenter (x y z : K) :
 (y-z)*(z-x)*(x-y) = -((y-z)*y*z+(z-x)*z*x+(x-y)*x*y) := by grind

#print axioms uDirection
#print axioms vDirection
#print axioms uScale
#print axioms vScale
#print axioms oddCenter
#print axioms allVCenter
end RegularCentres47
