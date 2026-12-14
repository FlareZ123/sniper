import Std

namespace HopfFiber5

open Lean.Grind

/- Exact polynomial identities used after the real/complex matrix expansion.
   This is a finite algebra companion, not a formalization of the C2 geometry. -/

theorem schurDet {R : Type u} [CommRing R] (ell sr si : R) :
    (2 * ell + 2 * sr) * (2 * ell - 2 * sr) - (-2 * si) * (-2 * si)
      = 4 * (ell * ell - (sr * sr + si * si)) := by
  grind

theorem zeroGap {R : Type u} [CommRing R] (u w : R) :
    2 * u * w - u * u - w * w = -(u - w) * (u - w) := by
  grind

theorem jacobianGap {R : Type u} [CommRing R] (u w : R) :
    w * w - u * w = w * (w - u) := by
  grind

/- Cofactor contraction in the Schur frame diag(M,1), with C33=0. -/
def q {R : Type u} [CommRing R]
    (ell sr si h11 h12 h13 h22 h23 : R) : R :=
    h11*h22-h12*h12-(2*ell+2*sr)*h23*h23
    -(2*ell-2*sr)*h13*h13-4*si*h13*h23

def qRe {R : Type u} [CommRing R]
    (ell sr si pr pi ur ui vr _vi wr wi : R) : R :=
    q ell sr si (ur+2*vr+wr) (-ui+wi) (-2*pi) (-ur+2*vr-wr) (2*pr)

def qIm {R : Type u} [CommRing R]
    (ell sr si pr pi ur ui _vr vi wr wi : R) : R :=
    q ell sr si (ui+2*vi+wi) (ur-wr) (2*pr) (-ui+2*vi-wi) (2*pi)

theorem complexCoefficientReal {R : Type u} [CommRing R]
    (ell sr si pr pi ur ui vr vi wr wi : R) :
    qRe ell sr si pr pi ur ui vr vi wr wi
      - qIm ell sr si pr pi ur ui vr vi wr wi =
    4*(vr*vr-vi*vi-ur*wr+ui*wi-4*sr*(pr*pr-pi*pi)+8*si*pr*pi) := by
  unfold qRe qIm q
  grind

theorem complexCoefficientImag {R : Type u} [CommRing R]
    (ell sr si pr pi ur ui vr vi wr wi : R) :
    q ell sr si (ur+ui+2*vr+2*vi+wr+wi) (ur-ui-wr+wi)
      (2*pr-2*pi) (-ur-ui+2*vr+2*vi-wr-wi) (2*pr+2*pi)
      - qRe ell sr si pr pi ur ui vr vi wr wi
      - qIm ell sr si pr pi ur ui vr vi wr wi =
    4*(2*vr*vi-ur*wi-ui*wr-8*sr*pr*pi-4*si*(pr*pr-pi*pi)) := by
  unfold qRe qIm q
  grind

theorem mixedCoefficient {R : Type u} [CommRing R]
    (ell sr si pr pi ur ui vr vi wr wi : R) :
    qRe ell sr si pr pi ur ui vr vi wr wi
      + qIm ell sr si pr pi ur ui vr vi wr wi =
    4*(vr*vr+vi*vi)-2*(ur*ur+ui*ui+wr*wr+wi*wi)
      -16*ell*(pr*pr+pi*pi) := by
  unfold qRe qIm q
  grind

theorem positiveCount (npos nneg : Nat)
    (h : (npos : Int) - (nneg : Int) = 3) : npos = nneg + 3 := by
  omega

theorem transverseCount (npos nneg : Nat)
    (h : (npos : Int) - (nneg : Int) = 3) :
    npos + nneg = 2 * nneg + 3 := by
  omega

theorem atLeastThree (npos nneg : Nat)
    (h : (npos : Int) - (nneg : Int) = 3) : 3 ≤ npos + nneg := by
  omega

end HopfFiber5

#print axioms HopfFiber5.schurDet
#print axioms HopfFiber5.zeroGap
#print axioms HopfFiber5.jacobianGap
#print axioms HopfFiber5.complexCoefficientReal
#print axioms HopfFiber5.complexCoefficientImag
#print axioms HopfFiber5.mixedCoefficient
#print axioms HopfFiber5.positiveCount
#print axioms HopfFiber5.transverseCount
#print axioms HopfFiber5.atLeastThree
