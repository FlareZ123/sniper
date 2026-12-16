import Lean

namespace BoundaryTail55

-- The real geometric estimates are raised to positive integer powers
-- before the algebraic elimination of maximum tile area B.
theorem global_bound (r B L n C : Nat)
    (hr : r*B <= 12*n^2)
    (h : r^3 <= C*B^2*L^4) :
    r^5 <= 144*C*n^4*L^4 := by
  have h1 := Nat.mul_le_mul_right (r^2) h
  have h2 := Nat.mul_le_mul hr hr
  have h3 := Nat.mul_le_mul_left (C*L^4) h2
  grind

theorem two_axis_bound (r B L n C : Nat)
    (hr : r*B <= 12*n^2)
    (h : r^12 <= C*B^7*L^14) :
    r^19 <= 12^7*C*n^14*L^14 := by
  have h1 := Nat.mul_le_mul_right (r^7) h
  have h2 := Nat.pow_le_pow_left hr 7
  have h3 := Nat.mul_le_mul_left (C*L^14) h2
  grind

theorem convex_axis_bound (r B L n C : Nat)
    (hn : 0 < n) (hr : r*B <= 12*n^2)
    (h : r^3*n^3 <= C*B^4*L^5) :
    r^7 <= 12^4*C*n^5*L^5 := by
  have h1 := Nat.mul_le_mul_right (r^4) h
  have h2 := Nat.pow_le_pow_left hr 4
  have h3 := Nat.mul_le_mul_left (C*L^5) h2
  have h4 : r^7*n^3 <= (12^4*C*n^5*L^5)*n^3 := by grind
  exact Nat.le_of_mul_le_mul_right h4 (Nat.pow_pos hn)

theorem thin_bound (r B L n w C : Nat)
    (hr : r*B <= 12*n^2)
    (h : r^3 <= C*B*L^2*(w+1)^3) :
    r^4 <= 12*C*n^2*L^2*(w+1)^3 := by
  have h1 := Nat.mul_le_mul_right r h
  have h2 := Nat.mul_le_mul_left (C*L^2*(w+1)^3) hr
  grind

theorem multicorner_bound (r B L n C : Nat)
    (hn : 0 < n) (hr : r*B <= 12*n^2)
    (h : n^3 <= C*L*B^2) :
    r^2 <= 144*C*L*n := by
  have h1 := Nat.mul_le_mul_right (r^2) h
  have h2 := Nat.pow_le_pow_left hr 2
  have h3 := Nat.mul_le_mul_left (C*L) h2
  have h4 : r^2*n^3 <= (144*C*L*n)*n^3 := by grind
  exact Nat.le_of_mul_le_mul_right h4 (Nat.pow_pos hn)

theorem corner_sink_bound (r B L n C : Nat)
    (hn : 0 < n) (hr : r*B <= 12*n^2)
    (h : n^4 <= C*L^2*B^3) :
    r^3 <= 12^3*C*L^2*n^2 := by
  have h1 := Nat.mul_le_mul_right (r^3) h
  have h2 := Nat.pow_le_pow_left hr 3
  have h3 := Nat.mul_le_mul_left (C*L^2) h2
  have h4 : r^3*n^4 <= (12^3*C*L^2*n^2)*n^4 := by grind
  exact Nat.le_of_mul_le_mul_right h4 (Nat.pow_pos hn)

-- Convex reciprocal patch in the same triangular-lattice normal form.
def area (a b c t : Nat) := t^2+2*t*(a+b+c)+2*(a*b+b*c+c*a)
theorem transverse_area (a b c t : Nat) :
    2*a*(b+c+t) <= area a b c t := by
  have h : area a b c t=2*a*(b+c+t)+t^2+2*t*(b+c)+2*b*c := by
    unfold area
    grind
  omega

theorem product_area (a b c t : Nat) : 2*b*c <= area a b c t := by
  have h : area a b c t=2*b*c+t^2+2*t*(a+b+c)+2*a*(b+c) := by
    unfold area
    grind
  omega

-- Two small opposite directions bound both the short parameter and t.
theorem opposite_short (a t C : Nat) (h : a+t <= C) : a <= C ∧ t <= C := by omega

#print axioms global_bound
#print axioms two_axis_bound
#print axioms convex_axis_bound
#print axioms thin_bound
#print axioms multicorner_bound
#print axioms corner_sink_bound
#print axioms transverse_area
#print axioms product_area
#print axioms opposite_short
end BoundaryTail55
