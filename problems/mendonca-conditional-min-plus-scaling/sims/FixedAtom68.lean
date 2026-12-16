import Std

/-! Exact algebraic identities for the biased min-plus fixed-atom theorem.
    No probability or asymptotic statements are claimed formalized here.
    The variables can be rational; the identities are polynomial and hence
    transfer verbatim to real numbers. -/
namespace FixedAtom68

theorem normalizeUpdate (alpha b R z K eta : Rat)
    (heta : eta * (1+b*R) = R*alpha) :
    alpha*(1+b*R)*(z-eta*((1+b)*z*z-(1-b)*K)/2) =
      (1+b*R)*(alpha*z)-R*((1+b)*(alpha*z)*(alpha*z)-(1-b)*alpha*alpha*K)/2 := by
  grind

theorem stationaryRay (b c K q eta : Rat)
    (hc : (1+b)*c*c-(1-b)*K = 2*c) :
    c*q-eta*((1+b)*(c*q)*(c*q)-(1-b)*q*q*K)/2 = c*(q-eta*q*q) := by
  grind

theorem triangularDifference (a d eta z w K L : Rat) :
    (z-eta*a*z*z+eta*d*K)-(w-eta*a*w*w+eta*d*L) =
      (1-eta*a*(z+w))*(z-w)+eta*d*(K-L) := by
  grind

theorem scaledDrift (T eta delta z a d K u : Rat)
    (hu : u = T*z) (hdelta : eta = delta*T) :
    (T+eta)*(z-eta*a*z*z+eta*d*K) =
      u+delta*(u-(1+delta)*a*u*u+(1+delta)*d*T*T*K) := by
  subst u
  subst eta
  grind

theorem reciprocalStep (r rp q qp eta : Rat)
    (hr : r*q = 1) (hrp : rp*qp = 1)
    (hstep : qp = q-eta*q*q) :
    (rp-r)*(r-eta) = eta*r := by
  grind

theorem reciprocalResidual (r B eta : Rat) :
    (1+B)-(r-eta) = 1+B-r+eta := by grind

theorem stepSquareBound (eta M : Rat) (h0 : 0 <= eta) (h1 : eta <= M) :
    eta*eta <= M*eta := by
  exact Rat.mul_le_mul_of_nonneg_right h1 h0

theorem secondAtomGtThree (c : Rat) (hc0 : 0 <= c)
    (hc : c*c-2*c-4 = 0) : 3 < c := by
  by_cases h : c <= 3
  · have h1 : 0 <= c*(3-c) := Rat.mul_nonneg hc0 (by grind)
    grind
  · grind

theorem inverseDifference (x y u v : Rat) (hx : x*u=1) (hy : y*v=1) :
    x*y*(u-v)=y-x := by grind

theorem normalizedClock (b eta xi theta z K : Rat)
    (hxi : xi = (1+b)*eta)
    (hth : 2*(1+b)*theta = 1-b) :
    z-eta*((1+b)*z*z-(1-b)*K)/2 = z-xi*z*z/2+xi*theta*K := by
  grind

theorem criticalRayResidual (c K q xi theta : Rat)
    (hc : c*c-K=2*c) :
    c*q-xi*(c*q)*(c*q)/2+xi*theta*q*q*K-c*(q-xi*q*q) =
      xi*(theta-1/2)*q*q*K := by
  grind

theorem clockStationaryRay (c K q xi theta : Rat)
    (hc : c*c-2*theta*K=2*c) :
    c*q-xi*(c*q)*(c*q)/2+xi*theta*q*q*K = c*(q-xi*q*q) := by
  grind

theorem cubicContraction (x : Rat) (hx : 0 <= x) :
    (1-3*x)*(1+x)*(1+x)*(1+x) <= 1 := by
  have hs : 0 <= x*x := Rat.mul_nonneg hx hx
  have hp : 0 <= x*x*(6+8*x+3*x*x) := Rat.mul_nonneg hs (by grind)
  grind

theorem halfStep (R b F : Rat) (hR0 : 0 <= R) (hR1 : R <= 1)
    (hb : -1 <= b) (hF : F <= 1) :
    R*(1+b)*F <= 1+b*R := by
  have h : 0 <= R*(1+b) := Rat.mul_nonneg hR0 (by grind)
  have h2 : 0 <= R*(1+b)*(1-F) := Rat.mul_nonneg h (by grind)
  grind

#print axioms normalizedClock
#print axioms criticalRayResidual
#print axioms clockStationaryRay
#print axioms cubicContraction
#print axioms halfStep
#print axioms normalizeUpdate
#print axioms stationaryRay
#print axioms triangularDifference
#print axioms scaledDrift
#print axioms reciprocalStep
#print axioms reciprocalResidual
#print axioms stepSquareBound
#print axioms secondAtomGtThree
#print axioms inverseDifference
end FixedAtom68
