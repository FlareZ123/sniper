import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace CommonWalsh74

-- Own G1 pair equations, with Q(a)=1/2 and Q(x)=0.
theorem own_pair {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (q da dx : K) (hq : 2*q=1)
    (hplus : q+2*da-2*dx=1) (hminus : q-2*da-2*dx=1) :
    da=0 ∧ 4*dx= -1 := by
  have hi := Field.mul_inv_cancel h2
  grind

-- Solving the three Walsh pair-sum equations for the squares.
theorem square_solve {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (g0 g1 g2 g3 q1 q2 q3 : K)
    (h1 : q1=g0+g1-g2-g3) (h2' : q2=g0+g2-g1-g3)
    (h3 : q3=g0+g3-g1-g2) :
    2*(g1-g0)= -(q2+q3) ∧
    2*(g2-g0)= -(q1+q3) ∧
    2*(g3-g0)= -(q1+q2) := by grind

-- Determinant of the 3 x 3 scaled D-evaluation matrix.
theorem det_formula {K : Type} [Field K] (a b c x y z : K) :
    1- (c-a)*x*(b-a)*x
      -(b-c)*z*((a-c)*z-(c-a)*x*(a-b)*y)
      +(c-b)*y*((a-c)*z*(b-a)*x-(a-b)*y)
    =1-(a-b)*(a-c)*x*x-(b-a)*(b-c)*y*y-(c-a)*(c-b)*z*z := by grind

-- M times its r-column is exactly that column.
theorem det_eigenvector {K : Type} [Field K] (a b c x y z : K) :
    x+(b-c)*z*y+(c-b)*y*z=x ∧
    (a-c)*z*x+y+(c-a)*x*z=y ∧
    (a-b)*y*x+(b-a)*x*y+z=z := by grind

-- Relations contracted with the two relevant mean slices.
theorem coupled_relation {K : Type} [Field K] (x y j b : K)
    (hj : j ≠ 0) (h1 : x*j+y*b=0) (h2 : y*j+x*b=0) :
    x*x=y*y := by
  have hi := Field.mul_inv_cancel hj
  have hh : (x*x-y*y)*j=0 := by grind
  grind

-- All three means distinct: Lagrange weights sum to zero (cleared denominators).
theorem lagrange {K : Type} [Field K] (a b c : K) :
    (b-c)+(c-a)+(a-b)=0 ∧
    a*(b-c)+b*(c-a)+c*(a-b)=0 := by grind

-- The three row equations for signed r-evaluations force this affine relation.
theorem signed_sum {K : Type} [Field K] (a b c x y z : K)
    (hab : a ≠ b)
    (ha : (a-b)*y+(a-c)*z= -1)
    (hb : (b-a)*x+(b-c)*z= -1) :
    x+y+z=0 := by
  have hi := Field.mul_inv_cancel (show a-b ≠ 0 by grind)
  have hh : (a-b)*(x+y+z)=0 := by grind
  grind

-- Once the signs have column product -1, the normalized mode slope is r.
theorem signed_slope {K : Type} [Field K] (a b c x y z e l : K)
    (hs : x+y+z=0) (he : e*e=1) (hl : x=e*l)
    (ha : (a-b)*y+(a-c)*z= -1) :
    -e*(b-c)*z-e=(b-a)*l := by grind

-- Two missing mean couplings force the two lower coefficients to vanish.
theorem zero_edges {K : Type} [Field K] (b c v w : K)
    (hbc : b ≠ c) (h1 : v+b*w=0) (h2 : v+c*w=0) :
    v=0 ∧ w=0 := by
  have hi := Field.mul_inv_cancel (show b-c ≠ 0 by grind)
  have hh : (b-c)*w=0 := by grind
  grind

-- Three distinct roots are impossible for a quadratic with nonzero constant.
theorem quadratic_roots {K : Type} [Field K] (x y z p q c : K)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hc : c ≠ 0)
    (hx : p*x+q*x*x+c=0) (hy : p*y+q*y*y+c=0)
    (hz : p*z+q*z*z+c=0) : False := by
  have ixy := Field.mul_inv_cancel (show x-y ≠ 0 by grind)
  have ixz := Field.mul_inv_cancel (show x-z ≠ 0 by grind)
  have iyz := Field.mul_inv_cancel (show y-z ≠ 0 by grind)
  have h1 : (x-y)*(p+q*(x+y))=0 := by grind
  have h2 : (x-z)*(p+q*(x+z))=0 := by grind
  have hp : p+q*(x+y)=0 := by grind
  have hp' : p+q*(x+z)=0 := by grind
  have hq : (y-z)*q=0 := by grind
  grind

-- The signed row triple equation cannot hold with positive sign.
theorem final_sign {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (s e : K) (he : e*e=1) (h : e*(4*s-2)=4*s-1) :
    e= -1 ∧ 8*s=3 := by
  have hfactor : (e-1)*(e+1)=0 := by grind
  have hm : e=1 ∨ e= -1 := by grind
  rcases hm with he' | he' <;> grind

-- Distinct cube roots of a common value have product that value.
theorem cube_product {K : Type} [Field K] (a b c : K)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hb : a*a*a=b*b*b) (hc : a*a*a=c*c*c) :
    a*b*c=a*a*a := by
  have iab := Field.mul_inv_cancel (show a-b ≠ 0 by grind)
  have iac := Field.mul_inv_cancel (show a-c ≠ 0 by grind)
  have ibc := Field.mul_inv_cancel (show b-c ≠ 0 by grind)
  have h1 : (a-b)*(a*a+a*b+b*b)=0 := by grind
  have h2 : (a-c)*(a*a+a*c+c*c)=0 := by grind
  have h3 : a*a+a*b+b*b=0 := by grind
  have h4 : a*a+a*c+c*c=0 := by grind
  have h5 : (b-c)*(a+b+c)=0 := by grind
  have h6 : a+b+c=0 := by grind
  grind

#print axioms own_pair
#print axioms square_solve
#print axioms det_formula
#print axioms det_eigenvector
#print axioms coupled_relation
#print axioms lagrange
#print axioms signed_sum
#print axioms signed_slope
#print axioms zero_edges
#print axioms quadratic_roots
#print axioms final_sign
#print axioms cube_product
end CommonWalsh74
