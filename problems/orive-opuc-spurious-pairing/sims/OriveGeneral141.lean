import Std
open Lean.Grind

namespace OriveGeneral141

-- Exact inside-Cauchy-transform factorization (P = U*V).
theorem determinantFactor {K : Type} [CommRing K]
    (z F C C1 U U1 V V1 n a g : K) :
    U*V*(z*F*C1 - F*(-(n+a)+2*z*g)*C) - z*F*(U1*V+U*V1)*C =
    F*(V*C*((n+a-2*z*g)*U-z*U1)+z*U*(V*C1-C*V1)) := by
  grind

-- Integration-by-parts cancellation: both divided differences are exact.
theorem integrationNumerator {K : Type} [CommRing K]
    (z t Az At A1 Bt Bz P P1 d k : K)
    (hA : Az-At=(t-z)*d) (hK : A1+d+Bt-Bz=(t-z)*k) :
    (Az-At)*P+(t-z)*(A1*P+At*P1+(Bt-Bz)*P) =
    (t-z)*(At*P1+(t-z)*k*P) := by
  grind

-- Normalization of the determinant, without division or nonzero hypotheses.
theorem normalizedFactor {K : Type} [CommRing K]
    (z F C C1 U U1 V V1 n a g b : K)
    (hb : n*C*V*b = C*V*(n+a-2*z*g)+z*(V*C1-C*V1)) :
    U*V*(z*F*C1-F*(-(n+a)+2*z*g)*C)-z*F*(U1*V+U*V1)*C =
    F*(n*C*V*b*U-z*C*V*U1) := by
  have h := determinantFactor z F C C1 U U1 V V1 n a g
  grind

-- Multiplicativity of the squared norm, using only real-coordinate algebra.
theorem normProduct {K : Type} [CommRing K] (x y u v : K) :
    (x*u-y*v)^2+(x*v+y*u)^2=(x*x+y*y)*(u*u+v*v) := by
  grind

-- Exact two-node radius membership test for the leading rational profile.
theorem densityIdentity {K : Type} [CommRing K]
    (c r x y u v : K) (hxy : x*x+y*y=1) (huv : u*u+v*v=1) :
    (c*(x*u-y*v)+1)^2+(c*(x*v+y*u))^2-r*r*((c*x+1)^2+(c*y)^2) =
    (1-r*r)*(c*c+1)+2*c*((u-r*r)*x-v*y) := by
  have h := normProduct x y u v
  have h' : (x*u-y*v)^2+(x*v+y*u)^2=1 := by rw [h,hxy,huv]; grind
  grind

-- At a double cluster, shifting a root by the center is not a partner root.
theorem doubleClusterNoPair {K : Type} [Field K] (t r d : K)
    (hr : r ≠ 0) (ht : t*t-d=0) : (t+r)^2-2*r*(t+r)-d ≠ 0 := by
  have h : (t+r)^2-2*r*(t+r)-d = t*t-d-r*r := by grind
  rw [h,ht]
  grind

#print axioms determinantFactor
#print axioms integrationNumerator
#print axioms normalizedFactor
#print axioms normProduct
#print axioms densityIdentity
#print axioms doubleClusterNoPair
end OriveGeneral141
