import Lean

/-!
The Laurent-curve contact expression factors after the translated degree-two
torus isogeny z=S/T, w=-T*S. This polynomial identity is the algebraic core of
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



def lineFormQ (T S : Rat) : Rat := T * S + S - T + 1
def otherLineFormQ (T S : Rat) : Rat := T * S - S + T + 1
def contactQ (z w : Rat) : Rat := 4 - z - z⁻¹ - w - w⁻¹

/-- Exact rational identity for the degree-two torus isogeny. -/
theorem contact_isogeny_Q (T S : Rat) (hT : T ≠ 0) (hS : S ≠ 0) :
    T * S * contactQ (S / T) (-T * S) =
      otherLineFormQ T S * lineFormQ T S := by
  have hTS : T * S ≠ 0 := mul_ne_zero hT hS
  have hW : -T * S ≠ 0 := neg_ne_zero.mpr hTS
  unfold contactQ otherLineFormQ lineFormQ
  field_simp [hT, hS, hTS, hW]
  ring

/-- The line-distance expression is equivalent to a Fermat-quotient
    difference after clearing the unit denominator. -/
theorem fermat_quotient_identity (T : Rat) (n : Nat) (h : T + 1 ≠ 0) :
    ((T - 1) / (T + 1)) ^ n - 1 =
      ((T - 1) ^ n - (T + 1) ^ n) / (T + 1) ^ n := by
  field_simp
  ring
