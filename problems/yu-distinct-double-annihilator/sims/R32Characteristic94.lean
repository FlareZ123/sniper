import Std
open Lean.Grind

namespace R32Characteristic94
set_option warningAsError true
set_option maxHeartbeats 0

-- The coefficient of the iterated raising/lowering obstruction is exactly
-- (s+2)(s+4), which is the reason for the two exceptional strings.
theorem boundary_eigen_factor {R : Type u} [CommRing R] (s : R) :
    8+s*(s+6)=(s+2)*(s+4) := by grind

-- In the first boundary, degree m-1 coefficients involve the symmetric
-- correction; the highest nontrivial coefficient after interpolation is
-- twice the second elementary symmetric function. This identity is the
-- scalar multiplication/addition at degree p-1 in (S-z) B'(z)+B(z).
theorem leading_second_coefficient {R : Type u} [CommRing R] (S e2 p : R)
    (hp : p=0) : S*(-S*p)-(p-1)*e2+e2=2*e2 := by grind

-- Descent on elementary symmetric functions under exchanging one label.
def elementary {R : Type u} [CommRing R] : Nat → List R → R
  | 0, _ => 1
  | _+1, [] => 0
  | k+1, a::as => elementary (k+1) as + a*elementary k as

theorem elementary_exchange {R : Type u} [CommRing R]
    (r : Nat) (L : List R) (a b : R) :
    elementary (r+1) (a::L) - elementary (r+1) (b::L) =
      (a-b)*elementary r L := by simp [elementary]; grind

-- Alternating exchange of two/three distinct selected nodes in the mixed
-- symmetric quadratic/cubic. Terms involving fewer selected labels cancel.
def mixedTwo {R : Type u} [CommRing R] (a b u v : R) : R := a*v+b*u

def mixedThree {R : Type u} [CommRing R] (a b c u v w : R) : R :=
  u*b*c+a*v*c+a*b*w

theorem mixed_two_exchange {R : Type u} [CommRing R]
    (a b c d u v w z : R) :
    mixedTwo a c u w - mixedTwo b c v w - mixedTwo a d u z + mixedTwo b d v z =
      (u-v)*(c-d)+(a-b)*(w-z) := by unfold mixedTwo; grind

theorem mixed_three_exchange {R : Type u} [CommRing R]
    (a b c d e f u v w x y z : R) :
    mixedThree a c e u w y - mixedThree b c e v w y -
      mixedThree a d e u x y - mixedThree a c f u w z +
      mixedThree b d e v x y + mixedThree b c f v w z +
      mixedThree a d f u x z - mixedThree b d f v x z =
      (u-v)*(c-d)*(e-f)+(a-b)*(w-x)*(e-f)+(a-b)*(c-d)*(y-z) := by
  unfold mixedThree; grind

theorem three_slopes {K : Type u} [Field K]
    (a b c u v w : K) (ha : a≠0) (hb : b≠0) (hc : c≠0)
    (h : u*b*c+a*v*c+a*b*w=0) : u/a+v/b+w/c=0 := by grind

theorem two_slopes {K : Type u} [Field K]
    (a b u v : K) (ha : a≠0) (hb : b≠0)
    (h : u*b+a*v=0) : u/a+v/b=0 := by grind

-- Complement-pair expansion in the characteristic-five exceptional case.
-- T,E2,Z,Z2 are the totals of nodes, pair products, weighted first and
-- second moments. The total of the weights is zero.
def pairCoefficient {R : Type u} [CommRing R] (T E2 a b : R) : R :=
  -E2+T*(2*a+b)-(3*a*a+2*a*b+b*b)

theorem complement_pair_expansion {R : Type u} [CommRing R]
    (T E2 Z Z2 a b u v : R) :
    (-u-v)*(E2-T*(a+b)+a*a+a*b+b*b) -
      (T-a-b)*(Z-a*u-b*v)+(Z2-a*a*u-b*b*v) =
      pairCoefficient T E2 a b*u + pairCoefficient T E2 b a*v +
      (a+b)*Z+Z2-T*Z := by unfold pairCoefficient; grind

-- Equality at a node after cross-multiplying two rational interpolation
-- equations, even if a denominator vanishes at that node.
theorem cross_multiply_at_node {R : Type u} [CommRing R]
    (A B C D w : R) (h1 : A*w+B=0) (h2 : C*w+D=0) :
    B*C-D*A=0 := by grind

-- Characteristic-three direct coefficients of the two original products
-- on a four-subset. The -3*t^2 term in the second expression vanishes.
theorem char3_first_coefficient {R : Type u} [CommRing R]
    (S T Z a w : R) :
    (S-w)*(T-a)-(Z-a*w) = (2*a-T)*w-(S*a+Z-S*T) := by grind

theorem char3_second_coefficient {R : Type u} [CommRing R]
    (S T E2 Z Z2 a w : R) (h3 : (3:R)=0) :
    (S-w)*(E2-T*a+a*a)-(T-a)*(Z-a*w)+(Z2-a*a*w) =
      (2*T*a-E2)*w+S*a*a+(Z-S*T)*a+(S*E2-T*Z+Z2) := by grind

-- The eliminated cubic must vanish on all five distinct nodes. This is
-- its coefficient expansion; the root-count argument is the ordinary
-- polynomial degree theorem. Comparing leading coefficients then forces
-- S=C=D=0, as certified separately below.
theorem char3_cubic_expansion {R : Type u} [CommRing R]
    (T E2 S C D a : R) :
    (2*T*a-E2)*(S*a+C)+(2*a-T)*(S*a*a+C*a+D) =
      2*S*a^3+(T*S+2*C)*a^2+(T*C-E2*S+2*D)*a-E2*C-T*D := by grind

theorem char3_cubic_coefficients {K : Type u} [Field K]
    (T E2 S C D : K) (h2 : (2:K)≠0)
    (hS : 2*S=0) (hC : T*S+2*C=0) (hD : T*C-E2*S+2*D=0) :
    S=0 ∧ C=0 ∧ D=0 := by
  have hs : S=0 := by grind
  have hc : 2*C=0 := by rw [hs] at hC; grind
  have hc0 : C=0 := by grind
  have hd : 2*D=0 := by rw [hs,hc0] at hD; grind
  exact ⟨hs,hc0,by grind⟩

#print axioms boundary_eigen_factor
#print axioms leading_second_coefficient
#print axioms elementary_exchange
#print axioms mixed_two_exchange
#print axioms mixed_three_exchange
#print axioms two_slopes
#print axioms three_slopes
#print axioms complement_pair_expansion
#print axioms cross_multiply_at_node
#print axioms char3_first_coefficient
#print axioms char3_second_coefficient
#print axioms char3_cubic_expansion
#print axioms char3_cubic_coefficients
end R32Characteristic94
