import Std

namespace Agent4SplitRolle
open Lean.Grind

/-- The characteristic-two sextic identity, after the substitution u=X^2+X.
The three terms are precisely the product-rule terms because u'=1. -/
theorem sextic_derivative {R : Type} [CommRing R] [IsCharP R 2]
    (x a b : R) :
    let u := x*x+x
    let s := a*a+a
    let t := b*b+b
    (u+s)*(u+t)+u*(u+t)+u*(u+s) = x^4+x^2+s*t := by
  dsimp
  grind

/-- When the two Artin-Schreier values multiply to 1, the derivative is
 the square of the nonsplit residue polynomial X^2+X+1. -/
theorem obstruction_square {R : Type} [CommRing R] [IsCharP R 2]
    (x a b : R) (h : (a*a+a)*(b*b+b)=1) :
    ((x*x+x)+(a*a+a))*((x*x+x)+(b*b+b)) +
    (x*x+x)*((x*x+x)+(b*b+b)) +
    (x*x+x)*((x*x+x)+(a*a+a)) = (x*x+x+1)^2 := by
  rw [sextic_derivative, h]
  grind

/-- For a perfect characteristic-two field with multiplicatively closed
 Artin-Schreier range, this identity makes the range all of the field as
 soon as s is an AS value outside {0,1} and c^2=s. -/
theorem AS_linear_extraction {R : Type} [CommRing R] [IsCharP R 2]
    (s c x : R) (h : c*c=s) :
    s*(x*x+x)+((c*x)*(c*x)+c*x)=(s+c)*x := by
  grind

/-- Artin-Schreier values are additive. -/
theorem AS_add {R : Type} [CommRing R] [IsCharP R 2] (x y : R) :
    (x+y)*(x+y)+(x+y) = (x*x+x)+(y*y+y) := by grind

#print axioms sextic_derivative
#print axioms obstruction_square
#print axioms AS_linear_extraction
#print axioms AS_add
end Agent4SplitRolle
