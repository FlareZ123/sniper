import Std

set_option warningAsError true
set_option autoImplicit false

namespace AffinePrimeFields123

/-- The nonsplit nodal cubic can be parametrized by this real vector. The
full determinant factorization is checked below. -/
def a (t : Rat) : Rat := 1+t*t
def b (t : Rat) : Rat := t*(1+t*t)
def c (t : Rat) : Rat := t*t*t-3*t

theorem nonsplit_nodal_determinant (x y z : Rat) :
    a x*(b y*c z-c y*b z)-b x*(a y*c z-c y*a z)+c x*(a y*b z-b y*a z)
      = 4*(x-y)*(x-z)*(y-z)*(x*y*z-x-y-z) := by
  unfold a b c
  grind

theorem nonsplit_nodal_collinear (x y z : Rat)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z)
    (h : a x*(b y*c z-c y*b z)-b x*(a y*c z-c y*a z)+c x*(a y*b z-b y*a z)=0) :
    x*y*z=x+y+z := by
  rw [nonsplit_nodal_determinant] at h
  have h1 : x*y*z-x-y-z=0 := by grind
  grind

/-- Numerator imaginary part of product (1+i*x)(1+i*y)(1+i*z),
calculated by the elementary pair representation of complex numbers. -/
theorem product_imaginary (x y z : Rat) :
    (1-x*y)*z+(x+y)=x+y+z-x*y*z := by grind

theorem three_line_scalar (a b l m r : Rat) (ha : a≠0) (hb : b≠0)
    (h1 : l*a=r*a) (h2 : m*b=r*b) : l=m := by
  have h3 : l=r := by grind
  have h4 : m=r := by grind
  exact h3.trans h4.symm

/-- Scalar normal-closure order bookkeeping for the elementary abelian
rank-two compositum. The group-theoretic classification remains prose. -/
theorem equal_pair_products (p a b c : Nat) (ha : a=p) (hb : b=p) (hc : c=p) :
    a*b=p^2 ∧ a*c=p^2 ∧ b*c=p^2 := by
  subst a; subst b; subst c
  grind

#print axioms nonsplit_nodal_determinant
#print axioms nonsplit_nodal_collinear
#print axioms product_imaginary
#print axioms three_line_scalar
#print axioms equal_pair_products
end AffinePrimeFields123
