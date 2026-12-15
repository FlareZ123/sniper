import Std

namespace HopfJointSymbol5
open Lean.Grind

/- All polynomial identities are valid over any commutative ring.
   No analytic regularity claim is formalized by these scalar checks. -/

def norm2 {R : Type u} [CommRing R] (x y : R) : R := x*x+y*y

def reMulConj {R : Type u} [CommRing R] (x y a b : R) : R := x*a+y*b

def imMulConj {R : Type u} [CommRing R] (x y a b : R) : R := y*a-x*b

theorem normMulConj {R : Type u} [CommRing R] (x y a b : R) :
    norm2 (reMulConj x y a b) (imMulConj x y a b) = norm2 x y * norm2 a b := by
  unfold norm2 reMulConj imMulConj
  grind

-- The real 3x3 principal determinant, with row 3 multiplied by two.
theorem symbolDetTwice {R : Type u} [CommRing R] (l r p q d A : R) :
    l * (l*(4*norm2 p q-4*d*A)-8*p*q*r)
      + r * (r*(4*norm2 p q-4*d*A)-8*p*q*l)
      + 4*(p*p-q*q)*(r*r-l*l)
    = 8*(imMulConj p q l r)^2-4*d*A*norm2 l r := by
  unfold norm2 imMulConj
  grind

-- Exact residual identity before using the complex null equation.
theorem nullResidual {R : Type u} [CommRing R]
    (l r x y m n p q a b : R) :
    norm2 l r * (norm2 m n + reMulConj l r x y)
      - 2*(reMulConj m n l r)^2
      + 16*(a*((reMulConj p q l r)^2-(imMulConj p q l r)^2)
                 -2*b*reMulConj p q l r*imMulConj p q l r)
    = (l*l-r*r)*(l*x-r*y-(m*m-n*n)+16*(a*(p*p-q*q)-2*b*p*q))
      + 2*l*r*(l*y+r*x-2*m*n+16*(b*(p*p-q*q)+2*a*p*q)) := by
  unfold norm2 reMulConj imMulConj
  grind

-- The final denominator-free square identity, with N=|L|^2,
-- Q=Re((U-W)conj L), X+iY=P conj L, A=ell-a.
theorem squareResidual {R : Type u} [CommRing R]
    (ell a b d N Q X Y : R) :
    -2*(ell*ell-a*a-b*b)*(4*Y*Y-2*d*(ell-a)*N)
       -(ell-a)*Q*Q-8*((ell-a)*X+b*Y)^2
    = (ell-a)*(4*d*(ell*ell-a*a-b*b)*N-Q*Q
                     +8*a*(X*X-Y*Y)-16*b*X*Y-8*ell*(X*X+Y*Y)) := by
  grind

-- The complementary null polynomial and its density identity.
theorem complementReal {R : Type u} [CommRing R]
    (ur ui wr wi vr vi p q a b : R) :
    (ur+wr-2*vr)*(ur+wr+2*vr)-(ui+wi-2*vi)*(ui+wi+2*vi)
      -(ur-wr)^2+(ui-wi)^2+16*(a*(p*p-q*q)-2*b*p*q)
    = 4*(ur*wr-ui*wi-vr*vr+vi*vi+4*(a*(p*p-q*q)-2*b*p*q)) := by
  grind

theorem complementImag {R : Type u} [CommRing R]
    (ur ui wr wi vr vi p q a b : R) :
    (ur+wr-2*vr)*(ui+wi+2*vi)+(ui+wi-2*vi)*(ur+wr+2*vr)
      -2*(ur-wr)*(ui-wi)+16*(b*(p*p-q*q)+2*a*p*q)
    = 4*(ur*wi+ui*wr-2*vr*vi+4*(b*(p*p-q*q)+2*a*p*q)) := by
  grind

theorem densityComplement {R : Type u} [CommRing R]
    (ur ui wr wi vr vi : R) :
    norm2 (ur-wr) (ui-wi) + reMulConj (ur+wr-2*vr) (ui+wi-2*vi)
      (ur+wr+2*vr) (ui+wi+2*vi)
    = 2*(norm2 ur ui+norm2 wr wi-2*norm2 vr vi) := by
  unfold norm2 reMulConj
  grind

end HopfJointSymbol5
#print axioms HopfJointSymbol5.normMulConj
#print axioms HopfJointSymbol5.symbolDetTwice
#print axioms HopfJointSymbol5.nullResidual
#print axioms HopfJointSymbol5.squareResidual
#print axioms HopfJointSymbol5.complementReal
#print axioms HopfJointSymbol5.complementImag
#print axioms HopfJointSymbol5.densityComplement
