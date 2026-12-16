import Std
namespace FenceSecond37

-- Integrand differences for a neighboring +,- versus -,+ pair.
theorem plusSwap (x y : Int) : (1-y)-(1-x)=x-y := by omega
theorem minusSwap (x y : Int) : x-y=x-y := rfl

-- Increasing the prefix count of a minus strictly decreases the curl;
-- increasing the prefix count of a plus strictly increases it.
theorem rowDifference (x y : Int) :
    (x-y)*((1-x)-(1-y)) = -(x-y)*(x-y) := by grind
theorem columnDifference (x y : Int) :
    (x-y)*(x-y) = x*x-2*x*y+y*y := by grind

-- The beta means cross on the exact rational digital line.
theorem slopeIdentity (p q a b : Int) :
    (a+1)*(p+q-a-b)-(p-a)*(a+b+2) =
      (q+1)*(a+1)-(p+1)*(b+1) := by grind

theorem centerReflection (p q a b : Int) :
    (q+1)*(p-a)-(p+1)*(q-b) =
      -((q+1)*(a+1)-(p+1)*(b+1)) := by grind

theorem reversedPair (u v s t : Int) (hu : v <= u) (hs : s <= t) :
    (u-v)*(s-t) <= 0 := by
  exact Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)

-- Local pair identity for the reversed Chebyshev sum.
theorem pairIdentity (u v s t : Int) :
    2*(u*s+v*t)-(u+v)*(s+t) = (u-v)*(s-t) := by grind

#print axioms plusSwap
#print axioms rowDifference
#print axioms columnDifference
#print axioms slopeIdentity
#print axioms centerReflection
#print axioms reversedPair
#print axioms pairIdentity
end FenceSecond37
