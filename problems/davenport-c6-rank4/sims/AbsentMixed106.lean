import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace AbsentMixed106

private theorem cancelRight {K : Type} [Field K] (x y : K) (hy : y ≠ 0) (h : x*y=0) : x=0 := by
  have i := Field.mul_inv_cancel hy
  grind

-- The two cross scalar constraints force the difference of the squares.
theorem planar_square_difference {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (u v w z e : K) (hu : u ≠ 0) (hv : v ≠ 0) (hw : w ≠ 0) (hz : z ≠ 0)
    (h1 : 2*e*(u*u*(1-w*w)-v*v*(1-z*z)) = u*v*w*z)
    (h2' : 2*e*(w*w*(1-u*u)-z*z*(1-v*v)) = u*v*w*z) :
    e ≠ 0 ∧ u*u-v*v=w*w-z*z := by
  have he : e ≠ 0 := by grind
  have h : 2*e*((u*u-v*v)-(w*w-z*z))=0 := by grind
  grind

theorem planar_odd_block {K : Type} [Field K]
    (u v w z e x y : K) (hu : u ≠ 0) (hv : v ≠ 0) (hw : w ≠ 0) (hz : z ≠ 0)
    (h1 : 2*e*(u*u*(1-w*w)-v*v*(1-z*z))=u*v*w*z)
    (h3 : (1-z*z-u*u)*x=0) (h4 : (1-v*v-w*w)*y=0)
    (h5 : u*z*x+v*w*y=0) : x=0 ∧ y=0 := by
  by_cases hx : x=0
  · grind
  · have hy : y≠0 := by grind
    have hA : u*u+z*z=1 := by grind
    have hB : v*v+w*w=1 := by grind
    have hh : u*u*(1-w*w)-v*v*(1-z*z)=0 := by grind
    grind

theorem collinear_means {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (b c : K) (h1 : b*b+c*c=1) (h3 : 2*b*c=1) (h4 : b*(1+c*c)=1) : False := by
  have hsq : (b-c)*(b-c)=0 := by grind
  have hbc : b=c := by grind
  have hb : 2*b*b=1 := by grind
  have h3b : 3*b=2 := by grind
  have hsq' : (3*b)*(3*b)=4 := by grind
  grind

-- Mixed cross normal form: write a,b for the two scalar factors
-- ((l^2-1)u^2+n^2-l^2), ((l^2-1)v^2+m^2-l^2).
theorem mixed_difference {K : Type} [Field K]
    (u v m n l P Q T k a b : K)
    (hu : u≠0) (hv : v≠0) (hl : l≠0)
    (ha : a=(l*l-1)*u*u+n*n-l*l)
    (hb : b=(l*l-1)*v*v+m*m-l*l)
    (hp : a*P=0) (hq : b*Q=0)
    (hmean : l*(m*u*(u*u-1)*P+n*v*(v*v-1)*Q+u*v*(v*v-u*u)*T)=u*v*k)
    (hrow : u*v*(m*m-n*n)*T+m*u*(n*n-1)*P+n*v*(m*m-1)*Q=0) :
    l*(b-a)*T=(l*l-1)*k := by
  have h : u*v*(l*(b-a)*T-(l*l-1)*k)=0 := by grind
  grind

theorem mixed_support {K : Type} [Field K]
    (u v m n l P Q T k a b : K)
    (hl : l≠0) (hk : k≠0)
    (ha : a=(l*l-1)*u*u+n*n-l*l)
    (hb : b=(l*l-1)*v*v+m*m-l*l)
    (hp : a*P=0) (hq : b*Q=0)
    (h1 : l*(b-a)*T=(l*l-1)*k)
    (h2 : (v*v*a-u*u*b)*T=(m*n-l)*k) :
    (P≠0 → n*(l*m-n)=0) ∧ (Q≠0 → m*(l*n-m)=0) ∧
    (P≠0 → Q≠0 → l*l=1 ∧ m*m=1 ∧ n*n=1 ∧ m*n=l) := by
  constructor
  · intro hn
    have hz : a=0 := by grind
    have hh : k*n*(l*m-n)=0 := by grind
    grind
  constructor
  · intro hn
    have hz : b=0 := by grind
    have hh : k*m*(l*n-m)=0 := by grind
    grind
  · intro hP hQ
    have hza : a=0 := by grind
    have hzb : b=0 := by grind
    have hL : l*l=1 := by grind
    grind

-- Non-special branch, after scaling by the nonzero T and b-coordinate.
-- These five symmetry equations force the three coordinates of a.
theorem nonspecial_alpha {K : Type} [Field K] (h2 : (2:K) ≠ 0)
    (u v l m s a0 a1 a2 g0 : K)
    (hu : u≠0) (hv : v≠0) (hl : l≠0) (hs : s≠0) (hs1 : s+1≠0)
    (h1 : s*(a1-v*a0)=0)
    (h3 : u*v*a2=(s+v*v)*a1+m*(s+1))
    (h4 : -s*u*a0-l*m*(s+1)*g0+u*v*a1-u*u*a2=0)
    (h5 : l*v*(s+1)*g0= -u*(s-1)) :
    s*v*a0= -m ∧ s*a1= -m ∧ u*v*s*a2=m*(s*s-v*v) := by
  have ha1 : a1=v*a0 := by grind
  have h : 2*u*(s*v*a0+m)=0 := by grind
  have ha0 : s*v*a0= -m := by grind
  constructor
  · exact ha0
  constructor
  · grind
  · grind

-- A factor in the reduced symmetry equation is inconsistent with k/T != 0.
theorem nonspecial_factor {K : Type} [Field K]
    (s U V L M : K) (hs : s≠0) (hL : L≠0)
    (hmean : L*(V-1)-U≠0)
    (hm : L*M=L-(L-1)*U)
    (hrel : s*(s+V-U)=M*(s+1))
    (hfac : (s*s-M)*(L*(s+1)*(s+1)+U*((3-L)*s+1-L))=0) :
    L*(s+1)*(s+1)+U*((3-L)*s+1-L)=0 := by
  have hnot : s*s-M≠0 := by
    intro h
    have hV : V=U+M := by grind
    grind
  grind

-- First D2-factor branch: the two quadratic equations eliminate L.
theorem nonspecial_case_one {K : Type} [Field K]
    (s U L : K) (hs : s≠0) (hU : U≠0) (hL : L≠0) (hs1 : s+1≠0)
    (h1 : L*(s-1)*(s+1)*(s+1)+U*(L-s-1)=0)
    (h2 : L*(s+1)*(s+1)+U*((3-L)*s+1-L)=0) :
    L*s=3*s-1 ∧ s-1≠0 ∧ (s-1)*U=(3*s-1)*(s+1)*(s+1) := by
  have h : U*s*((3-L)*s-1)=0 := by grind
  have hL' : L*s=3*s-1 := by grind
  have hu : (s-1)*U=(3*s-1)*(s+1)*(s+1) := by grind
  have hs0 : s-1≠0 := by
    intro h0
    have h' : (3*s-1)*(s+1)*(s+1)=0 := by grind
    have h3 : 3*s-1≠0 := by grind
    exact h3 (cancelRight _ _ hs1 (cancelRight _ _ hs1 h'))
  exact ⟨hL',hs0,hu⟩

-- Second D2-factor branch: the denominator s+3 cannot vanish.
theorem nonspecial_case_two {K : Type} [Field K] (h2 : (2:K)≠0)
    (s U L : K) (hs : s≠0) (hL : L≠0) (hs1 : s+1≠0)
    (ha : L*(s+1)*(s+1)=(s-1)*(s-1))
    (hb : L*(s+1)*(s+1)+U*((3-L)*s+1-L)=0) :
    s-1≠0 ∧ s+3≠0 ∧ 2*s*(s+3)*U= -(s-1)*(s-1)*(s+1) := by
  have hs0 : s-1≠0 := by
    intro hz
    have hzero : L*(s+1)*(s+1)=0 := by grind
    exact hL (cancelRight _ _ hs1 (cancelRight _ _ hs1 hzero))
  have hu : 2*s*(s+3)*U= -(s-1)*(s-1)*(s+1) := by grind
  have hs3 : s+3≠0 := by grind
  exact ⟨hs0,hs3,hu⟩

#print axioms planar_square_difference
#print axioms planar_odd_block
#print axioms collinear_means
#print axioms mixed_difference
#print axioms mixed_support
#print axioms nonspecial_alpha
#print axioms nonspecial_factor
#print axioms nonspecial_case_one
#print axioms nonspecial_case_two
end AbsentMixed106
