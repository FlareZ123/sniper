import Std

set_option warningAsError true

namespace CliqueHighCore48

theorem product_bounds (m e g l : Nat)
    (h1 : m <= 6*e*g*l) (h2 : m*g <= 600*e^2)
    (h3 : m*l^2 <= 600*e^2) (hg : 0 < g) (hl : 0 < l) :
    m^5 <= 7776000000*e^8 := by
  have a := Nat.mul_le_mul h1 h1
  have b := Nat.mul_le_mul h2 h2
  have c := Nat.mul_le_mul (Nat.mul_le_mul a b) h3
  have d : m^5*(g^2*l^2) <= (7776000000*e^8)*(g^2*l^2) := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using c
  exact Nat.le_of_mul_le_mul_right d (Nat.mul_pos (Nat.pow_pos hg) (Nat.pow_pos hl))

theorem degree_expansion (r s b c u v : Int) :
    r*s - (r-u)*(s-v) - b*v - c*u =
      (r-b)*v+(s-c)*u-u*v := by
  grind

end CliqueHighCore48
#print axioms CliqueHighCore48.product_bounds
#print axioms CliqueHighCore48.degree_expansion
