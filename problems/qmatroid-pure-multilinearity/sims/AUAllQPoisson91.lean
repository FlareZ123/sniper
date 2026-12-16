import Std
open Lean.Grind
namespace AU91

theorem determinant_change {F : Type} [CommRing F]
    (a b c d x y X Y : F) :
    (a*x+b*y)*(c*X+d*Y)-(c*x+d*y)*(a*X+b*Y) =
      (a*d-b*c)*(x*Y-y*X) := by grind

theorem rectangle {F : Type} [CommRing F] (r r' s s' c : F) :
    (r+s+c)*(r'+s'+c)-(r+s'+c)*(r'+s+c) = (r-r')*(s'-s) := by grind

theorem rectangle_nonzero {F : Type} [Field F] (r r' s s' c : F)
    (hr : r ≠ r') (hs : s ≠ s') :
    (r+s+c)*(r'+s'+c) ≠ (r+s'+c)*(r'+s+c) := by
  intro h
  have hz : (r-r')*(s'-s)=0 := by
    have hh := rectangle r r' s s' c
    grind
  grind

theorem exponent_identity (m d s e f g : Int) (h : 2*d=m+s) :
    e*m-(m-d)*(2*e+f)-s*(e+f+g) = -f*d-s*g := by grind

theorem cancellation_unique {F : Type} [Field F] (a b u v : F)
    (ha : a ≠ 0) (hu : b-u*a=0) (hv : b-v*a=0) : u=v := by grind

#print axioms determinant_change
#print axioms rectangle
#print axioms rectangle_nonzero
#print axioms exponent_identity
#print axioms cancellation_unique
end AU91
