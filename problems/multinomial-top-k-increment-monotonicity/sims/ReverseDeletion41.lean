import Std

namespace ReverseDeletion41

def condition (n a q u : Nat) : Prop :=
  3 * (u - 6) * a * ((n - 1) * q + (u - n + 1) * (q - a)) <=
    2 * u * (u - n + 1) * (q - a) ^ 2

instance (n a q u : Nat) : Decidable (condition n a q u) :=
  inferInstanceAs (Decidable (_ <= _))

-- These finite exact inequalities cover every integer in the nonconstant
-- branch of the rank-two, threshold-one scalar comparison.
theorem n4 : forall u : Fin 11, 8 <= u.val -> condition 4 19 40 u.val := by decide
theorem n5 : forall u : Fin 13, 8 <= u.val -> condition 5 5 12 u.val := by decide
theorem n6 : forall u : Fin 15, 8 <= u.val -> condition 6 19 50 u.val := by decide

#print axioms n4
#print axioms n5
#print axioms n6
end ReverseDeletion41
