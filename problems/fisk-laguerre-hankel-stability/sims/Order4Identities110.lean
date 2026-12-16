import Std
namespace Order4Identities110
set_option maxHeartbeats 0
-- Denominator-cleared two-step continued-fraction error identity.
theorem mobius_difference (a b c u e : Int) :
  a*(u+e)*(b+c*u)-a*u*(b+c*(u+e)) = a*b*e := by grind
-- The coefficient of the Wronskian after rotating the constant and x columns.
theorem wronskian_bottom (A x u1 u2 u3 : Int) :
  u2*(-A*(3*u2+x*u3))-u3*(2-A*(2*u1+x*u2)) =
  2*(A*u1-1)*u3-3*A*u2^2 := by grind
-- Substitute A*u'=-w', A*u''=-w'', A*u'''=-w'''.
theorem schwarzian_reduction (A w1 w2 w3 : Int) :
  2*(-w1-1)*(-w3)*A-3*A*(-w2)^2 = A*(2*(1+w1)*w3-3*w2^2) := by grind
-- The pairwise terms of S2*S4-S3^2, after clearing denominators.
theorem pair_identity (x a b : Int) :
  a*b*((x+a)^2+(x+b)^2-2*(x+a)*(x+b)) = a*b*(a-b)^2 := by grind
-- Euclidean norm identity used by the independent dyadic disk checker.
theorem product_norm (a b c d : Int) :
  (a*c-b*d)^2+(a*d+b*c)^2 = (a^2+b^2)*(c^2+d^2) := by grind
-- Exact residual of an approximate reciprocal center (u,v) in scaled units.
theorem reciprocal_residual (a b u v S : Int) :
  ((a^2+b^2)*u-a*S^2)^2+((a^2+b^2)*v+b*S^2)^2 =
  (a^2+b^2)*((a*u-b*v-S^2)^2+(a*v+b*u)^2) := by grind
#print axioms mobius_difference
#print axioms wronskian_bottom
#print axioms schwarzian_reduction
#print axioms pair_identity
#print axioms product_norm
#print axioms reciprocal_residual
end Order4Identities110
