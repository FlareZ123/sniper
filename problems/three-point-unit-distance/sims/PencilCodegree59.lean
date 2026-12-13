import Std
open Lean.Grind

/- Scalar and exponent kernels for the rank-four one-irrational-form theorem.
   Incidence geometry, linear algebra dimension arguments and polynomial
   partitioning are mathematical prose, not claimed formalized here. -/
namespace PencilCodegree59

theorem midpointOrthogonality [Field R] (y d c : R)
    (h2 : (2:R) ≠ 0)
    (hp : y+d/4+c=1) (hm : y+d/4-c=1) :
    c=0 ∧ y=1-d/4 := by
  have hz : 2*c=0 := by grind
  constructor <;> grind

theorem midpointIrrational [Field R] (y d c : R)
    (h2 : (2:R) ≠ 0)
    (hp : y+d/4+c=0) (hm : y+d/4-c=0) :
    c=0 ∧ y= -d/4 := by
  have hz : 2*c=0 := by grind
  constructor <;> grind

theorem richCircleRoot [Field R] (a b t : R)
    (h4 : (4:R) ≠ 0)
    (h : (1-a/4)+t*(-b/4)=0) : a+t*b=4 := by
  have h' : (4:R)*((1-a/4)+t*(-b/4))=4-a-t*b := by grind
  grind

theorem commonUnitOpposite [Field R] (a b c : R)
    (h2 : (2:R) ≠ 0) (ha : a=1) (hb : b=1)
    (hd : a+b-2*c=4) :
    c= -1 ∧ a+b+2*c=0 ∧ a+c=0 := by
  have hc : 2*(c+1)=0 := by grind
  constructor
  · grind
  constructor <;> grind

theorem fixRadicalCoordinate [Field R] (a b c x y : R)
    (ha : a ≠ 0) (hx : a*x+b=c) (hy : a*y+b=c) : x=y := by
  have h : a*(x-y)=0 := by grind
  grind

theorem scalarPencilDependence [Field R] (h b u v w : R) (hh : h ≠ 0)
    (he : u*h+v*(b*h)+w*(b*b*h)=0) :
    u+v*b+w*b*b=0 := by
  have h' : h*(u+v*b+w*b*b)=0 := by grind
  grind

theorem commonScalarDimension (r x y : Nat)
    (hr : 5 ≤ r) (hx : r ≤ x+3) (hy : r ≤ y+3) :
    4 ≤ x+y := by omega

-- Exponent identities below are denominator-cleared over the integers.
theorem partitionBalance : -(3:Int)*4+3*2+2*3=0 := by decide

theorem partitionBoundaryBalance :
    (2:Int)*5+2*(2*5-3*3)=4*3 := by decide

-- 6/11 - 1 + 2(9/11)/3 = 1/11, and 1+(9/11)/3+1/11=15/11.
theorem circleLayerA : (6:Int)*3-11*3+2*9=3 := by decide

theorem circleLayerTotal : (11:Int)*3+9+3=15*3 := by decide

-- 2/3 - 1 + 2(2/3)/3 = 1/9, and 1+(2/3)/3+1/9=4/3.
theorem twoFreedomLayerA : (2:Int)*3-3*3+2*2=1 := by decide

theorem twoFreedomLayerTotal : (9:Int)+2+1=4*3 := by decide

theorem strictImprovement : (15:Nat)*5 < 7*11 ∧ 7*197 < 295*5 := by decide

#print axioms midpointOrthogonality
#print axioms midpointIrrational
#print axioms richCircleRoot
#print axioms commonUnitOpposite
#print axioms fixRadicalCoordinate
#print axioms scalarPencilDependence
#print axioms commonScalarDimension
#print axioms partitionBalance
#print axioms partitionBoundaryBalance
#print axioms circleLayerA
#print axioms circleLayerTotal
#print axioms twoFreedomLayerA
#print axioms twoFreedomLayerTotal
#print axioms strictImprovement
end PencilCodegree59
