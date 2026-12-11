import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace SharedPlane74

-- Vanishing common restriction of Q forces the two mean normalizations
-- to agree and the third Q to vanish.
theorem zero_restriction {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (p q a b c : K) (hp : p≠0) (hq : q≠0)
    (hb : b*p=1) (hc : c*q=1)
    (h1 : (a+c)*p=1) (h2' : (a+b)*q=1) : a=0 ∧ b=c ∧ p=q := by
  have ia := Field.mul_inv_cancel h2
  have ip := Field.mul_inv_cancel hp
  have iq := Field.mul_inv_cancel hq
  have h3 : a+c=b := by grind
  have h4 : a+b=c := by grind
  have ha : 2*a=0 := by grind
  grind

-- Difference transport on paired corresponding modes.
theorem paired_scale {K : Type} [Field K]
    (u v q b c a : K) (hu : u≠0) (hv : v≠0) (hq : q≠0)
    (hb : b+b=q) (hc : u*(c+c)=v*q)
    (ha : a= -c) (ht : v*a= -u*b) : u*u=v*v := by
  have he : (u*u-v*v)*q=0 := by grind
  grind

-- The three restrictions of D cannot all be proportional. The two
-- determinants against D3 would require both squared differences = 1.
theorem d_span {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (u v x y : K) (hu : u≠0) (hv : v≠0)
    (hx : u*x=v*v-1) (hy : v*y=u*u-1)
    (d1 : x*v-v*u=0) (d2 : -u*v+u*y=0) : False := by
  have hv0 : v*(v*v-1-u*u)=0 := by grind
  have hu0 : u*(u*u-1-v*v)=0 := by grind
  grind

-- Comparing two Q restrictions when the ratio is not a sign.
theorem equal_squares {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (k a b c H : K) (hk : k*k≠1)
    (h1 : H+(k*k-1)*(a-b-c)=0)
    (h2' : H+(k*k-1)*(b-a-c)=0)
    (h3 : H+(k*k-1)*(c-a-b)=0) : a=b ∧ b=c := by
  have i2 := Field.mul_inv_cancel h2
  have ik := Field.mul_inv_cancel (show k*k-1≠0 by grind)
  have hab : (k*k-1)*(2*(a-b))=0 := by grind
  have hbc : (k*k-1)*(2*(b-c))=0 := by grind
  grind

-- A rank-one mean slice and two difference planes in its radical force
-- equality of the mean projections.
theorem mean_projections {K : Type} [Field K]
    (p q k : K) (hk : k≠0) (h1 : k*(p*p+q*q)=1)
    (h2 : k*p*q+k*p*q=1) : p=q := by
  have he : k*((p-q)*(p-q))=0 := by grind
  grind

-- In the exceptional projected-mean branch the cross mean is -k times
-- the sum of squares. Its fixed normalization forces reflection.
theorem reflection_sign {K : Type} [Field K]
    (k s : K) (h1 : s=1) (h2 : -k*s=1) : k= -1 := by grind

-- Difference transport and cross zeros yield incompatible coefficients
-- on the remaining mean-mixed slice.
theorem mixed_zero {K : Type} [Field K]
    (a l : K) (h1 : (a+1)*l=0) (h2 : a*l=0) : l=0 := by grind

-- A sum of three modes annihilates each mode if it annihilates
-- twice each mode minus the sum. Scalar evaluation of the covector step.
theorem sum_annihilation {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (x y z s : K) (hs : x+y+z=s)
    (h1 : 2*x-s=0) (h2' : 2*y-s=0) (h3 : 2*z-s=0) :
    s=0 ∧ x=0 ∧ y=0 ∧ z=0 := by
  have i2 := Field.mul_inv_cancel h2
  grind

-- If the binary cubic is diagonal and both coordinate triple products
-- are nonzero, the coordinate-specific signs must actually agree.
theorem diagonal_signs {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (x y a b c : K) (hx : x≠0) (hy : y≠0)
    (ha : a*a=1) (hb : b*b=1) (hc : c*c=1)
    (z1 : b*c*x+y=0) (z2 : a*c*x+y=0) (z3 : a*b*x+y=0)
    (q1 : a*x+y=0) : a=1 ∧ b=1 ∧ c=1 := by
  have hax : (b-a)*c*x=0 := by grind
  have hbx : (c-b)*a*x=0 := by grind
  have hab : a=b := by grind
  have hbc : b=c := by grind
  have hsum : x+y=0 := by grind
  have hfinal : (a-1)*x=0 := by grind
  grind

-- Last mean normalization (cross mean 1/2, pair-sum mean 1).
theorem final_mean {K : Type} [Field K]
    (b s : K) (hb : b≠0) (h1 : b*b*s+b*b*s=1)
    (h2 : b*s+b*b*b*s=1) : b=1 := by
  have hs : s≠0 := by grind
  have he : b*s*((b-1)*(b-1))=0 := by grind
  grind

#print axioms zero_restriction
#print axioms paired_scale
#print axioms d_span
#print axioms equal_squares
#print axioms mean_projections
#print axioms reflection_sign
#print axioms mixed_zero
#print axioms sum_annihilation
#print axioms diagonal_signs
#print axioms final_mean
end SharedPlane74
