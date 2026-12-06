import Lean

/- GF(9) encodes a+b*t as a+3*b, t^2=-1.  Dickson S encodes
   x+lambda*y as x+9*y. The finite checks certify the concrete
   Desargues obstruction only; projective geometry is proved in the note. -/
namespace BearingPolarity19

def fadd (x y : Nat) : Nat :=
  ((x%3+y%3)%3)+3*((x/3+y/3)%3)
def fmul (x y : Nat) : Nat :=
  ((x%3*(y%3)+ 6 - (x/3)*(y/3))%3)+
    3*((x%3*(y/3)+x/3*(y%3))%3)
def fcube (x : Nat) : Nat := fmul (fmul x x) x

def sadd (x y : Nat) : Nat := fadd (x%9) (y%9)+9*fadd (x/9) (y/9)
def smul (x y : Nat) : Nat :=
  fadd (fmul (x%9) (y%9)) (fmul 4 (fcube (fmul (x/9) (y/9))))+
    9*fadd (fmul (x%9) (y/9)) (fmul (x/9) (y%9))

def onLine (p : Nat × Nat) (m b : Nat) : Prop :=
  p.2 = sadd (smul p.1 m) b
instance (p : Nat × Nat) (m b : Nat) : Decidable (onLine p m b) :=
  inferInstanceAs (Decidable (p.2 = sadd (smul p.1 m) b))

theorem delta_nonsquare : ∀ x : Fin 9, fmul x.val x.val ≠ 4 := by decide

theorem first_sides :
  onLine (1,0) 2 1 ∧ onLine (0,1) 2 1 ∧ onLine (6,4) 2 1 ∧
  onLine (2,0) 3 3 ∧ onLine (0,3) 3 3 ∧ onLine (6,4) 3 3 := by decide

theorem second_sides :
  (1 : Nat) = 1 ∧ onLine (2,0) 66 66 ∧ onLine (9,9) 66 66 ∧
  onLine (1,51) 66 66 := by decide

theorem third_sides :
  onLine (0,1) 0 1 ∧ onLine (1,1) 0 1 ∧ onLine (75,1) 0 1 ∧
  onLine (0,3) 64 3 ∧ onLine (9,9) 64 3 ∧ onLine (75,1) 64 3 := by decide

theorem nondegenerate_triangles :
  ¬ onLine (1,1) 2 1 ∧ ¬ onLine (9,9) 3 3 := by decide

theorem noncollinear_intersections :
  onLine (6,4) 30 21 ∧ onLine (1,51) 30 21 ∧
  ¬ onLine (75,1) 30 21 := by decide

theorem diagonal_rays :
  onLine (1,1) 1 0 ∧ onLine (9,9) 1 0 := by decide

#print axioms delta_nonsquare
#print axioms first_sides
#print axioms second_sides
#print axioms third_sides
#print axioms nondegenerate_triangles
#print axioms noncollinear_intersections
#print axioms diagonal_rays
end BearingPolarity19
