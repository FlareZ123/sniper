import Std

namespace ConnectedSparse112
variable {A : Type} [Lean.Grind.CommRing A]

theorem subdivision_fiber_difference (l : A) :
    (l-1)*(2*l-1) - (l-1)*(l-1) = l*(l-1) := by grind

theorem cycle_identity (l t u : A) :
    2*(l-1)*u*(l*t-(l-1)*u) + (l-1)*u*u*(l-2) =
      l*(l-1)*u*(2*t-u) := by grind

theorem consecutive_cycle_factor (l : A) (n : Nat) :
    (2*l^(n+1)-(l-1)^(n+1))-l*(2*l^n-(l-1)^n) = (l-1)^n := by
  rw [Lean.Grind.Semiring.pow_succ, Lean.Grind.Semiring.pow_succ]
  grind

#print axioms subdivision_fiber_difference
#print axioms cycle_identity
#print axioms consecutive_cycle_factor
end ConnectedSparse112
