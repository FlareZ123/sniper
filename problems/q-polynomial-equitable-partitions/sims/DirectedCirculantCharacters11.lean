import Std

namespace DirectedCirculantCharacters11

variable {G F : Type} [AddCommMonoid G] [CommSemiring F]

def listSum : List F -> F
  | [] => 0
  | a :: as => a + listSum as

def shiftSum (S : List G) (f : G -> F) (g : G) : F :=
  listSum (S.map fun s => f (g + s))

def characterPower (chi : G -> F) (r : Nat) (g : G) : F :=
  chi g ^ r

def eigenvalue (S : List G) (chi : G -> F) (r : Nat) : F :=
  listSum (S.map fun s => chi s ^ r)

theorem directed_circulant_character_eigenfunction
    (S : List G) (chi : G -> F)
    (chi_add : forall g h, chi (g + h) = chi g * chi h)
    (r : Nat) (g : G) :
    shiftSum S (characterPower chi r) g =
      eigenvalue S chi r * characterPower chi r g := by
  induction S with
  | nil => simp [shiftSum, eigenvalue, listSum]
  | cons s ss ih =>
      simp [shiftSum, eigenvalue, listSum, characterPower, chi_add,
        mul_pow, ih, mul_add, mul_comm, mul_left_comm, mul_assoc]

#print axioms directed_circulant_character_eigenfunction

end DirectedCirculantCharacters11
