import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuinticPrimeFive95
abbrev F := Fin 5

def perm (f : F → F) : Bool :=
  (List.finRange 5).all fun x => (List.finRange 5).all fun y =>
    x == y || f x != f y

def cubic (a b c : F) (x : F) : F := a*x*x*x+b*x*x+c*x

def quartic (a b c d : F) (x : F) : F := a*x*x*x*x+b*x*x*x+c*x*x+d*x

theorem exact_cubic_criterion : ∀ a b c : F,
  perm (cubic a b c) = (b*b == 3*a*c && (a != 0 || c != 0)) := by decide

theorem quartic_coefficient_zero : ∀ a b c d : F,
  perm (quartic a b c d) = (a == 0 && perm (cubic b c d)) := by decide

theorem fifth_power_reduces : ∀ x : F, x*x*x*x*x = x := by decide

-- On the four nonzero field elements a cubic's sum is four times its
-- constant coefficient. This is the finite interpolation identity used
-- by the analytic radical-linear obstruction after translating the root.
theorem nonzero_cubic_sum : ∀ a b c d : F,
  cubic a b c 1+d + (cubic a b c 2+d) +
  (cubic a b c 3+d) + (cubic a b c 4+d) = 4*d := by decide

end QuinticPrimeFive95

#print axioms QuinticPrimeFive95.exact_cubic_criterion
#print axioms QuinticPrimeFive95.quartic_coefficient_zero
#print axioms QuinticPrimeFive95.fifth_power_reduces
#print axioms QuinticPrimeFive95.nonzero_cubic_sum
