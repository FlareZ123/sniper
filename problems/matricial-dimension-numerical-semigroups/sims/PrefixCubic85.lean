import Std

/-- If z is a seventh root of unity and A*z^4+B*z^5=1, then z satisfies
the cubic z^3-B*z-A=0. This is the algebraic core of the degree-40
common-root bound in prefix-slope-elimination-agent24.md. -/
theorem cubic_of_pair {R : Type} [CommRing R] (z A B : R)
    (h7 : z^7 = 1) (h : A*z^4 + B*z^5 = 1) :
    z^3 - B*z - A = 0 := by
  have hmul : z^3 * (A*z^4 + B*z^5) = z^3 :=
    congrArg (fun t : R => z^3*t) h
  have hcalc : A*z^7 + B*z^8 = z^3 := by
    calc
      A*z^7 + B*z^8 = z^3 * (A*z^4 + B*z^5) := by
        simp [mul_add, mul_assoc, mul_comm, mul_left_comm]
      _ = z^3 := hmul
  have h8 : z^8 = z := by
    rw [pow_succ, h7]
    simp
  have hsum : A + B*z = z^3 := by
    calc
      A + B*z = A*z^7 + B*z^8 := by rw [h7, h8]; simp
      _ = z^3 := hcalc
  rw [← hsum]
  simp [sub_eq_add_neg, add_assoc, add_comm, add_left_comm]

/-- The fourth-power map is injective on seventh roots of unity. -/
theorem fourth_power_injective_on_seventh_roots {R : Type} [CommRing R]
    (z w : R) (hz : z^7 = 1) (hw : w^7 = 1) (h4 : z^4 = w^4) : z = w := by
  have hz8 : z^8 = z := by
    calc
      z^8 = z^7*z := by rw [pow_succ]
      _ = 1*z := by rw [hz]
      _ = z := by simp
  have hw8 : w^8 = w := by
    calc
      w^8 = w^7*w := by rw [pow_succ]
      _ = 1*w := by rw [hw]
      _ = w := by simp
  calc
    z = z^8 := hz8.symm
    _ = w^8 := by rw [← pow_two, ← pow_two, h4]
    _ = w := hw8

#print axioms cubic_of_pair
#print axioms fourth_power_injective_on_seventh_roots
