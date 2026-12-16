import Std
open Lean.Grind Std
namespace CyclicDispersal10
set_option linter.unusedSectionVars false
set_option maxHeartbeats 200000

section Algebra
variable {R : Type} [CommRing R]

-- Row-major matrices; exact chronological multiplication for source (41).
structure M3 (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  f : R
  g : R
  h : R
  i : R
  deriving DecidableEq

def mul (M N : M3 R) : M3 R :=
  ⟨M.a*N.a+M.b*N.d+M.c*N.g, M.a*N.b+M.b*N.e+M.c*N.h, M.a*N.c+M.b*N.f+M.c*N.i,
    M.d*N.a+M.e*N.d+M.f*N.g, M.d*N.b+M.e*N.e+M.f*N.h, M.d*N.c+M.e*N.f+M.f*N.i,
    M.g*N.a+M.h*N.d+M.i*N.g, M.g*N.b+M.h*N.e+M.i*N.h, M.g*N.c+M.h*N.f+M.i*N.i⟩

def E1 (u v : R) : M3 R := ⟨u,0,0,v,1,0,0,0,1⟩
def E2 (u v : R) : M3 R := ⟨1,0,v,0,1,0,0,0,u⟩
def E3 (u v : R) : M3 R := ⟨1,0,0,0,u,0,0,v,1⟩
def K (u v : R) : M3 R := ⟨v,1,0,0,0,1,u,0,0⟩

theorem source41_cube (u v : R) : mul (mul (E2 u v) (E3 u v)) (E1 u v) =
    mul (mul (K u v) (K u v)) (K u v) := by
  simp only [mul, E1, E2, E3, K, M3.mk.injEq]
  constructor <;> grind

def det (M : M3 R) : R := M.a*(M.e*M.i-M.f*M.h)-M.b*(M.d*M.i-M.f*M.g)+M.c*(M.d*M.h-M.e*M.g)

theorem normalized_char (r u v : R) : det ⟨r-v,-1,0,0,r,-1,-u,0,r⟩ = r^3-v*r^2-u := by
  unfold det; grind

-- Algebra for the hyperbolic derivative comparison, with analytic
-- identities f=1+p*phi, p*phi'=h/p and L'=-h/p proved in the manuscript.
-- Here D=phi(p)-phi(q), p*D'=h/p, equivalently p^2*D'=h.
theorem hyperbolic_derivative (p D Dp h : R) (hD : p^2*Dp=h) :
    p*(D+p*Dp)-h*(1+p*D) = p*D*(1-h) := by grind

-- Exact second-order critical factor. No transcendental assumptions enter:
-- r=exp(u), (c+1)*r*u=(r-1)*(r+c), (A+1)*r*(c+1)=(r+c)^2.
-- K2r is 2*r times the coefficient K in the manuscript.
def K2r (c r u A : R) : R :=
    c^2*u^2+r*u^2-2*r*u+2*r-2-2*A*(r*u-r+1)

theorem critical_factor (c r u A : R)
    (hu : (c+1)*r*u=(r-1)*(r+c))
    (ha : (A+1)*r*(c+1)=(r+c)^2) :
    r^2*(c+1)^2*K2r c r u A=(r+c)^2*(c^2-r)*(r-1)^2 := by
  unfold K2r
  grind

theorem critical_gap_identities (c r A : R)
    (ha : (A+1)*r*(c+1)=(r+c)^2) :
    (A-1)*r*(c+1)=(r-1)^2+c^2-1 ∧
    (c-A)*r*(c+1)=(r-1)*(c^2-r) := by grind

-- Tangency equations, X=e^(-gx), Y=e^(-x), W=e^(-cx).
theorem small_g_tangent (g c X Y W I C : R)
    (hI : (1-g)*I=X-Y) (hF : X*W+C*I=1)
    (hT : X*C=1+(g+c-1)*X*W) :
    g*X=Y-c*X^2*W+(g+c-1)*X*Y*W := by grind

end Algebra

section Order
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Exact positive-root bounds at the source's normalized cubic, used for
-- both limits. Analytic existence is PF; no axiom added for it.
theorem normalized_cubic_bounds (r u v : R) (hr : 0 < r) (hu : 0 < u)
    (hv : 0 ≤ v) (hs : 1 ≤ u+v) (he : r^3=v*r^2+u) :
    1 ≤ r ∧ v < r ∧ r ≤ v+u := by
  have hr2 : 0 < r*r := OrderedRing.mul_pos hr hr
  have hdiv : (r-v)*(r*r)=u := by grind
  have hrv : v < r := by
    by_cases h : v < r
    · exact h
    · have hh : r-v ≤ 0 := by grind
      have hp := OrderedRing.mul_le_mul_of_nonneg_right hh (show 0 ≤ r*r from by grind)
      grind
  have hr1 : 1 ≤ r := by
    by_cases h : 1 ≤ r
    · exact h
    · have hlt : r < 1 := by grind
      have hlt2 := OrderedRing.mul_lt_mul_of_pos_right hlt hr
      have hlt3 : r*r < 1 := by grind
      have hpos : 0 < r-v := by grind
      have hlt4 := OrderedRing.mul_lt_mul_of_pos_left hlt3 hpos
      grind
  have hr2one : 1 ≤ r*r := by
    have hp := OrderedRing.mul_le_mul_of_nonneg_right hr1 (show 0 ≤ r from by grind)
    grind
  have hp := OrderedRing.mul_le_mul_of_nonneg_left hr2one (show 0 ≤ r-v from by grind)
  exact ⟨hr1,hrv,by grind⟩

-- The strict sign comparison at the normalized root against an arbitrary
-- positive threshold (e.g. r0=e^(-bt)) uses the same factorization.
theorem cubic_sign_compare (r s u v : R) (hr : 0 < r) (hs : 0 < s)
    (hu : 0 < u) (hv : 0 ≤ v) (he : r^3=v*r^2+u) :
    (s < r ↔ s^3 < v*s^2+u) := by
  have hr2 : 0 < r*r := OrderedRing.mul_pos hr hr
  have hdiv : (r-v)*(r*r)=u := by grind
  have hrv : 0 < r-v := by
    by_cases h : 0 < r-v
    · exact h
    · have hh : r-v ≤ 0 := by grind
      have hp := OrderedRing.mul_le_mul_of_nonneg_right hh (show 0 ≤ r*r from by grind)
      grind
  have hfac : r^3-v*r^2-(s^3-v*s^2) = (r-s)*((r-v)*(r+s)+s^2) := by grind
  have hpos : 0 < (r-v)*(r+s)+s^2 := by
    have hp := OrderedRing.mul_pos hrv (show 0 < r+s from by grind)
    have hp2 := OrderedRing.mul_pos hs hs
    grind
  constructor
  · intro h
    have hp := OrderedRing.mul_pos (show 0 < r-s from by grind) hpos
    grind
  · intro h
    by_cases hh : s < r
    · exact hh
    · have hp := OrderedRing.mul_le_mul_of_nonneg_right (show r-s ≤ 0 from by grind)
        (show 0 ≤ (r-v)*(r+s)+s^2 from by grind)
      grind

-- Positivity of the numerator that controls the derivative comparison.
theorem hyperbolic_derivative_positive (p D Dp h : R)
    (hp : 0 < p) (hpos : 0 < D) (hh : h < 1) (hD : p^2*Dp=h) :
    0 < p*(D+p*Dp)-h*(1+p*D) := by
  rw [hyperbolic_derivative p D Dp h hD]
  exact OrderedRing.mul_pos (OrderedRing.mul_pos hp hpos) (by grind)

-- The factored K coefficient is strictly positive in the critical range
-- c<r<c^2 (with c>1). This theorem checks the polynomial factor's sign.
theorem critical_factor_positive (c r : R) (hc : 1 < c) (hr : c < r) (hr2 : r < c^2) :
    0 < (r+c)^2*(c^2-r)*(r-1)^2 := by
  have hp : 0 < r+c := by grind
  have hq : 0 < r-1 := by grind
  have h1 := OrderedRing.mul_pos hp hp
  have h2 := OrderedRing.mul_pos hq hq
  have hh : 0 < c^2-r := by grind
  have h := OrderedRing.mul_pos (OrderedRing.mul_pos h1 hh) h2
  grind
end Order

#print axioms source41_cube
#print axioms normalized_char
#print axioms normalized_cubic_bounds
#print axioms cubic_sign_compare
#print axioms hyperbolic_derivative
#print axioms hyperbolic_derivative_positive
#print axioms critical_factor
#print axioms critical_factor_positive
#print axioms critical_gap_identities
#print axioms small_g_tangent
end CyclicDispersal10
