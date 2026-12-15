import Std
set_option maxHeartbeats 0

namespace SymmetricSquare152

def mod3 (n : Nat) : Nat := n % 3
def qvec (a : Fin 9) : Nat × Nat := (a.val % 3, (a.val / 3) % 3)
def q1 (a b : Nat × Nat) : Nat := mod3 (a.1 * b.1)
def q2 (a b : Nat × Nat) : Nat := mod3 (a.2 * b.2)
def q3 (a b : Nat × Nat) : Nat := mod3 (a.1 * b.2 + a.2 * b.1)
def qpair (a b : Nat × Nat) : Nat × Nat × Nat := (q1 a b, q2 a b, q3 a b)
def pairing (u v : Nat × Nat × Nat) : Nat :=
  mod3 (u.1 * v.2.1 + u.2.1 * v.1 + u.2.2 * v.2.2)
def phi4 (a b c d : Nat × Nat) : Nat :=
  mod3 (a.1*b.1*c.2*d.2 + a.1*b.2*c.1*d.2 + a.1*b.2*c.2*d.1 +
        a.2*b.1*c.1*d.2 + a.2*b.1*c.2*d.1 + a.2*b.2*c.1*d.1)
def det2 (a b : Nat × Nat) : Nat := mod3 (a.1*b.2 + 2*a.2*b.1)

theorem four_form_pairing_identity :
    ∀ a b c d : Fin 9,
      phi4 (qvec a) (qvec b) (qvec c) (qvec d) =
        pairing (qpair (qvec a) (qvec b)) (qpair (qvec c) (qvec d)) := by
  decide

theorem symmetric_square_norm_is_determinant_square :
    ∀ a b : Fin 9,
      pairing (qpair (qvec a) (qvec b)) (qpair (qvec a) (qvec b)) =
        mod3 (det2 (qvec a) (qvec b) * det2 (qvec a) (qvec b)) := by
  decide

end SymmetricSquare152
