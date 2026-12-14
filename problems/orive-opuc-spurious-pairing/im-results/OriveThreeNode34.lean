import Std

/-! Independent algebra for the three-simple-node OPUC collision theorem.
These are exact scalar identities, not an end-to-end formalization of OPUC,
trigonometry, Baire category, measure theory, or Rouche's theorem. -/
namespace OriveThreeNode34

open Lean.Grind

-- The real conjugate-paired low polynomial for nodes 1,a,conj a.
theorem lowPolynomial {K : Type} [CommRing K] (z c u v : K) :
    z*z - 2*c*z + 1 + 2*(z-1)*(u*z-v) =
      (1+2*u)*z*z - 2*(c+u+v)*z + (1+2*v) := by grind

-- At theta = 2*pi/3, u^2+uv+v^2=3/4, s=u+v.
-- The reduced discriminant is -3(s-1/2)(s+3/2).
theorem baseDiscriminant {K : Type} [CommRing K] (u v : K)
    (h : 4*(u*u+u*v+v*v) = 3) :
    (2*(u+v)-1)^2 - 4*(1+2*u)*(1+2*v) =
      -3*(2*(u+v)-1)*(2*(u+v)+3) := by
  have h' : (2*(u+v)-1)^2 - 4*(1+2*u)*(1+2*v) +
      3*(2*(u+v)-1)*(2*(u+v)+3) = 4*(4*(u*u+u*v+v*v)-3) := by grind
  grind

-- A direct polynomial certificate valid for real or complex scalars as well.
theorem discriminantInvariant {K : Type} [CommRing K] (a b c z : K) :
    (2*a*z+b)^2 - 4*a*(a*z*z+b*z+c) = b*b-4*a*c := by grind

-- Centering a quadratic at a critical point.
theorem centeredQuadratic {K : Type} [CommRing K] (a b c r x : K) (h : 2*a*r+b=0) :
    a*(r+x)^2+b*(r+x)+c = a*x*x+(a*r*r+b*r+c) := by
  have h' : a*(r+x)^2+b*(r+x)+c - (a*x*x+(a*r*r+b*r+c)) = (2*a*r+b)*x := by grind
  grind

-- Derivative at any root has square equal to four times the discriminant.
theorem rootDerivative {K : Type} [CommRing K] (a b c z : K) (h : a*z*z+b*z+c=0) :
    (2*a*z+b)^2 = b*b-4*a*c := by
  have := discriminantInvariant a b c z
  grind

-- For any quadratic cluster p(t)=t^2+b*t+c, its ghost q=p-r*p'
-- misses the shifted point of EVERY root, not merely one root.
theorem ghostShiftIdentity {K : Type} [CommRing K] (u r b c : K) :
    (u+r)^2+b*(u+r)+c-r*(2*(u+r)+b) = u*u+b*u+c-r*r := by grind

theorem noQuadraticPair {K : Type} [Field K] (u r b c : K) (hr : r ≠ 0) (hu : u*u+b*u+c=0) :
    (u+r)^2+b*(u+r)+c-r*(2*(u+r)+b) ≠ 0 := by
  rw [ghostShiftIdentity, hu]
  grind

-- Center derivative along the base double-root branch: at the base
-- u'=0, v'=0 and A=3, so 3*r'=c'=-sin(theta).
theorem baseCenterDerivative (r' s : Rat) (h : 3*r' = -s) (hs : s ≠ 0) : r' ≠ 0 := by grind

-- One-node test for generic simplicity of the cubic weight, exponent 3.
theorem originCoefficient (n k : Int) (hk : 1 ≤ k) (hkn : k ≤ n) :
    -(k*(k-1))+(n+2)*k > 0 := by
  have h : -(k*(k-1))+(n+2)*k = k*(n+3-k) := by grind
  rw [h]
  exact Int.mul_pos (by omega) (by omega)

theorem oneCoefficient (k : Int) (hk : 1 ≤ k) :
    k*(k-1)+7*k > 0 := by
  have h : k*(k-1)+7*k = k*(k+6) := by grind
  rw [h]
  exact Int.mul_pos (by omega) (by omega)

#print axioms lowPolynomial
#print axioms baseDiscriminant
#print axioms discriminantInvariant
#print axioms centeredQuadratic
#print axioms rootDerivative
#print axioms ghostShiftIdentity
#print axioms noQuadraticPair
#print axioms baseCenterDerivative
#print axioms originCoefficient
#print axioms oneCoefficient
end OriveThreeNode34
