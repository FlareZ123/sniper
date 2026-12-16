import Std

/-! Algebraic and rational-margin certificates for Agent 2's explicit Nakano
stability proof. No real analysis or measure theory is claimed formalized here.
The abstract polynomial identities hold in arbitrary commutative rings.
The graph lemma is an exhaustive proof of all eight matching-edge selections. -/
namespace NakanoEffective2
open Lean.Grind

-- The exact zero-sum four-vector Euclidean slack identity: a,b,c,d are
-- the four lengths and P,Q,R the three complementary pair-sum lengths.
theorem four_deficit_identity {K : Type} [CommRing K]
    (a b c d P Q R : K)
    (hf : P*P+Q*Q+R*R = a*a+b*b+c*c+d*d) :
    (a+b+c+d)*(a+b+c+d-P-Q-R) =
      (a+b-P)*(c+d-P)+(a+c-Q)*(b+d-Q)+(a+d-R)*(b+c-R) := by
  grind

-- Coordinatewise Frechet identity; summing gives hf above for real vectors.
theorem frechet_scalar {K : Type} [CommRing K] (x y z : K) :
    (x+y)*(x+y)+(x+z)*(x+z)+(y+z)*(y+z) =
      x*x+y*y+z*z+(x+y+z)*(x+y+z) := by
  grind

-- Exact numerator of 1-alpha^2-beta^2 when D=a+b+l,
-- alpha=(a+l)/D, beta=(b+l)/D.
theorem weight_gap_numerator {K : Type} [CommRing K] (a b l : K) :
    (a+b+l)*(a+b+l)-(a+l)*(a+l)-(b+l)*(b+l) = 2*a*b-l*l := by
  grind

-- Cross-multiplied inequality (2ab-l^2)/D^2 >= b/(3D).
-- H1,H2 express l^2<=ab and bD<=3ab; no positivity lost by cancellation.
theorem weight_gap_bound {K : Type} [Field K] [LE K] [LT K]
    [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]
    (a b l : K) (h1 : l*l <= a*b) (h2 : b*(a+b+l) <= 3*a*b) :
    b*(a+b+l) <= 3*(2*a*b-l*l) := by
  grind

-- Numerator identity for the one-small-vector gradient contraction.
-- u,v are unit directions with dot product C and x+y has length q,
-- so u dot w + v dot w = (a+b)(1+C)/q.
theorem gradient_gap_numerator {K : Type} [CommRing K]
    (a b q C uW vW : K)
    (h : q*(uW+vW) = (a+b)*(1+C)) :
    q*(1-(3+2*C-2*uW-2*vW)) = 2*(1+C)*(a+b-q) := by
  grind

-- Pair deficit: (a+b-q)(a+b+q)=ab times squared angular distance,
-- where q^2=a^2+b^2+2abC, distanceSq=2-2C.
theorem pair_deficit_numerator {K : Type} [CommRing K]
    (a b q C : K) (h : q*q = a*a+b*b+2*a*b*C) :
    (a+b-q)*(a+b+q) = a*b*(2-2*C) := by
  grind

-- Exactly one edge is selected from each perfect matching of K4.
-- The triangle case has a common direction for three vectors; the star
-- case forces all four toward the center, impossible for zero sum.
def E := Fin 4 × Fin 4

def m1 (s : Bool) : E := if s then (0,1) else (2,3)
def m2 (s : Bool) : E := if s then (0,2) else (1,3)
def m3 (s : Bool) : E := if s then (0,3) else (1,2)
def has (e : E) (i : Fin 4) : Bool := e.1 == i || e.2 == i

def starOrTriangle (a b c : Bool) : Bool :=
  let es := [m1 a,m2 b,m3 c]
  let vs : List (Fin 4) := [0,1,2,3]
  vs.any (fun i => es.all (fun e => has e i)) ||
    vs.any (fun i => es.all (fun e => !(has e i)))

theorem matching_edge_cases : ∀ a b c : Bool, starOrTriangle a b c = true := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide

-- Exact dyadic thresholds and all non-transcendental numerical gates.
def dp (n : Nat) : Rat := 1 / (2 ^ n)
def s0 : Rat := dp 26
def eta : Rat := dp 40
def cutoff : Rat := dp 50
def radius : Rat := dp 55
def tau : Rat := dp 64
def S : Rat := dp 512
def T : Rat := dp 2048
def eps : Rat := dp 8192
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_margin :
    (1024:Rat)*eta <= s0/12 ∧ (2048:Rat)*eta <= 1/2 ∧
    66*eta <= s0/24 ∧ 1100*dp 13 <= 1/4 ∧
    99*eta <= 1/4 ∧ 6946*eta <= 1/4 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chart_margin :
    radius <= cutoff/2 ∧ 16*tau <= radius ∧
    6*radius+800*dp 80+18*cutoff <= eta ∧
    radius+32*dp 80 <= eta ∧ eps <= dp 80 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem large_vector_margin :
    2*eps <= (dp 4095)*(dp 4095) ∧
    4*dp 4095/T <= tau*tau := by decide +kernel

-- sqrt(a) <= 2^-255 when a <= 2S, and d^2 <= 2048S.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_small_margins :
    2*S <= (dp 255)*(dp 255) ∧ 64*dp 255 <= 3/64 ∧
    2048*S <= (dp 250)*(dp 250) ∧
    8192*(eps+S)+dp 250 <= dp 249 ∧
    dp 249 <= (dp 124)*(dp 124) ∧
    4*dp 124+4*dp 250 <= tau ∧ 24*S <= tau ∧
    1/6-2*S >= (1:Rat)/8 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem one_small_margins :
    T < S/2 ∧ 48*eps+6*T/S <= dp 1532 ∧
    8*dp 1532/S <= (dp 508)*(dp 508) ∧
    2*dp 1532+6*dp 508 <= tau*tau ∧ dp 508 <= tau := by decide +kernel

#print axioms four_deficit_identity
#print axioms frechet_scalar
#print axioms weight_gap_numerator
#print axioms weight_gap_bound
#print axioms gradient_gap_numerator
#print axioms pair_deficit_numerator
#print axioms matching_edge_cases
#print axioms local_margin
#print axioms chart_margin
#print axioms large_vector_margin
#print axioms two_small_margins
#print axioms one_small_margins
end NakanoEffective2
