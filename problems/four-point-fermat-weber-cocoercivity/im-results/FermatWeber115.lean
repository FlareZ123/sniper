import Std

namespace FermatWeber115
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

section Ring
variable {F : Type} [CommRing F]

-- Complementary weights alpha + beta = 1/2, in each coordinate.
theorem complement_sum (a b c d : F) (h : a+b+c+d=1) :
    (1-2*a)+(1-2*b)+(1-2*c)+(1-2*d)=2 := by grind

theorem complementary_moments (a b c d x y z u : F)
    (h : a*x+b*y+c*z+d*u=0) :
    (1-2*a)*x+(1-2*b)*y+(1-2*c)*z+(1-2*d)*u=x+y+z+u := by grind

-- The scaled Hilbert-space averaging identity; N_i are squared norms,
-- C is the cross inner product, and Q_i are the shift inner products.
theorem averaging_identity (N1 N2 C Q1 Q2 : F) :
    2*(N1-Q1)+2*(N2-Q2)-(N1+2*C+N2-2*(Q1+Q2))=N1+N2-2*C := by grind

-- Uniform row sums in a symmetric zero-diagonal four-by-four matrix force
-- equality of opposite entries. No spectral assumption is needed.
theorem opposite_entries (a b c d e f rho : F)
    (h1 : a+b+c=rho) (h2 : a+d+e=rho)
    (h3 : b+d+f=rho) (h4 : c+e+f=rho) :
    2*(a-f)=0 ∧ 2*(b-e)=0 ∧ 2*(c-d)=0 := by grind

-- Scaling the endpoint equation by the product of the four distances.
-- z_i are reciprocals of d_i. The sign of this expression is exactly
-- the sign of the desired endpoint inequality.
theorem endpoint_clearing (a b c d1 d2 d3 d4 z1 z2 z3 z4 : F)
    (h1 : d1*z1=1) (h2 : d2*z2=1) (h3 : d3*z3=1) (h4 : d4*z4=1) :
    d1*d2*d3*d4*(a*(z1*z2+z3*z4-2)+b*(z1*z3+z2*z4-2)+c*(z1*z4+z2*z3-2)) =
      a*(d1*d2+d3*d4-2*d1*d2*d3*d4)+b*(d1*d3+d2*d4-2*d1*d2*d3*d4)+
      c*(d1*d4+d2*d3-2*d1*d2*d3*d4) := by grind

-- Sign flip across a 2+2 cut: the change in the Gram quadratic form
-- depends only on the four cross entries.
theorem cut_flip (k1 k2 k3 k4 a b c x y z w : F) :
    (k1*x^2+k2*y^2+k3*z^2+k4*w^2-2*(a*(x*y+z*w)-b*(x*z+y*w)-c*(x*w+y*z))) -
    (k1*x^2+k2*y^2+k3*z^2+k4*w^2-2*(a*(x*y+z*w)+b*(x*z+y*w)+c*(x*w+y*z))) =
      4*(b*(x*z+y*w)+c*(x*w+y*z)) := by grind

-- With a=-A and both within-pair lengths equal, summing the kernel equations
-- gives the two displayed block relations. Their product removes the weights.
theorem equal_pair_kernel (u v A rho X Y : F)
    (h : u+v=2) (h1 : (u+A)*X=(rho+A)*Y)
    (h2 : (v+A)*Y=(rho+A)*X) :
    (rho^2-u*v-2*A*(1-rho))*X*Y=0 := by grind

theorem equal_pair_gap (A rho s : F) :
    -A*(2-2*s^2)+(rho+A)*(2*s-2*s^2)=2*(1-s)*(rho*s-A) := by grind

theorem refined_chord_difference (r D L : F) :
    2*(1-L)*(L+1-r^2)-2*(1-D)*(D+1-r^2)=2*(D-L)*(D+L-r^2) := by grind

theorem refined_budget_identity (r mu : F) :
    (4-r^2)*2*mu*(mu-r)-2*r*mu*(2-r*mu-r^2)=2*mu*(2*mu-3*r+r^3)*2 := by grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

private theorem sq (x : F) : 0 ≤ x^2 := OrderedRing.sq_nonneg

theorem midpoint_firm (N1 N2 C Q1 Q2 : F)
    (h1 : N1 ≤ Q1) (h2 : N2 ≤ Q2) (h3 : 0 ≤ N1+N2-2*C) :
    N1+2*C+N2 ≤ 2*(Q1+Q2) := by grind

-- Pair product bound: p=d1*d2, q=d3*d4, and trace(d_i^2)=4.
theorem bracket_nonneg (p q : F) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h : p+q ≤ 2) : 0 ≤ p+q-2*p*q := by
  have h1 := sq (p-q)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ p+q by grind) (show 0 ≤ 2-p-q by grind)
  grind

