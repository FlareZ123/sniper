import Std

/- Scalar support for the arbitrary-node crossing theorem.
   These are rational identities; no analytic/spectral theorem is claimed. -/
namespace NodePencil106

def phi (u : Rat) : Rat := u*(1-u)
def f (x u : Rat) : Rat := x^2-2*u*x-phi u

theorem param (t u : Rat) :
    (t^2-u)*((1-t)^2-u) = f (t*(t-1)) u := by
  unfold f phi
  grind

theorem edgeNeg (u : Rat) : f (-1/4) u = (u-1/4)^2 := by
  unfold f phi
  grind

theorem edgePos (u : Rat) : f 2 u = (1-u)*(4-u) := by
  unfold f phi
  grind

theorem atZero (u : Rat) : f 0 u = -phi u := by
  unfold f
  grind

theorem clearMonotonicity (x y u : Rat) :
    f y u * x - f x u * y = (y-x)*(x*y+phi u) := by
  unfold f phi
  grind

theorem twoRootSum (x u v : Rat) (hu : f x u = 0)
    (hv : f x v = 0) (hn : u ≠ v) : u+v=2*x+1 := by
  have h : (u-v)*(u+v-2*x-1)=f x u-f x v := by unfold f phi; grind
  grind

theorem atMostTwo (x u v w : Rat) (hu : f x u = 0)
    (hv : f x v = 0) (hw : f x w = 0) (hn : u ≠ v) : w=u ∨ w=v := by
  by_cases h : w=u
  · exact Or.inl h
  · have h1 := twoRootSum x u v hu hv hn
    have h2 := twoRootSum x w u hw hu h
    grind

theorem threshold_constant (m g : Rat) :
    g*(m+1)-(m+1)*m=(m+1)*(g-m) := by grind

theorem threshold_derivative (m s : Rat) :
    m*m*s-m*(m-1)*s=m*s := by grind

theorem atThresholdPositive (m s : Rat) (hm : 0 < m) (hs : 0 < s) :
    0 < m*m*s-m*(m-1)*s := by
  rw [threshold_derivative]
  exact Rat.mul_pos hm hs

#print axioms param
#print axioms edgeNeg
#print axioms edgePos
#print axioms atZero
#print axioms clearMonotonicity
#print axioms twoRootSum
#print axioms atMostTwo
#print axioms threshold_constant
#print axioms threshold_derivative
#print axioms atThresholdPositive
end NodePencil106
