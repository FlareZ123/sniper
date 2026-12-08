import Std

/-! Algebraic core of the quartic-subfield quotient test and endpoint factor
obstruction. The finite-field geometry, Frobenius linearity, vector-space
ranks and exhaustive C++ census remain in the companion mathematical proof. -/
namespace QuarticEndpoint53
open Lean.Grind

-- The q-Frobenius values X^(q^2), Y^q, Z of an element of
-- S0 + r S0 are x2 + r2*y2, x2 + r1*y2, x2 + r0*y2.
theorem quotient_relation {K : Type} [CommRing K]
    (r0 r1 r2 c x2 y2 : K) (hc : c*(r2-r1)=r1-r0) :
    (x2+r0*y2)-(1+c)*(x2+r1*y2)+c*(x2+r2*y2)=0 := by
  grind

-- The same identity is an exact elimination relation, not merely a
-- necessary equation: given the q^2-Frobenius values of the solved
-- two coordinates, it determines the third.
theorem quotient_reconstruction {K : Type} [CommRing K]
    (r0 r1 r2 c x2 y2 z : K) (hc : c*(r2-r1)=r1-r0)
    (hz : z-(1+c)*(x2+r1*y2)+c*(x2+r2*y2)=0) :
    z=x2+r0*y2 := by grind

-- Homogeneity after applying q-Frobenius separately to each component.
theorem scalar_quotient {K : Type} [CommRing K]
    (t0 t1 t2 x2 c : K) :
    t0*x2-(1+c)*(t1*x2)+c*(t2*x2) =
      (t0-(1+c)*t1+c*t2)*x2 := by grind

-- Express the K-coordinate offset in the E-basis 1,omega, using
-- omega^2=A+B*omega. This is the fast bitset checker's key identity.
theorem quadratic_offset {K : Type} [CommRing K]
    (omega A B d xi xj y1 y2 : K) (h : omega*omega=A+B*omega) :
    omega*d*(xi+omega*xj)-(y1+omega*y2) =
      (d*A*xj-y1)+omega*(d*(xi+B*xj)-y2) := by grind

-- The h coordinate of the canonical E-linear lift H is uniquely
-- determined by the two other coordinates when p_h=1.
theorem lift_coordinate {K : Type} [CommRing K]
    (pi pj hi hj hh : K) (hp : hh+pi*hi+pj*hj=0) :
    hh= -(pi*hi+pj*hj) := by grind

-- The rank-six quotient is four-dimensional over F, and the image of
-- t -> Q(t U) has dimension two. The two remaining coordinates are
-- therefore exactly the rank-two test on projective D.
theorem quotient_dimensions {n w j t : Nat}
    (hn:n=12) (hw:w=8) (hj:j=2) (ht:t+w+j=n) : t=2 := by omega

-- The factor gates use the two Frobenius-parity spans of dimension <=2.
theorem linear_factor_dimension {n a b u : Nat}
    (hn:n>=5) (ha:a<=2) (hb:b<=2) (hu:u+a+b>=n) : u>=1 := by omega

theorem quadratic_radical_intersection {n a b u : Nat}
    (hn:n>=10) (ha:a+4>=n) (hb:b+4>=n) (hu:u+n>=a+b) : u>=2 := by omega

-- Exact enumeration arithmetic; these are ordinary kernel reductions.
theorem restricted_count : 162*3*40*6561 + 648*3*40*6561 + 162*3*40*6561 = (765275040 : Nat) := by decide

theorem full_count : 228246*40*6561 = (59900880240 : Nat) := by decide

theorem expanded_count : 3753*6480*3 = (72958320 : Nat) := by decide

#print axioms quotient_relation
#print axioms quotient_reconstruction
#print axioms scalar_quotient
#print axioms quadratic_offset
#print axioms lift_coordinate
#print axioms quotient_dimensions
#print axioms linear_factor_dimension
#print axioms quadratic_radical_intersection
#print axioms restricted_count
#print axioms full_count
#print axioms expanded_count
end QuarticEndpoint53
