import Std

namespace ClassFour24
abbrev F := Fin 3

-- The cyclic norm and the centralizer action on the three-point regular module.
theorem cyclicNormFixed : ∀ a b c : F, a+b+c = b+c+a := by decide
theorem invariantKillsNorm : ∀ a b c : F, a=b → b=c → a+b+c=0 := by decide

def bil (a b c x y u v : F) : F := a*x*u+b*(x*v+y*u)+c*y*v

-- A rank-one symmetric form over F3 has precisely its radical as isotropic locus.
theorem rankOneNorm : ∀ a b c x y : F,
    (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) → a*c-b*b=0 → bil a b c x y x y=0 →
    a*x+b*y=0 ∧ b*x+c*y=0 := by decide

-- If the symmetric form is invertible, equality of both pairings gives equality
-- of vectors. This is the commuting-centralizer collinearity equation.
theorem nonsingularPairing : ∀ a b c x y u v t : F,
    a*c-b*b≠0 → a*u+b*v=t*(a*x+b*y) → b*u+c*v=t*(b*x+c*y) →
    u=t*x ∧ v=t*y := by decide

-- Projective linear factors of a nonzero binary quadratic: evaluation at the
-- perpendicular direction detects divisibility by each projective line.
def px (i : Fin 4) : F := if i=1 then 0 else 1
def py (i : Fin 4) : F := if i=0 then 0 else if i=3 then 2 else 1
def qeval (a b c : F) (i : Fin 4) : F :=
  a*py i*py i-b*py i*px i+c*px i*px i

theorem atMostTwoFactors : ∀ (a b c : F) (i j k : Fin 4),
    (a≠0 ∨ b≠0 ∨ c≠0) → i≠j → i≠k → j≠k →
    qeval a b c i=0 → qeval a b c j=0 → qeval a b c k≠0 := by decide

-- Wreath permutation module, indexed by block i and within-block coordinate j.
abbrev V9 := Fin 3 → Fin 3 → F
def point (i j : Fin 3) : V9 := fun a b => if i=a ∧ j=b then 1 else 0
def dt (w : V9) : V9 := fun i j => w (i-1) j-w i j
def db (a b c : F) (w : V9) : V9 := fun i j =>
  let s := if i=0 then a else if i=1 then b else c
  w i (j-s)-w i j
def add (u v : V9) : V9 := fun i j => u i j + v i j
def sub (u v : V9) : V9 := fun i j => u i j - v i j
def neg (u : V9) : V9 := fun i j => -u i j
def u0 : V9 := db 1 0 0 (point 0 0)
def u1 : V9 := db 0 1 0 (point 1 0)
def v0 : V9 := db 1 0 0 u0
def v1 : V9 := db 0 1 0 u1

-- Third augmentation power contains each v_i, then every u_i-u_j in the
-- sum-zero base; cyclic block shifts provide their rotations.
theorem sumZeroThird1 : ∀ i j : Fin 3,
    db 1 0 2 (db 1 0 2 (dt (point 0 0))) i j = neg v0 i j := by decide
theorem sumZeroThird2 : ∀ i j : Fin 3,
    db 1 2 0 (dt (dt (point 0 0))) i j = add (sub u0 u1) v1 i j := by decide

-- In the full base, the entire within-block augmentation is killed in any
-- class-four core-contained conjugacy quotient with I^3 W=0.
theorem fullThird : ∀ i j : Fin 3,
    db 1 0 0 (dt (dt (point 0 0))) i j = u0 i j := by decide

-- Nonzero class in the quotient of F3^3 by the diagonal is detected by some
-- sum-zero translation. This is the cross-normal-closure radical-line step.
theorem sumZeroDetects : ∀ a b c : F, (a≠b ∨ b≠c) →
    ∃ x y z : F, x+y+z=0 ∧ x*a+y*b+z*c≠0 := by decide

-- A nonzero sum-zero translation detects a pair of coordinate differences.
theorem sumZeroPair : ∀ a b c : F, a+b+c=0 → (a≠0 ∨ b≠0 ∨ c≠0) →
    (a-b≠0 ∨ b-c≠0 ∨ c-a≠0) ∨ (a=b ∧ b=c ∧ a≠0) := by decide

#print axioms cyclicNormFixed
#print axioms invariantKillsNorm
#print axioms rankOneNorm
#print axioms nonsingularPairing
#print axioms atMostTwoFactors
#print axioms sumZeroThird1
#print axioms sumZeroThird2
#print axioms fullThird
#print axioms sumZeroDetects
#print axioms sumZeroPair
end ClassFour24
