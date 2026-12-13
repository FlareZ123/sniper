import Std

/-!
For an inversion I(x)=c+lambda*(x-c)/|x-c|^2, writing r=|x-c|^2,
the squared displacement is (r-lambda)^2/r.  Thus a unit-displacement
partner forces r to satisfy this quadratic.  This scalar algebraic
consequence is checked in Lean's kernel.
-/

theorem inversion_unit_radius_quadratic (r lam : Rat) (hr : r ≠ 0)
    (h : (r-lam)^2 / r = 1) :
    r^2 - (2*lam+1)*r + lam^2 = 0 := by
  have hmul : (r-lam)^2 = r := by
    calc
      (r-lam)^2 = ((r-lam)^2 / r) * r := by
        rw [Rat.div_def]
        simp [Rat.mul_assoc, Rat.inv_mul_cancel r hr]
      _ = r := by rw [h]; simp
  calc
    r^2 - (2*lam+1)*r + lam^2 = (r-lam)^2 - r := by
      simp [pow_two, Rat.sub_eq_add_neg, Rat.mul_add, Rat.add_mul,
        Rat.mul_comm, Rat.add_comm, Rat.add_assoc]
    _ = 0 := by rw [hmul]; simp

#print axioms inversion_unit_radius_quadratic
