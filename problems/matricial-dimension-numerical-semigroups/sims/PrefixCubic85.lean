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

#print axioms cubic_of_pair
