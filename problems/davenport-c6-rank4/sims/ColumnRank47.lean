import Lean
open Lean.Grind
set_option maxHeartbeats 0
namespace ColumnRank47
variable {K : Type} [Field K]

def H (x y z : K) := 1+x+y+z
def C (x y z : K) := (1+x)*(1+y+z)
def D (x y z : K) := 2*H x y z+(x+y)*(x+z)
def A (x y z : K) := 2*H x y z*C x y z+y*(y+z)*D x y z

theorem cProduct (x y z : K) :
 C y z x*C z x y = H x y z*C x y z+y*z*D x y z := by
 unfold C D H
 grind

theorem numerator (x y z : K) : A x y z = A z y x := by
 unfold A C D H
 grind

theorem plusNumerator (x y z : K) :
 (z-y)*H x y z*C x y z+(y+z)*C y z x*C z x y = z*A x y z := by
 unfold A C D H
 grind

theorem minusNumerator (x y z : K) :
 (z-y)*H x y z*C x y z-(y+z)*C y z x*C z x y = -y*A x z y := by
 unfold A C D H
 grind

theorem telescopes (a b c : K) : (b-c)+(c-a)+(a-b)=0 := by grind

theorem rankOneDet (x y z a b c : K) :
 (1+a)*(1+b)*(1+c)+x*a*(1+b)*(1+c)+y*b*(1+a)*(1+c)+z*c*(1+a)*(1+b) =
 1+(1+x)*a+(1+y)*b+(1+z)*c+(1+x+y)*a*b+(1+x+z)*a*c+(1+y+z)*b*c+(1+x+y+z)*a*b*c := by grind

theorem sumDiff (x y z a b c : K) :
 let f := fun (r s t : K) => 1+(1+x)*r+(1+y)*s+(1+z)*t+(1+x+y)*r*s+(1+x+z)*r*t+(1+y+z)*s*t+(1+x+y+z)*r*s*t
 f a b c + f (-a) (-b) (-c) = 2*(1+(1+x+y)*a*b+(1+x+z)*a*c+(1+y+z)*b*c) ∧
 f a b c - f (-a) (-b) (-c) = 2*((1+x)*a+(1+y)*b+(1+z)*c+(1+x+y+z)*a*b*c) := by grind

#print axioms cProduct
#print axioms numerator
#print axioms plusNumerator
#print axioms minusNumerator
#print axioms telescopes
#print axioms rankOneDet
#print axioms sumDiff
end ColumnRank47
