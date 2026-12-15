import Std
namespace Agent70

/-- Boolean words index the ordered exterior basis. -/
inductive Word : Nat → Type where
  | nil : Word 0
  | cons {n : Nat} : Bool → Word n → Word (n+1)

/-- Coefficient action of the sum of exterior multiplication and contraction
    in all n optional coordinates.  For a leading 0 the remaining operator
    has positive sign, and for a leading 1 it has negative sign. -/
def clifford : (n : Nat) → (Word n → Int) → Word n → Int
  | 0, _, .nil => 0
  | n+1, f, .cons false w => f (.cons true w) + clifford n (fun v => f (.cons false v)) w
  | n+1, f, .cons true w => f (.cons false w) - clifford n (fun v => f (.cons true v)) w

@[simp] theorem clifford_add (n : Nat) (f g : Word n → Int) (w : Word n) :
    clifford n (fun x => f x + g x) w = clifford n f w + clifford n g w := by
  induction n with
  | zero => cases w; rfl
  | succ n ih =>
    cases w with
    | cons b w =>
      cases b <;> simp only [clifford, ih] <;> omega

@[simp] theorem clifford_sub (n : Nat) (f g : Word n → Int) (w : Word n) :
    clifford n (fun x => f x - g x) w = clifford n f w - clifford n g w := by
  induction n with
  | zero => cases w; rfl
  | succ n ih =>
    cases w with
    | cons b w =>
      cases b <;> simp only [clifford, ih] <;> omega

/-- The all-order Clifford-square identity, verified without a finite cutoff. -/
theorem clifford_square (n : Nat) (f : Word n → Int) (w : Word n) :
    clifford n (clifford n f) w = (n : Int) * f w := by
  induction n with
  | zero => cases w; simp [clifford]
  | succ n ih =>
    cases w with
    | cons b w =>
      cases b <;> simp only [clifford, clifford_add, clifford_sub, ih, Int.natCast_succ,
        Int.add_mul, Int.one_mul] <;> omega

#print axioms clifford_add
#print axioms clifford_sub
#print axioms clifford_square
end Agent70
