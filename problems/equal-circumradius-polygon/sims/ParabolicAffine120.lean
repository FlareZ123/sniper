import Lean

/-! Algebraic checks accompanying the full affine-orbit quadrilateral
classification. The prose proof supplies compactness, finite-dimensional
rational linear algebra, geometry, and the root argument. -/
namespace ParabolicAffine120
open Lean.Grind Std

section Ring
variable {K : Type} [CommRing K]

def parabola (k l m x : K) := k*x*x+l*x+m

-- The oriented twice-area of three points on one parabola.
theorem vandermonde_area (a b c k l m : K) :
    (b-a)*(parabola k l m c-parabola k l m a) -
      (c-a)*(parabola k l m b-parabola k l m a) =
    k*(b-a)*(c-b)*(c-a) := by
  unfold parabola
  grind

-- The (nonnegative-curvature-normalized) width jump vector for a triangle
-- with horizontal coordinates a<b<c is (c-b,a-c,b-a).
-- Its dot product with arbitrary coordinates is skew-symmetric.
def jumpPair (a b c x y z : K) := x*(c-b)+y*(a-c)+z*(b-a)

theorem jump_pair_skew (a b c x y z : K) :
    jumpPair a b c x y z = -jumpPair x y z a b c := by
  unfold jumpPair
  grind

theorem jump_pair_self (a b c : K) : jumpPair a b c a b c = 0 := by
  unfold jumpPair
  grind

theorem jump_sum_zero (a b c : K) : (c-b)+(a-c)+(b-a)=0 := by
  grind

-- Summing width jumps over boundary vertices with edge slopes s_i
-- yields the boundary edge-slope moment, here checked for a 4-cycle.
theorem boundary_moment4 (a b c d s t u v : K) :
    a*(v-s)+b*(s-t)+c*(t-u)+d*(u-v) =
    (b-a)*s+(c-b)*t+(d-c)*u+(a-d)*v := by
  grind

-- The finite-dimensional skew elimination step. These are aggregate
-- bilinear identities obtained by summing the triple identities.
theorem skew_elimination (q p t x : K)
    (hskew : x = -(q+t*p)) (hzero : p=0) : x = -q := by
  grind

-- The product numerator at four distinct poles is nonzero if the
-- chosen residue and the three other denominator factors are nonzero.
-- The top two coefficients cancel by the closed-polygon identities.
def num4 (a b c d p q r s t : K) :=
    p*p*(b+t*q)*(c+t*r)*(d+t*s) +
    q*q*(a+t*p)*(c+t*r)*(d+t*s) +
    r*r*(a+t*p)*(b+t*q)*(d+t*s) +
    s*s*(a+t*p)*(b+t*q)*(c+t*r)

theorem numerator_linear4 (a b c d p q r s t : K)
    (hx : a+b+c+d=0) (hy : p+q+r+s=0) :
    num4 a b c d p q r s t =
      num4 a b c d p q r s 0 +
      t*(num4 a b c d p q r s 1-num4 a b c d p q r s 0) := by
  have hd : d = -(a+b+c) := by grind
  have hs : s = -(p+q+r) := by grind
  subst d
  subst s
  unfold num4
  grind

theorem numerator_at_pole (a b c d p q r s t : K)
    (h : a+t*p=0) :
    num4 a b c d p q r s t = p*p*(b+t*q)*(c+t*r)*(d+t*s) := by
  unfold num4
  grind

-- Projection ratios cannot be rational unless the two direction vectors
-- are proportional, or the irrational parameter is forced to be rational.
theorem projection_relation (a b c d r t : K)
    (h : a+t*b=r*(c+t*d)) : (b-r*d)*t=r*c-a := by
  grind

end Ring

section Field
variable {K : Type} [Field K]

theorem reciprocal_swap (a b t : K) (h : a+t*b ≠ 0) :
    a*a/(a+t*b) = a-t*b+t*t*(b*b/(a+t*b)) := by
  grind

theorem explicit_quad_moment (t : K) (h0 : t ≠ 0) (h1 : t+1 ≠ 0)
    (h3 : t-3 ≠ 0) :
    1/(t+1)+1/(t-3)-2/t = (2*t+6)/(t*(t+1)*(t-3)) := by
  grind

end Field

section Ordered
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K]

-- Sharp horizontal product bound for one parabolic triangle.
theorem span_product (u v : K) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    4*u*v*(u+v) ≤ (u+v)*(u+v)*(u+v) := by
  have hs : 0 ≤ (u-v)^2 := OrderedRing.sq_nonneg
  have hsq : 0 ≤ (u-v)*(u-v) := by simpa [Semiring.pow_succ, Semiring.pow_zero, Semiring.one_mul] using hs
  have huv : 0 ≤ u+v := by grind
  have h := OrderedRing.mul_nonneg hsq huv
  grind

-- Scalar final bound: nonzero q with absolute value at least one/D,
-- and positive curvature K with K*q=B (take signs consistently).
theorem scalar_obstruction (A Kc B q D M L : K)
    (_hA : 0 < A) (hK : 0 < Kc) (_hq : 0 < q)
    (_hD : 0 < D) (hM : 0 < M) (hL : 0 < L)
    (harea : 8*A ≤ M*Kc*L*L*L)
    (hden : 1 ≤ D*q) (hB : B=Kc*q) :
    8*A ≤ M*B*D*L*L*L := by
  have hM0 : 0 ≤ M := Preorder.le_of_lt hM
  have hK0 : 0 ≤ Kc := Preorder.le_of_lt hK
  have hL0 : 0 ≤ L := Preorder.le_of_lt hL
  have hmult : 0 ≤ M*Kc*L*L*L :=
    OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hM0 hK0) hL0) hL0) hL0
  have h := OrderedRing.mul_le_mul_of_nonneg_right hden hmult
  have heq : D*q*(M*Kc*L*L*L)=M*B*D*L*L*L := by grind
  rw [heq, Semiring.one_mul] at h
  exact Std.IsPreorder.le_trans _ _ _ harea h

end Ordered

-- Hadamard budget: each row's l1 norm is at most twice its number
-- of incident triangle cycles; 2c <= 2^c for c>=1.
theorem two_incidence_pow (c : Nat) (hc : 1 ≤ c) : 2*c ≤ 2^c := by
  induction c with
  | zero => omega
  | succ c ih =>
    by_cases hz : c=0
    · subst c; decide
    · have h := ih (by omega)
      rw [Nat.pow_succ]
      omega

def prodBound : List Nat → Nat
  | [] => 1
  | c::cs => 2*c*prodBound cs

def incSum : List Nat → Nat
  | [] => 0
  | c::cs => c+incSum cs

theorem incidence_product (cs : List Nat) (hc : ∀ c ∈ cs, 1 ≤ c) :
    prodBound cs ≤ 2^(incSum cs) := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    have h1 := two_incidence_pow c (hc c (by simp))
    have h2 := ih (by intro x hx; exact hc x (by simp [hx]))
    simp only [prodBound,incSum,Nat.pow_add]
    exact Nat.mul_le_mul h1 h2

#print axioms vandermonde_area
#print axioms jump_pair_skew
#print axioms jump_pair_self
#print axioms jump_sum_zero
#print axioms boundary_moment4
#print axioms skew_elimination
#print axioms numerator_linear4
#print axioms numerator_at_pole
#print axioms projection_relation
#print axioms reciprocal_swap
#print axioms explicit_quad_moment
#print axioms span_product
#print axioms scalar_obstruction
#print axioms two_incidence_pow
#print axioms incidence_product
end ParabolicAffine120