theorem distance_trace (d1 d2 d3 d4 : F)
    (h : d1^2+d2^2+d3^2+d4^2=4) : d1*d2+d3*d4 ≤ 2 := by
  have h1 := sq (d1-d2)
  have h2 := sq (d3-d4)
  grind

theorem signed_matching_smallest (A b c C B M : F)
    (_hA : 0 ≤ A) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hC : 0 ≤ C) (hB : C ≤ B) (hM : C ≤ M)
    (hρ : 0 ≤ b+c-A) : 0 ≤ -A*C+b*B+c*M := by
  have h1 := OrderedRing.mul_nonneg hρ hC
  have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ B-C by grind)
  have h3 := OrderedRing.mul_nonneg hc (show 0 ≤ M-C by grind)
  grind

theorem equal_pair_sign (A rho s : F) (hA : 0 ≤ A)
    (hr0 : 0 ≤ rho) (hr1 : rho ≤ 1) (hs0 : 0 ≤ s) (hs1 : s ≤ 1)
    (hdet : rho^2=s^2+2*A*(1-rho)) (hbound : A ≤ s^2) :
    0 ≤ -A*(2-2*s^2)+(rho+A)*(2*s-2*s^2) := by
  have h1 := OrderedRing.mul_nonneg hA (show 0 ≤ 1-rho by grind)
  have h2 : s ≤ rho := by
    by_cases hle : s ≤ rho
    · exact hle
    · exfalso
      have h3 := OrderedRing.mul_pos (show 0 < s-rho by grind) (show 0 < s+rho by grind)
      grind
  have h3 := OrderedRing.mul_nonneg hs0 (show 0 ≤ rho-s by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 ≤ 1-s by grind) (show 0 ≤ rho*s-A by grind)
  grind

-- Refined chord upper bound in the regime D >= 1-r*mu >= r^2/2.
theorem refined_chord (r mu D : F) (h : 1-r*mu ≤ D)
    (hl : r^2 ≤ 2*(1-r*mu)) :
    2*(1-D)*(D+1-r^2) ≤ 2*r*mu*(2-r*mu-r^2) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ D-(1-r*mu) by grind)
    (show 0 ≤ D+(1-r*mu)-r^2 by grind)
  grind

theorem refined_budget (r mu : F) (hm : 0 ≤ mu)
    (h : 3*r-r^3 ≤ 2*mu) :
    2*r*mu*(2-r*mu-r^2) ≤ (4-r^2)*2*mu*(mu-r) := by
  have h1 := OrderedRing.mul_nonneg hm (show 0 ≤ 2*mu-3*r+r^3 by grind)
  grind

-- Simpler improved chord bound, with no restriction on the lower endpoint D.
theorem intermediate_chord (r mu D : F) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (_hm : 0 ≤ mu) (_hD : D ≤ 1) (hL : 1-r*mu ≤ D) :
    2*(1-D)*(D+1-r^2) ≤ 2*r*mu*(2-r^2) := by
  have h1 := OrderedRing.mul_nonneg hr0 (show 0 ≤ 1-r by grind)
  have h2 := sq (1-D)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ r*mu-(1-D) by grind) (show 0 ≤ 2-r^2 by grind)
  grind

theorem intermediate_budget (r mu : F) (hm : 0 ≤ mu)
    (h : r*(6-2*r^2) ≤ mu*(4-r^2)) :
    2*r*mu*(2-r^2) ≤ (4-r^2)*2*mu*(mu-r) := by
  have h1 := OrderedRing.mul_nonneg hm (show 0 ≤ mu*(4-r^2)-r*(6-2*r^2) by grind)
  grind

end Ordered
end FermatWeber115

#print axioms FermatWeber115.complement_sum
#print axioms FermatWeber115.complementary_moments
#print axioms FermatWeber115.averaging_identity
#print axioms FermatWeber115.opposite_entries
#print axioms FermatWeber115.endpoint_clearing
#print axioms FermatWeber115.cut_flip
#print axioms FermatWeber115.equal_pair_kernel
#print axioms FermatWeber115.equal_pair_gap
#print axioms FermatWeber115.refined_chord_difference
#print axioms FermatWeber115.refined_budget_identity
#print axioms FermatWeber115.midpoint_firm
#print axioms FermatWeber115.bracket_nonneg
#print axioms FermatWeber115.distance_trace
#print axioms FermatWeber115.signed_matching_smallest
#print axioms FermatWeber115.equal_pair_sign
#print axioms FermatWeber115.refined_chord
#print axioms FermatWeber115.refined_budget
#print axioms FermatWeber115.intermediate_chord
#print axioms FermatWeber115.intermediate_budget
