import Std

/-!
For two projective points X,Y on the same projective unit-sphere quadric
X_1^2+X_2^2+X_3^2=X_0^2 and Y_1^2+Y_2^2+Y_3^2=Y_0^2, the cleared
Euclidean unit-distance quartic factors as X_0 Y_0 times a quadratic.
For Y=M X this quadratic is the finite unit-displacement locus of the
projective sphere automorphism.
-/

theorem unit_distance_quartic_factor
    (x0 x1 x2 x3 y0 y1 y2 y3 : Rat)
    (hx : x1^2 + x2^2 + x3^2 = x0^2)
    (hy : y1^2 + y2^2 + y3^2 = y0^2) :
    (x1*y0-y1*x0)^2 + (x2*y0-y2*x0)^2 + (x3*y0-y3*x0)^2 - (x0*y0)^2
      = x0*y0*(x0*y0 - 2*(x1*y1+x2*y2+x3*y3)) := by
  calc
    (x1*y0-y1*x0)^2 + (x2*y0-y2*x0)^2 + (x3*y0-y3*x0)^2 - (x0*y0)^2
        = y0^2*(x1^2+x2^2+x3^2)
          - 2*x0*y0*(x1*y1+x2*y2+x3*y3)
          + x0^2*(y1^2+y2^2+y3^2) - x0^2*y0^2 := by
            simp [pow_two, Rat.mul_add, Rat.add_mul, Rat.sub_eq_add_neg,
              Rat.mul_comm, Rat.add_comm, Rat.add_assoc]
    _ = y0^2*x0^2 - 2*x0*y0*(x1*y1+x2*y2+x3*y3)
        + x0^2*y0^2 - x0^2*y0^2 := by rw [hx, hy]
    _ = x0*y0*(x0*y0 - 2*(x1*y1+x2*y2+x3*y3)) := by
          simp [pow_two, Rat.mul_add, Rat.add_mul, Rat.sub_eq_add_neg,
            Rat.mul_comm, Rat.add_comm, Rat.add_assoc]

#print axioms unit_distance_quartic_factor
