import Std

/-! Finite shuffle certificate for Section 6, item (4), arXiv:2612.06570v1.
    `false` is x, `true` is y. Coefficients are over Z; degree six is scaled by 3!. -/
namespace SignatureExampleSix
abbrev Word := List Bool
abbrev Poly := List (Word × Int)

def x : Word := [false]
def y : Word := [true]
def mono (w : Word) (c : Int := 1) : Poly := [(w,c)]
def mul (p q : Poly) : Poly := p.flatMap fun (u,a) => q.map fun (v,b) => (u ++ v,a*b)
def scale (c : Int) (p : Poly) : Poly := p.map fun (w,a) => (w,c*a)
def coeff (p : Poly) (w : Word) : Int := (p.map fun (v,a) => if v = w then a else 0).foldl (· + ·) 0

def z : Poly := mono (x ++ y) ++ mono (y ++ x) (-1)
def A2 : Poly := mono (x ++ x)
def A6 : Poly := scale (-1) (mul (mono (y ++ y)) (mul z z))
-- Six times degree six of exp(A2+A6): 6*A6 + A2^3.
def F6scaled : Poly := scale 6 A6 ++ mul A2 (mul A2 A2)

-- All positions, including repeated words with their shuffle multiplicity.
def insertLetter (a : Bool) : Word → List Word
  | [] => [[a]]
  | b::w => (a::b::w) :: (insertLetter a w).map (b::·)

def shuffleCoeff (p : Poly) (a : Bool) (w : Word) : Int :=
  ((insertLetter a w).map (coeff p)).foldl (· + ·) 0

def witness : Word := [true,false,true,false,true]

theorem yy_zero : coeff A2 (y ++ y) = 0 := by decide

theorem shuffle_nonzero : shuffleCoeff F6scaled true witness = -12 := by decide

-- The expectation of X_y X_w must vanish when X_y is a.s. zero.
-- This is the exact numerical incompatibility, not a formal probability model.
theorem incompatible_shuffle_expectation (h : shuffleCoeff F6scaled true witness = 0) : False := by
  rw [shuffle_nonzero] at h
  exact (by decide : (-12 : Int) ≠ 0) h

#print axioms yy_zero
#print axioms shuffle_nonzero
#print axioms incompatible_shuffle_expectation
end SignatureExampleSix
