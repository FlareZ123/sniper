import Lean

/-! Spatial extension of the valued quadric coloring. These are the new
coordinate and value-group (integer instance) calculations; the valuation
existence and general ordered-group reasoning are in the manuscript. -/
namespace DomeSpatial25
open Lean.Grind
variable {K : Type} [CommRing K]

-- If B = a*u + b*v + c*w, u,v unit and 2<u,v>=2-x,
-- the two unit-edge equations give the displayed pair of identities.
theorem equal_coordinate_product (a b x y : K)
    (hu : 2*a+(2-x)*b=y) (hv : (2-x)*a+2*b=y) :
    x*(a-b)=0 := by grind

theorem midpoint_identity (k x y : K)
    (hu : 2*k+(2-x)*k=y) : (4-x)*k=y := by grind

theorem normal_square (k c x y : K)
    (hk : (4-x)*k=y) (hn : (4-x)*k*k+c*c=y) :
    (4-x)*(c*c)=y*(4-x-y) := by grind

-- The valuation of the off-diagonal entry is controlled by this identity,
-- without taking a square root of the value-group element.
theorem offdiag_square (k c x y t j : K)
    (hk : (4-x)*k=y) (hn : (4-x)*k*k+c*c=y)
    (hj : -(j*j)=t) :
    (4-x)*((j*c)*(j*c))= -t*y*(4-x-y) := by grind

theorem determinant_B (k c x y t r s j : K)
    (ht : t*x=1) (hr : r*s=t) (he : t*r+s=2*t-1)
    (hj : -(j*j)=t) (hn : (4-x)*k*k+c*c=y) :
    (k*(1+r))*(k*(t+s))-(j*c)*(j*c)=t*y := by grind

-- Heights X,Y>0 with X<=Y, valuation of 4-x-y is >= -Y.
-- The inequality is also immediate in any ordered abelian group.
theorem offdiag_value_bound (X Y V W : Int)
    (hX : 0<X) (hXY : X<=Y) (hV : -Y<=V)
    (hW : 2*W=X-Y+V+X) : X-Y<=W := by omega

theorem determinant_minimum (X Y W : Int)
    (hXY : X<=Y) (hW : X-Y<=W) :
    X-Y<=0 ∧ X-Y<=X-Y ∧ X-Y<=W := by omega

#print axioms equal_coordinate_product
#print axioms midpoint_identity
#print axioms normal_square
#print axioms offdiag_square
#print axioms determinant_B
#print axioms offdiag_value_bound
#print axioms determinant_minimum
end DomeSpatial25
