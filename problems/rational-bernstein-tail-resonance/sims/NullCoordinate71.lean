import Std

/-! Algebraic core of null-coordinate continuation. The analytic doubling,
    polynomial observation and Besov estimates are not formalized. -/
namespace NullCoordinate71
open Lean.Grind

variable {F : Type} [Field F]

abbrev Coords (F : Type) := List (F × F)

def sqBase : Coords F → F
  | [] => 0
  | (x, _) :: xs => x*x + sqBase xs

def sqDir : Coords F → F
  | [] => 0
  | (_, v) :: xs => v*v + sqDir xs

def dot : Coords F → F
  | [] => 0
  | (x,v) :: xs => x*v + dot xs

def sqAlong (t : F) : Coords F → F
  | [] => 0
  | (x,v) :: xs => (x+t*v)*(x+t*v) + sqAlong t xs

theorem quadratic_expansion (t : F) (xs : Coords F) :
    sqAlong t xs = sqBase xs + (t+t)*dot xs + t*t*sqDir xs := by
  induction xs with
  | nil => simp [sqAlong, sqBase, sqDir, dot, Semiring.mul_zero, Semiring.add_zero]
  | cons a xs ih =>
    rcases a with ⟨x,v⟩
    simp only [sqAlong, sqBase, sqDir, dot, ih]
    grind

theorem null_affine (t w2 : F) (xs : Coords F) (hn : sqDir xs = 0) :
    w2 + sqAlong t xs = (w2 + sqBase xs) + (t+t)*dot xs := by
  rw [quadratic_expansion, hn]
  grind

theorem imaginary_pair_null (i x y : F) (hi : i*i = -(1:F)) :
    sqDir [(x,1),(y,i)] = 0 := by
  simp only [sqDir, Semiring.one_mul, hi]
  grind

theorem negative_imaginary_pair_null (i x y : F) (hi : i*i = -(1:F)) :
    sqDir [(x,1),(y,-i)] = 0 := by
  simp only [sqDir, Semiring.one_mul]
  grind

#print axioms quadratic_expansion
#print axioms null_affine
#print axioms imaginary_pair_null
#print axioms negative_imaginary_pair_null
end NullCoordinate71
