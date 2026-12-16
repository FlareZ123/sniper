import Std
open Lean.Grind
namespace DispersalCore7
set_option linter.unusedSectionVars false
set_option cbv.warning false

-- All symbolic identities below hold over arbitrary commutative rings.
section Algebra
variable {R : Type} [CommRing R]

-- Determinant of a three-by-three matrix, row-major.
def det3 (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

-- Rotating-frame one-season matrices, for the two season orders.
theorem char_reverse (r X Y Z : R) :
    det3 (r-Z) (-Y) 0 0 r (-Y) (-X) 0 r = r^3-Z*r^2-X*Y^2 := by
  unfold det3; grind

theorem char_forward (r X Y Z : R) :
    det3 r 0 (-Y) (-X) r 0 (-Z) (-Y) r = r^3-Y*Z*r-X*Y^2 := by
  unfold det3; grind

-- Characteristic polynomial comparison, written without division.
theorem reverse_compare (r s Z D : R) :
    (r^3-Z*r^2-D)-(s^3-Z*s^2-D) =
      (r-s)*((r-Z)*(r+s)+s^2) := by grind

theorem forward_compare (r s C D : R) :
    (r^3-C*r-D)-(s^3-C*s-D) = (r-s)*(r^2+r*s+s^2-C) := by grind

theorem normalized_bound (c d : R) :
    c^3-c*(1-d)*c^2-d = d*(c^3-1) := by grind

theorem normalized_increment (s c d : R)
    (h : s^3-c*(1-d)*s^2-d=0) :
    (s-1)*((s-c*(1-d))*(s+1)+1) = (c-1)*(1-d) := by grind

-- Exact identity behind the monotone critical curve: H = p*mu-r+1,
-- r' = mu*r, mu' = variance. No differentiation infrastructure is assumed.
theorem slope_identity (p mu v r : R) :
    (p*v-(r-1)*mu)-mu*(p*mu-r+1) = p*(v-mu^2) := by grind

-- H at p=1/2, after clearing denominators. Here B=exp(-w/2), z=w/2.
theorem endpoint_slope (z B H : R)
    (h : (1-B)*(1+B)*H = z*(2+B)*(1+B)-3*(1-B)*(1+B)-(1-B)^2) :
    (1-B)*(1+B)*H = (2+B)*(z*(1+B)-2*(1-B)) := by grind

-- Tangency with F=1, F'=0; X=exp(-gamma*z), Y=exp(-z).
theorem tangent_identity (g X Y I C : R)
    (hI : (1-g)*I=X-Y) (hF : X*Y^2+C*I=1)
    (hT : X*C=1+(g+1)*X*Y^2) :
    g*X=X*Y^3*(g+1)-2*X^2*Y^2+Y := by grind

-- Critical point algebra: r=exp(u_*), 3*r*u_*=r^2+r-2.
-- K2r is 2*r times the second-order coefficient K at criticality.
def criticalK2r (r u : R) : R :=
    4*u^2+r*u^2-2*r*u+2*r-2-2*(r+1-2*u)*(r*u-r+1)

theorem critical_factor (r u : R) (h : 3*r*u=r^2+r-2) :
    9*r^2*criticalK2r r u=(4-r)*(r-1)^2*(r+2)^2 := by
  unfold criticalK2r
  grind

theorem critical_alpha (r u alpha : R) (h : 3*r*u=r^2+r-2)
    (ha : alpha=r+1-2*u) :
    r*(3*alpha-5)=(r-2)^2 ∧ r*(6-3*alpha)=(4-r)*(r-1) := by grind

-- Coefficient of x^(2n+1) in x(2+cosh x)-3*sinh x, multiplied
-- by (2n+1)!, is 2n-2 for n>=1. All n>=2 terms are positive.
theorem hyperbolic_coefficient (n : Nat) (hn : 2 ≤ n) : 0 < (2*n+1)-3 := by omega

end Algebra

section Order
open Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

private theorem sq_pos (x : R) (hx : 0 < x) : 0 < x*x := OrderedRing.mul_pos hx hx

private theorem mul_nonneg (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x*y :=
  OrderedRing.mul_nonneg hx hy

-- The Perron root sign comparison used in the full proof, conditional only
-- on the scalar root identity and positivity (existence is analytic).
theorem reverse_sign (r Z D : R) (hr : 0 < r) (hD : 0 ≤ D)
    (h : r^3=Z*r^2+D) : (1 < r ↔ 1 < Z+D) := by
  have hr2 : 0 < r*r := sq_pos r hr
  have hd : (r-Z)*(r*r)=D := by grind
  have hz : 0 ≤ r-Z := by
    by_cases hn : 0 ≤ r-Z
    · exact hn
    · have hl : r-Z < 0 := by grind
      have hm := OrderedRing.mul_lt_mul_of_pos_right hl hr2
      grind
  have hrp : 0 ≤ r+1 := by grind
  have hnn := mul_nonneg (r-Z) (r+1) hz hrp
  have hp : 0 < (r-Z)*(r+1)+1 := by grind
  have he : (r-1)*((r-Z)*(r+1)+1)=Z+D-1 := by grind
  constructor
  · intro h1
    have h2 : 0 < r-1 := by grind
    have hm := OrderedRing.mul_pos h2 hp
    grind
  · intro h1
    by_cases hn : 1 < r
    · exact hn
    · have h2 : r-1 ≤ 0 := by grind
      have hm := OrderedRing.mul_le_mul_of_nonneg_right h2 (show 0 ≤ (r-Z)*(r+1)+1 from by grind)
      grind

theorem critical_positive_factor (r : R) (h1 : 2 < r) (h2 : r < 4) :
    0 < (4-r)*(r-1)^2*(r+2)^2 := by
  have a : 0 < 4-r := by grind
  have b : 0 < r-1 := by grind
  have c : 0 < r+2 := by grind
  have b2 : 0 < (r-1)*(r-1) := sq_pos _ b
  have c2 : 0 < (r+2)*(r+2) := sq_pos _ c
  have := OrderedRing.mul_pos (OrderedRing.mul_pos a b2) c2
  grind

theorem critical_alpha_bounds (r alpha : R) (h1 : 2 < r) (h2 : r < 4)
    (ha : r*(3*alpha-5)=(r-2)^2) (hb : r*(6-3*alpha)=(4-r)*(r-1)) :
    5 < 3*alpha ∧ 3*alpha < 6 := by
  have hr : 0 < r := by grind
  have ha0 : 0 < (r-2)*(r-2) := sq_pos _ (by grind)
  have hb0 : 0 < (4-r)*(r-1) := OrderedRing.mul_pos (by grind) (by grind)
  constructor
  · by_cases h : 5 < 3*alpha
    · exact h
    · have hh : 3*alpha-5 ≤ 0 := by grind
      have hh2 := OrderedRing.mul_le_mul_of_nonneg_left hh (show 0 ≤ r from by grind)
      grind
  · by_cases h : 3*alpha < 6
    · exact h
    · have hh : 6-3*alpha ≤ 0 := by grind
      have hh2 := OrderedRing.mul_le_mul_of_nonneg_left hh (show 0 ≤ r from by grind)
      grind
end Order

-- Exact rational enclosures for the nonzero root of
-- exp(u)+1-2/exp(u)-3*u=0. The analytic tail bound is in the manuscript.
def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def expLower (x : Rat) (N : Nat) : Rat :=
  (List.range (N+1)).foldl (fun s k => s+x^k/(fact k : Rat)) 0

def expUpper (x : Rat) (N : Nat) : Rat :=
  expLower x N + (x^(N+1)/(fact (N+1) : Rat))/(1-x/((N+2 : Nat) : Rat))

def uLo : Rat := 1035658479/1000000000
def uHi : Rat := 1035658480/1000000000
def g (u e : Rat) : Rat := e+1-2/e-3*u

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exp_root_bracket : g uLo (expUpper uLo 22) < 0 ∧
    0 < g uHi (expLower uHi 22) := by decide_cbv

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem alpha_bracket :
    (174564357/100000000 : Rat) < expLower uLo 22+1-2*uHi ∧
    expUpper uHi 22+1-2*uLo < (174564359/100000000 : Rat) := by decide_cbv

#print axioms char_reverse
#print axioms char_forward
#print axioms reverse_compare
#print axioms forward_compare
#print axioms normalized_bound
#print axioms normalized_increment
#print axioms slope_identity
#print axioms endpoint_slope
#print axioms tangent_identity
#print axioms critical_factor
#print axioms critical_alpha
#print axioms hyperbolic_coefficient
#print axioms reverse_sign
#print axioms critical_positive_factor
#print axioms critical_alpha_bounds
#print axioms exp_root_bracket
#print axioms alpha_bracket
end DispersalCore7
