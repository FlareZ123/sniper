import Lean

/-- Encode the two signs in each pair using a common sign and a fixed
relative-sign branch. The first coordinate recovers the common sign. -/
def pairLift {k : Nat} (tau sigma : Fin k → Bool) : Fin k → Bool × Bool :=
  fun i => (sigma i, Bool.xor (tau i) (sigma i))

/-- Different choices of the common signs give different original
pair-sign assignments. This is the injectivity needed for the 2^k count. -/
theorem pairLift_injective {k : Nat} (tau : Fin k → Bool) :
    Function.Injective (pairLift tau) := by
  intro sigma sigma' h
  funext i
  exact congrArg Prod.fst (congrFun h i)
