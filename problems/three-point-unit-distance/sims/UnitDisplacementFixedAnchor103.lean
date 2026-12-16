import Std

/-- At a finite fixed point of a unit-sphere automorphism, the
unit-displacement factor cannot vanish. This is the scalar specialization
of Agent 71's projective factorization. -/
theorem fixed_point_not_unit_displacement
    (x0 x1 x2 x3 : Rat)
    (hQ : x1^2 + x2^2 + x3^2 = x0^2)
    (h0 : Not (x0 = 0)) :
    Not (x0*x0 - 2*(x1*x1+x2*x2+x3*x3) = 0) := by
  intro h
  have hsum : x1*x1 + x2*x2 + x3*x3 = x0*x0 := by
    simpa [Rat.pow_succ] using hQ
  rw [hsum] at h
  have h2 : (2 : Rat) = (1 : Rat) + 1 := by
    calc
      (2 : Rat) = ((2 : Nat) : Rat) := by rfl
      _ = ((1+1 : Nat) : Rat) := by rfl
      _ = (1 : Rat) + 1 := Rat.natCast_add 1 1
  have htwo : (2 : Rat) * (x0*x0) = x0*x0 + x0*x0 := by
    calc
      (2 : Rat) * (x0*x0) = ((1 : Rat) + 1) * (x0*x0) := by rw [h2]
      _ = 1 * (x0*x0) + 1 * (x0*x0) := Rat.add_mul 1 1 (x0*x0)
      _ = x0*x0 + x0*x0 := by simp [Rat.one_mul]
  rw [htwo] at h
  have h' : x0*x0 - (x0*x0 + x0*x0) = 0 := h
  have hneg : -(x0*x0) = 0 := by
    calc
      -(x0*x0) = x0*x0 - (x0*x0 + x0*x0) := by
        rw [Rat.sub_eq_add_neg, Rat.neg_add]
        rw [← Rat.add_assoc, Rat.add_neg_cancel, Rat.zero_add]
      _ = 0 := h'
  have hsquare : x0*x0 = 0 := by
    calc
      x0*x0 = -(-(x0*x0)) := by rw [Rat.neg_neg]
      _ = -0 := by rw [hneg]
      _ = 0 := by simp
  rcases Rat.mul_eq_zero.mp hsquare with hzero | hzero
  · exact h0 hzero
  · exact h0 hzero

#print axioms fixed_point_not_unit_displacement
