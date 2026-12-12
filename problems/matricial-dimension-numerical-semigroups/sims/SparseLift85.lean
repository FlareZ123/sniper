import Std

/-- First-order factor lift: if the residual-corrected digits A,B are
compatible with the reduced pair Q,H, then the common factor G lifts
through a square-zero precision increment eps. -/
theorem first_order_factor_lift {R : Type} [CommRing R]
    (G Q H gamma q1 h1 eps A B : R)
    (heps : eps * eps = 0)
    (hA : A = gamma*Q + G*q1)
    (hB : B = gamma*H + G*h1) :
    (G + eps*gamma) * (Q + eps*q1) = G*Q + eps*A /\
    (G + eps*gamma) * (H + eps*h1) = G*H + eps*B := by
  constructor
  · rw [hA]
    simp [mul_add, add_mul, mul_assoc, mul_comm, mul_left_comm, heps]
  · rw [hB]
    simp [mul_add, add_mul, mul_assoc, mul_comm, mul_left_comm, heps]

#print axioms first_order_factor_lift
