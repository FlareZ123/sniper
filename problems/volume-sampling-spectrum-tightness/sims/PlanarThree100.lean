import Lean

/- Exact scalar and integer core for the three-projective-direction theorem.
   The Parseval/angle representation, positivity and geometric attainment
   are proved in the accompanying manuscript, not asserted in Lean. -/
namespace PlanarThree100

-- The three cross-pair constraints are equivalent to this linear form.
theorem pair_linear (r u p q z A B : Rat)
    (hm : p+q+z=1) :
    (1-2*z <= 4*A*(u*p+r*q)+4*B*r*u) ↔
    (1-2*A*u)*p+(1-2*A*r)*q <= 1/2+2*B*r*u := by
  grind

-- Eliminate three masses without division. This polynomial is necessary
-- when the three c_i = 1-2 A R_i satisfy the triangle inequalities.
theorem dual_identity (r u v A B : Rat) (h : r+u+v=1) :
    let c := 1-2*A*r
    let d := 1-2*A*u
    let e := 1-2*A*v
    ((c+d-e)*e*(1/2+2*B*r*u)+(d+e-c)*c*(1/2+2*B*u*v)+
      (e+c-d)*d*(1/2+2*B*v*r))/2-c*d*e =
      -A^2+A-1/4+B*(1-2*A)*(r*u+u*v+v*r)+
      (4*A^2*B+8*A^3+6*A*B)*r*u*v := by
  dsimp
  grind

theorem dual_weight_identity (c d e p q z : Rat) :
    (c+d-e)*e*(d*p+c*q)+(d+e-c)*c*(e*q+d*z)+
      (e+c-d)*d*(c*z+e*p)=2*c*d*e*(p+q+z) := by grind

-- All three mass inequalities combine by nonnegative multipliers.
theorem dual_necessary (c d e p q z k1 k2 k3 : Rat)
    (hc : 0 <= c) (hd : 0 <= d) (he : 0 <= e)
    (ht1 : 0 <= c+d-e) (ht2 : 0 <= d+e-c) (ht3 : 0 <= e+c-d)
    (hs : p+q+z=1)
    (h1 : d*p+c*q <= k1) (h2 : e*q+d*z <= k2) (h3 : c*z+e*p <= k3) :
    2*c*d*e <= (c+d-e)*e*k1+(d+e-c)*c*k2+(e+c-d)*d*k3 := by
  have j1 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.mul_nonneg ht1 he)
  have j2 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg ht2 hc)
  have j3 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.mul_nonneg ht3 hd)
  have ji := dual_weight_identity c d e p q z
  have j0 : 2*c*d*e*(p+q+z)=2*c*d*e := by rw [hs]; grind
  grind

theorem cap_necessary (c d e p q z k1 k2 : Rat)
    (ht : 0 <= c-d-e) (hp : p <= 1/2) (hs : p+q+z=1)
    (h1 : d*p+c*q <= k1) (h2 : e*p+c*z <= k2) :
    c <= k1+k2+(c-d-e)/2 := by
  have j := Rat.mul_le_mul_of_nonneg_left hp ht
  have ji : (d*p+c*q)+(e*p+c*z)+(c-d-e)*p=c := by grind
  grind

-- If a triangle inequality fails, use the mass cap p<=1/2.
theorem cap_identity (r u v A B : Rat) (h : r+u+v=1) :
    let c := 1-2*A*r
    let d := 1-2*A*u
    let e := 1-2*A*v
    (1/2+2*B*r*u)+(1/2+2*B*r*v)+(c-d-e)/2-c =
      (2*A+4*B*r*(1-r)-1)/2 := by dsimp; grind

theorem cap_contradiction (r A B : Rat) (hb : 0 <= B)
    (ht : 2*A+B < 1) : 2*A+4*B*r*(1-r) < 1 := by
  have hs : 0 <= (2*r-1)^2 := by
    by_cases hr : 0 <= 2*r-1
    · exact Rat.pow_nonneg hr
    · have h' : 0 <= -(2*r-1) := by grind
      have hh := Rat.pow_nonneg (n:=2) h'
      grind
  have hp := Rat.mul_nonneg hb hs
  grind

