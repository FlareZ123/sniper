import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace AbsentRankOne74

-- G4 on the mean yields equal sums of squares in the three nonzero modes.
theorem equal_norms {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (a b c d m : K)
    (h1 : a+b-c-d=m) (h2' : a-b+c-d=m) (h3 : a-b-c+d=m) :
    b=c ∧ c=d ∧ b=a-m := by
  have i2 := Field.mul_inv_cancel h2
  grind

-- One member of each projected cross pair is zero. When the common
-- norm is nonzero, the missing-mode product constraint forces one row.
theorem one_row_support {K : Type} [Field K]
    (p0 p1 p2 p3 q0 q1 q2 q3 M : K)
    (hp0 : p0 ≠ 0) (hq0 : q0 ≠ 0) (hM : M ≠ 0)
    (h1 : p1*q1=0) (h2 : p2*q2=0) (h3 : p3*q3=0)
    (n1 : p1*p1+q1*q1=M) (n2 : p2*p2+q2*q2=M)
    (n3 : p3*p3+q3*q3=M)
    (dp : p0*p3=p1*p2) (dq : q0*q3=q1*q2) :
    (p1≠0 ∧ p2≠0 ∧ p3≠0 ∧ q1=0 ∧ q2=0 ∧ q3=0) ∨
    (q1≠0 ∧ q2≠0 ∧ q3≠0 ∧ p1=0 ∧ p2=0 ∧ p3=0) := by
  by_cases hp : p3 = 0
  · right
    have hq : q3 ≠ 0 := by grind
    have hq1 : q1 ≠ 0 := by grind
    have hq2 : q2 ≠ 0 := by grind
    grind
  · left
    have hp1 : p1 ≠ 0 := by grind
    have hp2 : p2 ≠ 0 := by grind
    grind

-- In the nonzero-norm branch the two mean projections differ by 2.
theorem mean_ratio {K : Type} [Field K]
    (p0 p1 p2 p3 q0 M : K) (hp0 : p0≠0) (hq0 : q0≠0) (hM : M≠0)
    (h1 : p1*p1=M) (h2 : p2*p2=M) (h3 : p3*p3=M)
    (hp : p0*p3=p1*p2) (hm : M=(p0-q0)*(p0-q0)) :
    p0*p0=M ∧ q0=2*p0 := by
  have hsq : (p0*p3)*(p0*p3)=(p1*p2)*(p1*p2) := by rw [hp]
  have iM := Field.mul_inv_cancel hM
  have he : M*(p0*p0-M)=0 := by grind
  have hh : p0*p0=M := by grind
  have hq : q0*(q0-2*p0)=0 := by grind
  grind

-- The zero-norm branch leaves both nonzero-mode projections zero.
theorem zero_norm_pair {K : Type} [Field K] (p q : K)
    (h1 : p*q=0) (h2 : p*p+q*q=0) : p=0 ∧ q=0 := by grind

-- After choosing signs in the nonzero-norm branch, C's unique relation
-- has nonzero coefficients u,v on modes 1,2. The two middle entries of
-- the indicated column of F1 are nonzero and opposite.
theorem column_constraint {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (u v x y z w k : K) (hu : u≠0) (hv : v≠0) (hk : k+k=1)
    (h1 : u*(k-x)+v*y=0) (h2' : -u*y+v*x=0)
    (h3 : u*z-v*w=0) (h4 : u*w+v*(-k-z)=0) :
    y≠0 ∧ y=w ∧ u*u≠v*v := by
  have i2 := Field.mul_inv_cancel h2
  have ik : k≠0 := by grind
  have hy : y≠0 := by
    intro hy
    have hx : x=0 := by grind
    grind
  have hxy : (u*u-v*v)*y=u*v*k := by grind
  have hw : (u*u-v*v)*w=u*v*k := by grind
  have hdiff : u*u-v*v≠0 := by grind
  have idiff := Field.mul_inv_cancel hdiff
  have he : (u*u-v*v)*(y-w)=0 := by grind
  grind

-- The rank-four minor: two singleton-supported columns, one antisymmetric
-- middle column, and the all-constant mean column.
theorem minor_nonzero {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (a b c d : K) (ha : a≠0) (hb : b≠0) (hc : c≠0) (hd : d≠0) :
    2*a*b*c*d ≠ 0 := by grind

-- Opposite cross supports: the relation on C forces the coefficient u=0,
-- and then the remaining two entries cannot satisfy its row 2 equation.
theorem opposite_support {K : Type} [Field K]
    (e h k u v r s w x y z t j l m n : K)
    (he : e≠0) (hh : h≠0) (hk : k≠0) (hrw : r≠0 ∨ w≠0)
    (a1 : y+v*x = -e*k) (a2 : x+u*k+v*y=0)
    (a3 : z+v*t=0) (a4 : e*l-u*m=0) (a5 : e*j-u*n=0)
    (b1 : r*y=h*w*t) (b2 : r*x=h*w*z)
    (b3 : r*z=h*w*x) (b4 : r*t=h*w*y)
    (b5 : s*j-h*w*k+w*l=0) : False := by
  have hw : w≠0 := by
    intro hw
    have hr : r≠0 := by grind
    have hx : x=0 := by grind
    have hy : y=0 := by grind
    grind
  have hc : h*w*(x+v*y)=0 := by grind
  have hx : x+v*y=0 := by grind
  have hu : u=0 := by grind
  have hj : j=0 := by grind
  have hl : l=0 := by grind
  grind

-- Shared support on indices 0,3: only the displayed four relation equations
-- are needed; the nonzero constant in F0 is incompatible with them.
theorem shared_03 {K : Type} [Field K]
    (e h k u s x y z D : K)
    (he : e≠0) (hh : h≠0) (hk : k≠0)
    (a1 : u*x+y = -e*k) (a2 : z = -u*D)
    (b1 : h*x=s*D) (b2 : h*y=s*z) : False := by
  have hz : h*(u*x+y)=0 := by grind
  grind

-- Shared support on indices 1,2. A relation with no coefficients on those
-- indices is impossible, for either B or C. The factors x,y,z,D are the
-- four entries of the linked two-by-two blocks.
theorem shared_12_relation_nonzero {K : Type} [Field K]
    (e k r s u v w z0 x y z D : K)
    (hk : k≠0) (hrw : r≠0 ∨ w≠0) (hsw : s≠0 ∨ w≠0)
    (huz : u≠0 ∨ z0≠0)
    (a1 : r*k+e*w*x-s*D=0) (a2 : e*w*y-s*z=0)
    (a3 : -e*w*z+s*y=0) (a4 : -e*w*D+w*k+s*x=0)
    (b1 : u*x+z0*y=0) (b2 : u*D+z0*z=0)
    (b3 : u*z+z0*D=0) (b4 : u*y+z0*x=0) : w≠0 ∧ z0≠0 := by
  have hz0 : z0≠0 := by
    intro hz0
    have hu : u≠0 := by grind
    have hx : x=0 := by grind
    have hD : D=0 := by grind
    have hw : w=0 := by grind
    have hr : r=0 := by grind
    grind
  have hw : w≠0 := by
    intro hw
    have hs : s≠0 := by grind
    have hz : z=0 := by grind
    have hx : x=0 := by grind
    have hD : D=0 := by grind
    have hr : r=0 := by grind
    grind
  exact ⟨hw,hz0⟩

-- Normalize the nonzero relation coefficients w,z0 to 1. The linked
-- blocks imply that the B relation's mean coefficient r must vanish.
theorem shared_12_mean_zero {K : Type} [Field K]
    (e k r s u x y z D : K) (hk : k≠0)
    (a1 : r*k+e*x-s*D=0) (a2 : e*y-s*z=0)
    (a3 : -e*D+k+s*x=0)
    (b1 : u*x+y=0) (b2 : u*D+z=0)
    (b3 : u*z+D=0) (b4 : u*y+x=0) : r=0 := by
  have hu : u≠0 := by
    intro hu
    have hx : x=0 := by grind
    have hD : D=0 := by grind
    grind
  have hc : u*(e*x-s*D)=0 := by grind
  have hc' : e*x-s*D=0 := by grind
  grind

-- The other block then contributes the impossible constant k.
theorem shared_12_final {K : Type} [Field K]
    (h k K0 j l : K) (hk : k≠0) (hh : h*h=1)
    (a1 : j= -h*K0) (a2 : l=0)
    (b : -h*j+k-K0+l=0) : False := by grind

#print axioms equal_norms
#print axioms one_row_support
#print axioms mean_ratio
#print axioms zero_norm_pair
#print axioms column_constraint
#print axioms minor_nonzero

#print axioms opposite_support
#print axioms shared_03
#print axioms shared_12_relation_nonzero
#print axioms shared_12_mean_zero
#print axioms shared_12_final
end AbsentRankOne74
