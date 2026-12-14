import Std.Tactic

/-! Algebraic checks for the joint smooth area/perimeter prescription.
The convex geometry, compactness, smooth gluing, and analytic approximation
arguments are proved in the accompanying manuscript. -/
namespace JointMultiplicity94
open Lean.Grind
variable {F : Type} [Field F]

theorem areaPerimeterIdentity (r S P A : F) (hp : P=2*r*S) (ha : A=r*r*S) :
    P*P=4*S*A := by grind

-- At a positive-area, positive-perimeter common stationary point,
-- the derivative of the angular shape factor is zero.
theorem commonStationary (A P S dA dP dS : F) (hA : A ≠ 0)
    (h : 2*P*dP=4*dS*A+4*S*dA) (ha : dA=0) (hp : dP=0)
    (h4 : (4:F) ≠ 0) : dS=0 := by
  have hz : (4*A)*dS=0 := by grind
  have hn : 4*A ≠ 0 := by grind
  grind

theorem positiveSquareOrder (a b : Rat) (ha : 0<a) (hab : a<b) : a*a<b*b := by
  have h := Rat.mul_pos (show 0<b-a by grind) (show 0<b+a by grind)
  grind

theorem supportLiftFar (w0 w1 w2 h0 h1 h2 d k lo hi : Rat)
    (hw0 : lo<=w0) (hw1 : w1<=hi) (hw2 : w2<=hi)
    (hp0 : 0<=w0) (hp1 : 0<=w1) (hp2 : 0<=w2)
    (hd : 0<=d) (hk : 0<=k) (hh0 : 1+k<=h0)
    (hh1 : 1-d<=h1) (hh2 : 1-d<=h2)
    (hg : 2*d*hi<k*lo) :
    w0+w1+w2<w0*h0+w1*h1+w2*h2 := by
  have h0a := Rat.mul_nonneg hp0 (show 0<=h0-1-k by grind)
  have h1a := Rat.mul_nonneg hp1 (show 0<=h1-1+d by grind)
  have h2a := Rat.mul_nonneg hp2 (show 0<=h2-1+d by grind)
  have h0b := Rat.mul_nonneg hk (show 0<=w0-lo by grind)
  have h1b := Rat.mul_nonneg hd (show 0<=hi-w1 by grind)
  have h2b := Rat.mul_nonneg hd (show 0<=hi-w2 by grind)
  grind

-- Adding a positive diagonal form to a nonnegative Hessian gives a
-- positive lower bound; the scalar x,y,z square facts are explicit.
theorem diagonalLift (H a b c x y z ell : Rat)
    (hH : 0<=H) (ha : ell<=a) (hb : ell<=b) (hc : ell<=c)
    (hx : 0<=x*x) (hy : 0<=y*y) (hz : 0<=z*z) :
    ell*(x*x+y*y+z*z)<=H+a*x*x+b*y*y+c*z*z := by
  have h1 := Rat.mul_nonneg (show 0<=a-ell by grind) hx
  have h2 := Rat.mul_nonneg (show 0<=b-ell by grind) hy
  have h3 := Rat.mul_nonneg (show 0<=c-ell by grind) hz
  grind

#print axioms areaPerimeterIdentity
#print axioms commonStationary
#print axioms positiveSquareOrder
#print axioms supportLiftFar
#print axioms diagonalLift
end JointMultiplicity94