-- Exact interpolation coefficient for A=-a<0, b=2*A+B in [3/4,1).
-- No divisions are needed to prove 0 <= lambda < 9/4.
theorem neg_coefficient (a b : Rat) (ha : 0 < a)
    (hb : 3/4 <= b) (hb' : b < 1) :
    let C := (b+2*a)*(1+2*a)
    let N := 4*a^2*(3-b)+6*a*b
    0 < C ∧ 0 < N ∧ 4*N < 9*C := by
  dsimp
  have hC : 0 < (b+2*a)*(1+2*a) := Rat.mul_pos (by grind) (by grind)
  have ha2 : 0 < a*a := Rat.mul_pos ha ha
  have hn1 := Rat.mul_pos ha2 (show 0 < 3-b by grind)
  have hn2 := Rat.mul_pos ha (show 0 < b by grind)
  have h1 := Rat.mul_nonneg (show 0 <= 16*b-12 by grind) (Rat.le_of_lt ha2)
  have h2 := Rat.mul_pos (show 0 < 18-6*b by grind) ha
  have h3 : 0 < 9*b := by grind
  constructor
  · exact hC
  constructor
  · grind
  · grind

theorem neg_substitution (a b A B : Rat) (hA : A = -a) (hB : B=b+2*a) :
    B*(1-2*A)=(b+2*a)*(1+2*a) ∧
    -(4*A^2*B+8*A^3+6*A*B)=4*a^2*(3-b)+6*a*b := by grind

-- A balancing transfer increases both elementary symmetric sums.
theorem balance_transfer (a b c : Int) (ha : 1 <= a) (hb : 1 <= b)
    (hc : a+2 <= c) :
    a*b+b*c+c*a < (a+1)*b+b*(c-1)+(c-1)*(a+1) ∧
    a*b*c < (a+1)*b*(c-1) := by
  have ht := Int.mul_pos (show 0 < b by omega) (show 0 < c-a-1 by omega)
  grind

-- Symmetric endpoint objective: D is 16 n^3 times
-- (1/4 - e2 + (9/4)e3) for fractions (a,b,c)/n.
def D (n a b c : Int) : Int := a*(n-3*a)^2+(4*n-9*a)*(b-c)^2

theorem endpoint_identity (n a b c : Int) (h : a+b+c=n) :
    D n a b c = 4*n^3-16*n*(a*b+b*c+c*a)+36*a*b*c := by
  unfold D
  grind

theorem endpoint_nonneg (n a b c : Int) (ha : 1 <= a)
    (hab : a <= b) (hac : a <= c) (h : a+b+c=n) : 0 <= D n a b c := by
  have h1 := Int.mul_nonneg (show 0 <= a by omega) (Int.sq_nonneg (n-3*a))
  have h2 := Int.mul_nonneg (show 0 <= 4*n-9*a by omega) (Int.sq_nonneg (b-c))
  unfold D
  omega

theorem endpoint_mod2 (m a b c : Int) (ha : 1 <= a)
    (hab : a <= b) (hac : a <= c) (h : a+b+c=3*m+2) :
    4*m <= D (3*m+2) a b c := by
  have ham : a <= m := by omega
  have h1 := Int.mul_nonneg (show 0 <= a by omega) (show 0 <= m-a by omega)
  have h2 := Int.mul_nonneg (show 0 <= m-a by omega)
    (show 0 <= 9*a*(m-a)+12*a-4 by grind)
  have he : a*(3*m+2-3*a)^2-4*m=(m-a)*(9*a*(m-a)+12*a-4) := by grind
  have h3 := Int.mul_nonneg (show 0 <= 4*(3*m+2)-9*a by omega) (Int.sq_nonneg (b-c))
  unfold D
  omega

theorem endpoint_mod1 (m a b c : Int) (ha : 1 <= a)
    (hab : a <= b) (hac : a <= c) (h : a+b+c=3*m+1) :
    4*(m+1) <= D (3*m+1) a b c := by
  have ham : a <= m := by omega
  have hc' : 0 <= 4*(3*m+1)-9*a := by omega
  by_cases he : a=m
  · have hne : b-c ≠ 0 := by omega
    have hs : 1 <= (b-c)^2 := by
      by_cases hh : 0 <= b-c
      · have ht := Int.mul_le_mul_of_nonneg_right (show 1 <= b-c by omega) hh
        grind
      · have ht := Int.mul_le_mul_of_nonneg_right (show 1 <= -(b-c) by omega) (show 0 <= -(b-c) by omega)
        grind
    subst a
    have ht := Int.mul_le_mul_of_nonneg_left hs (show 0 <= 3*m+4 by omega)
    have hD : D (3*m+1) m b c = m+(3*m+4)*(b-c)^2 := by unfold D; grind
    rw [hD]
    omega
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 1 <= m-a by omega) (show 0 <= a by omega)
    have h2 := Int.mul_nonneg (show 0 <= m+1-a by omega)
      (show 0 <= 9*a*(m-a)-3*a-4 by grind)
    have heq : a*(3*m+1-3*a)^2-4*(m+1)=(m+1-a)*(9*a*(m-a)-3*a-4) := by grind
    have h3 := Int.mul_nonneg hc' (Int.sq_nonneg (b-c))
    unfold D
    omega

theorem endpoint_balanced (m : Int) :
    D (3*m) m m m=0 ∧ D (3*m+1) m m (m+1)=4*(m+1) ∧
      D (3*m+2) m (m+1) (m+1)=4*m := by unfold D; grind

#print axioms pair_linear
#print axioms dual_identity
#print axioms dual_weight_identity
#print axioms dual_necessary
#print axioms cap_necessary
#print axioms cap_identity
#print axioms cap_contradiction
#print axioms neg_coefficient
#print axioms neg_substitution
#print axioms balance_transfer
#print axioms endpoint_identity
#print axioms endpoint_nonneg
#print axioms endpoint_mod2
#print axioms endpoint_mod1
#print axioms endpoint_balanced
end PlanarThree100
