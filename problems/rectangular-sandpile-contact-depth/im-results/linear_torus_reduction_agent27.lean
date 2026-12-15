import Lean

/-!
The Laurent-curve contact expression factors after the degree-two torus
isogeny z=S/T, w=-T*S. This polynomial identity is the algebraic core of
the reduction recorded in linear-torus-reduction-agent27.md.
-/

def lineForm (T S : Int) : Int := T * S + S - T + 1
def otherLineForm (T S : Int) : Int := T * S - S + T + 1

theorem contact_factorization (T S : Int) :
    4 * T * S - (T ^ 2 - 1) * (1 - S ^ 2) =
      otherLineForm T S * lineForm T S := by
  unfold otherLineForm lineForm
  ring

theorem simultaneous_sign_swaps_factors (T S : Int) :
    otherLineForm (-T) (-S) = lineForm T S ∧
    lineForm (-T) (-S) = otherLineForm T S := by
  constructor <;> unfold otherLineForm lineForm <;> ring
