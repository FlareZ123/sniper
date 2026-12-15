import Std

/-! Algebraic components of the finite-N moment natural-boundary and fast
evaluation theorems. Analytic continuation, positivity and complexity
bounds are established in the accompanying manuscript, not formalized here. -/
namespace FringeFinite93
open Lean.Grind

section Ring
variable {R : Type u} [CommRing R]

theorem normalized_cassini (u w r : R) :
    (u-w*r)^2-(u-w)*(u-w*r^2)=u*w*(1-r)^2 := by grind

theorem ratio_cross (u w t s r : R) :
    (u-w*r*t)*(u-w*s)-(u-w*r*s)*(u-w*t)=u*w*(1-r)*(t-s) := by grind

theorem residue_common_factor (b c d x y : R) :
    (1+b)*(c+x)*(1-y)+(1+d)*(b+1)*(1-x)=
      (1+b)*((c+x)*(1-y)+(1+d)*(1-x)) := by grind

theorem residue_quadratic (z w B E C D : R) (h : z*w=1) :
    (B*w+C*w^2)*(1-D*z^2)+(1+E*z)*(1-C*w^2)=
      1-C*D+(B-E*C)*w+(E-B*D)*z := by
  have hw : w*z=1 := by grind
  have h2 : z^2*w^2=1 := by
    calc
      z^2*w^2=(z*w)^2 := by grind
      _=1 := by rw [h]; grind
  have h3 : w*z^2=z := by
    calc
      w*z^2=(w*z)*z := by grind
      _=z := by rw [hw]; grind
  have h4 : z*w^2=w := by
    calc
      z*w^2=(z*w)*w := by grind
      _=w := by rw [h]; grind
  grind (splits := 0)

theorem weighted_geometric_step (A B S start x y : R)
    (h : (B-A)*S=start-x*B*y) :
    (B-A)*(S+x*y)=start-A*x*y := by grind

theorem power_product_differential (a0 a1 b0 b1 e f t : R) :
    e*a1*(b0+b1*t)+f*b1*(a0+a1*t)=
      e*a1*b0+f*b1*a0+(e+f)*a1*b1*t := by grind

theorem coefficient_recurrence (c0 c1 c2 d0 d1 j prev cur nxt : R)
    (h : c0*(j+1)*nxt+c1*j*cur+c2*(j-1)*prev=d0*cur+d1*prev) :
    c0*(j+1)*nxt=(d0-c1*j)*cur+(d1-c2*(j-1))*prev := by grind

theorem linear_quotient_step (a b x y prev cur : R)
    (h : x-y=a*cur+b*prev) :
    a*cur=x-y-b*prev := by grind

end Ring

#print axioms normalized_cassini
#print axioms ratio_cross
#print axioms residue_common_factor
#print axioms residue_quadratic
#print axioms weighted_geometric_step
#print axioms power_product_differential
#print axioms coefficient_recurrence
#print axioms linear_quotient_step
end FringeFinite93
