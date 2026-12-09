import Std

/- Scalar identities used in the marginal-root singular-weight argument.
   No claim to formalize the convexity or weak-limit proof. -/
namespace SimplexMarginalRootsAgent18

example (d l x : Rat) :
    4*l*(d+1)*((d+2)*x-l*x*x) + (d+1)*(2*l*x-(d+2))^2
      = (d+1)*(d+2)^2 := by grind

example (a b : Rat) : (4/5 : Rat)*(a/4)+(1/5 : Rat)*(4*a) = a := by grind

example (a u : Rat) (ha : a != 0) : a*(1-u/a) = a-u := by
  grind

example (a b : Rat) : (a+b)^2-a^2-b^2=2*a*b := by grind

end SimplexMarginalRootsAgent18
