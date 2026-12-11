import Std
namespace NBGraphon2

-- The first-order dependence on the neighbor reciprocal degree cancels.
theorem conductance_numerator (a b : Rat) :
    (1-a-b)-b-(1+a)*(1-a-b)^2 =
      -(a+b)*(a*a+a*b-a+b) := by grind

-- Exact scalar resolvent and its even/odd parts, with denominators cleared.
theorem resolvent_numerator (t : Rat) :
    (1+t)*(1-t)+t*t=1 := by grind

theorem odd_resolvent_numerator (t : Rat) :
    t*t*(1+t)-t*t*(1-t)=2*t^3 := by grind

theorem even_resolvent_numerator (t : Rat) :
    t*t*(1+t)+t*t*(1-t)=2*t*t := by grind

-- Orthogonal centering is an exact weighted sum-of-squares identity.
theorem weighted_zero_mean (w1 w2 x y b : Rat)
    (h : w1*x+w2*y=0) :
    w1*(x-b)^2+w2*(y-b)^2 =
      w1*x*x+w2*y*y+(w1+w2)*b*b := by grind

theorem two_value_variance (r s x y b : Rat)
    (h : (r+s)*b=r*x+s*y) :
    (r+s)*(r*(x-b)^2+s*(y-b)^2)=r*s*(x-y)^2 := by grind

-- Cleared factors in the exact two-block graphon examples.
theorem full_support_example (t : Rat) :
    t^4*(1-t*t)=t^4*(1+t)*(1-t) := by grind

theorem bipartite_example (t : Rat) :
    4*t^6*(1-t*t)=4*t^6*(1-t)*(1+t) := by grind

#print axioms conductance_numerator
#print axioms resolvent_numerator
#print axioms odd_resolvent_numerator
#print axioms even_resolvent_numerator
#print axioms weighted_zero_mean
#print axioms two_value_variance
#print axioms full_support_example
#print axioms bipartite_example
end NBGraphon2
