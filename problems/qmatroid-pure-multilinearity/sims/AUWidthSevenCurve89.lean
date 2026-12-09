import Std
open Lean.Grind

namespace AUWidthSevenCurve89

-- Denominator-free polynomial of total degree at most five.
def curve (R : Type) [CommRing R]
    (C E e s B h0 p0 p1 p2 w : R) : R :=
  let l := s+C*C
  let k := E*(e+C)-1
  let v := s-C*e
  E*E*(l*(p2+w*C-p1*E)-k*(p0-p1*C)) +
    E*B*(E*v*v+s*(e+C)) + (E*h0-s)*(E*C*v-s)

-- Clearing the two residual equations; no division is used here.
theorem residual (R : Type) [CommRing R]
    (C E e c B h0 p0 p1 p2 w : R) :
    let A0 := h0-B*e-c
    let a0 := B*c-p1
    let k := E*(e+C)-1
    let l := E*c+C*C
    let r2 := p2-A0*e+w*C+a0*E
    let r0 := p0-A0*c+a0*C
    curve R C E e (E*c) B h0 p0 p1 p2 w = E*E*(l*r2-k*r0) := by
  dsimp [curve]
  grind

-- Leading homogeneous form of the quintic after the coefficient substitutions.
theorem top (R : Type) [CommRing R] (C E u w p1 : R) :
    let v := (1-u)*E-C
    E*E*(C*E*(w*C-p1*E)+E*E*p1*C) +
      E*(C+w*E)*(E*v*v+C*(E-C)*E) +
      (E*u*C-C*(E-C))*(E*C*v) =
      E*(-C*C+C*E+w*E*E)*(v*v+E*C) := by
  dsimp
  grind

-- Exceptional factorization of the last two coefficient columns.
theorem exceptional (R : Type) [CommRing R] (C E u : R) :
    let e := E-C
    let s := (C+1)*e+u-1-u*E
    s+C*C=(E-1)*(C+1-u) ∧ E*(e+C)-1=(E-1)*(E+1) := by
  dsimp
  constructor <;> grind

-- Line C=-t-Et² contains a common root of both denominators
-- whenever t²-t+1-u=0. The polynomial identity is stronger.
theorem commonRoot (R : Type) [CommRing R] (E t u : R) :
    let C := -t-E*t*t
    let e := E-C
    let s := (C+1)*e+u-1-u*E
    s+E*e*t*t+E*t*t*t=(E-1)*(t*t-t+1-u) ∧
      C+1-u+(E+1)*t*t=t*t-t+1-u := by
  dsimp
  constructor <;> grind

-- The degree-seven normalized polynomial determinant, coefficient by coefficient.
theorem detCoeffs (R : Type) [CommRing R]
    (T a b c e A B C E u w : R) :
    let Nx := a+b*T+w*T^2+(c+u)*T^3+T^4
    let Dx := c+e*T^2+T^3
    let Ny := A+B*T+(C+1)*T^3+T^4
    let Dy := C+T+E*T^2
    Ny*Dx-Nx*Dy = T^7+(e+C+1-E)*T^6+
      ((C+1)*e-(c+u)*E-1)*T^5+(B-C-u-w*E)*T^4+
      (c-u*C+B*e+A-w-b*E)*T^3+(A*e-w*C-b-a*E)*T^2+
      (B*c-b*C-a)*T+(A*c-a*C) := by
  dsimp
  grind

-- The collision equation is quadratic in c, with a unit leading
-- coefficient at E=0. This permits lifting rational branches on that boundary.
theorem cQuadratic (R : Type) [CommRing R]
    (C E e c B h p0 p1 p2 w : R) :
    let k := E*(e+C)-1
    let R2 := p2-h*e+w*C-p1*E
    let R0 := p0-p1*C
    (E*c+C*C)*(R2+c*(e+B*E))-k*(R0+(B*C-h)*c+c*c) =
      (E*(e+B*E)-k)*c*c +
        (E*R2+C*C*(e+B*E)-k*(B*C-h))*c + C*C*R2-k*R0 := by
  dsimp
  grind

#print axioms residual
#print axioms top
#print axioms exceptional
#print axioms commonRoot
#print axioms detCoeffs
#print axioms cQuadratic
end AUWidthSevenCurve89
