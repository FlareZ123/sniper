import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuinticSeven95
abbrev F := Fin 7

def perm (f : F → F) : Bool :=
  (List.finRange 7).all fun x => (List.finRange 7).all fun y =>
    x == y || f x != f y

def cubic (a b : F) (x : F) : F := x*x*x + a*x*x + b*x

def quartic (a b : F) (x : F) : F := x*x*x*x + a*x*x + b*x

def quintic (a b c : F) (x : F) : F := x*x*x*x*x + a*x*x*x + b*x*x + c*x

def squareNZ (x : F) : Bool := x == 1 || x == 2 || x == 4

def admissible (a b : F) : Bool :=
  if a == 0 then b == 0 || b == 2 || b == 5
  else if squareNZ a then b == 0
  else b == 0 || b == 1 || b == 6

theorem no_monic_cubic : ∀ a b : F, perm (cubic a b) = false := by decide

theorem quartic_classification : ∀ a b : F,
  perm (quartic a b) = (a == 0 && (b == 3 || b == 4)) := by decide

theorem quintic_classification : ∀ a b c : F,
  perm (quintic a b c) = (admissible a b && c == 3*a*a) := by decide

theorem minus_one_nonsquare : ∀ a : F, a*a != 6 := by decide

end QuinticSeven95
