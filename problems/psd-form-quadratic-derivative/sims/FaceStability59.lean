import Std

namespace FaceStability59

def bound (u c d : Rat) : Rat :=
  1/(c*(1-u*u)*(1-u*u))+u*u/(2*(1-u)*(1-u))+
  u*u/(2*(1+u)*(1+u))+u*u/d

def extra (coeffs : List Rat) (x : Rat) : Rat :=
  x*(coeffs.foldr (fun n p => n+x*p) 0)

def e6 : Rat := extra [15,20,15,6,1] (1/256)
def e14 : Rat := extra [91,364,1001,2002,3003,3432,3003,2002,1001,364,91,14,1] (1/10000)

theorem general7_strict :
  (2*64*(1/256 : Rat) < 1) ∧
  (7+e6+64*6*(1/256 : Rat) < 9) ∧
  (64*e6 < 16-7-e6) ∧
  (9*bound (1/4) 64 16 < 1) := by decide +kernel

theorem general15_strict :
  (2*64*(1/10000 : Rat) < 1) ∧
  (15+e14+64*14*(1/10000 : Rat) < 16) ∧
  (64*e14 < 16-15-e14) ∧
  (16*bound (1/10) 64 64 < 1) := by decide +kernel

def W : Rat := 7+12*(3/10 : Rat)^4+8*(3/10 : Rat)^8

theorem diagonal_strict :
  W < 71/10 ∧ 60*(3/10 : Rat)^4 < 1/2 ∧
  64*(W-7) < 16-W ∧
  (71/10 : Rat)*bound (3/10) 60 64 < 1 := by decide +kernel

theorem diluted_triangle_reserve :
  16*(1+(9/10 : Rat))/27-(1+(9/10 : Rat)/27)=5/54 := by decide +kernel

-- Each block's labels: 1,a,a²,...,a⁶,b,b²,b³, with deg(a)=1,deg(b)=2.
def degs : List Nat := [0,1,2,3,4,5,6,2,4,6]
def labels : List Nat := List.range 10
def invariantCount : Nat :=
  ((labels.flatMap fun i => labels.flatMap fun j => labels.map fun k => (i,j,k)).filter
    fun (i,j,k) => i <= j && j <= k && degs[i]! + degs[j]! + degs[k]! <= 6).length

theorem invariant_bound : invariantCount=42 := by decide +kernel

theorem triple_shift (x y z a b c t : Rat) :
  (x+t*a)*(y+t*b)*(z+t*c) = x*y*z + t*(a*y*z+b*x*z+c*x*y)+
    t*t*(a*b*z+a*c*y+b*c*x)+t*t*t*a*b*c := by grind

theorem generic_gradient_path (r t : Rat) :
  (t*r)*(1/2 : Rat)*(1-t*r-1/2)=t*r/4-t*t*r*r/2 := by grind

theorem center_equations (s x y : Rat) (h1 : s-2*x-y=0) (h2 : s-x-2*y=0) :
  x=y ∧ s=3*x := by grind

#print axioms general7_strict
#print axioms general15_strict
#print axioms diagonal_strict
#print axioms diluted_triangle_reserve
#print axioms invariant_bound
#print axioms triple_shift
#print axioms generic_gradient_path
#print axioms center_equations
end FaceStability59
