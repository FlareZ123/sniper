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


def zParam (t : Rat) : Rat := (t - 1) / (t * (t + 1))
def wParam (t : Rat) : Rat := -(t * (t - 1)) / (t + 1)

/-- The rational normalization parametrization lies on the contact curve. -/
theorem param_contact (t : Rat) (ht : t ≠ 0) (hp : t + 1 ≠ 0)
    (hm : t - 1 ≠ 0) :
    contactQ (zParam t) (wParam t) = 0 := by
  have hz : zParam t ≠ 0 := by
    unfold zParam
    exact div_ne_zero (sub_ne_zero.mpr hm) (mul_ne_zero ht hp)
  have hw : wParam t ≠ 0 := by
    unfold wParam
    apply div_ne_zero
    · exact neg_ne_zero.mpr (mul_ne_zero ht hm)
    · exact hp
  unfold contactQ zParam wParam
  field_simp [ht, hp, hm]
  ring

/-- The trace parameter is a quartic rational function of the normalization
    coordinate, so its inverse fibers have degree at most four. -/
theorem param_lambda (t : Rat) (ht : t ≠ 0) (hp : t + 1 ≠ 0)
    (hm : t - 1 ≠ 0) :
    2 - zParam t - (zParam t)⁻¹ =
      -((t ^ 2 + 1) ^ 2) / (t * (t ^ 2 - 1)) := by
  have hz : zParam t ≠ 0 := by
    unfold zParam
    exact div_ne_zero (sub_ne_zero.mpr hm) (mul_ne_zero ht hp)
  have htm1 : t ^ 2 - 1 ≠ 0 := by
    intro h
    have hfactor : (t - 1) * (t + 1) = 0 := by
      calc
        (t - 1) * (t + 1) = t ^ 2 - 1 := by ring
        _ = 0 := h
    rcases mul_eq_zero.mp hfactor with h | h
    · exact hm h
    · exact hp h
  unfold zParam
  field_simp [ht, hp, hm, htm1]
  ring


theorem param_quartic (t : Rat) (ht : t ≠ 0) (hp : t + 1 ≠ 0)
    (hm : t - 1 ≠ 0) :
    (2 - zParam t - (zParam t)⁻¹) * t * (t ^ 2 - 1) +
      (t ^ 2 + 1) ^ 2 = 0 := by
  rw [param_lambda t ht hp hm]
  field_simp
  ring


/-- The quartic trace relation is quadratic in u=t-t^{-1}. -/
theorem param_u_quadratic (t : Rat) (ht : t ≠ 0) (hp : t + 1 ≠ 0)
    (hm : t - 1 ≠ 0) :
    (t - t⁻¹) ^ 2 +
      (2 - zParam t - (zParam t)⁻¹) * (t - t⁻¹) + 4 = 0 := by
  have htm1 : t ^ 2 - 1 ≠ 0 := by
    intro h
    have hfactor : (t - 1) * (t + 1) = 0 := by
      calc
        (t - 1) * (t + 1) = t ^ 2 - 1 := by ring
        _ = 0 := h
    rcases mul_eq_zero.mp hfactor with h | h
    · exact hm h
    · exact hp h
  rw [param_lambda t ht hp hm]
  field_simp [ht, htm1]
  ring
