import Std

/-!
The exact algebraic defect between the A22 inversion's center/radius
parameters and the condition for preserving its support sphere.
-/

theorem inversion_sphere_defect_factor (r u : Rat) :
    u * (4*r-1)^2 - r * (4*u-1)^2 - 2*(r-u)*(2*(r+u)-1)
      = (r-u)*(4*r-1)*(4*u-1) := by
  simp [pow_two, Rat.mul_add, Rat.add_mul, Rat.sub_eq_add_neg,
    Rat.mul_comm, Rat.add_comm, Rat.add_assoc]

#print axioms inversion_sphere_defect_factor
