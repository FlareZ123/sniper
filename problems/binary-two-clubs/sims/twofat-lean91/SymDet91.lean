import TwoFatCore91
open Lean.Grind
namespace TwoFat91
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

def cross (r s f g k : F) : Nat → Nat → F
| 0,0 => 0
| 0,1 => f
| 0,j+2 => f*cross r s f g k 0 (j+1)+g*cross r s f g k 0 j
| 1,0 => r
| 1,1 => k
| 1,j+2 => f*cross r s f g k 1 (j+1)+g*cross r s f g k 1 j
| i+2,j => r*cross r s f g k (i+1) j+s*cross r s f g k i j
termination_by i j => i+j

theorem cross_eval (a b v w : F) : ∀ i j : Nat, cross (a+b) (a*b) (v+w) (v*w) (a*w+b*v) i j = a^i*w^j+b^i*v^j
| 0,0 => by simp [cross]; grind
| 0,1 => by simp [cross]; grind
| 0,j+2 => by
  rw [cross,cross_eval a b v w 0 (j+1),cross_eval a b v w 0 j]
  simp only [Semiring.pow_succ]; grind
| 1,0 => by simp [cross]; grind
| 1,1 => by simp [cross]; grind
| 1,j+2 => by
  rw [cross,cross_eval a b v w 1 (j+1),cross_eval a b v w 1 j]
  simp only [Semiring.pow_succ]; grind
| i+2,j => by
  rw [cross,cross_eval a b v w (i+1) j,cross_eval a b v w i j]
  simp only [Semiring.pow_succ]; grind
termination_by i j => i+j

def symDet (r s f g k x : F) : F :=
  let B := cross r s f g k
  let C := fun i j => B i 0 * B 0 j + B i j
  s^2*x*B 5 0 + B 7 3 + s^4*B 2 1 + x*B 6 0 + s^2*B 3 0 + s^2*x*C 2 1 +
  g*B 4 2 + g*B 4 1 + B 4 1 + B 4 0 + s*B 2 2 + x*B 3 0 + s*x*B 1 2 +
  x^2*B 2 0 + g^2*B 1 1 + g*C 1 1 + B 1 2 + B 1 0 + x*B 0 3 + x*B 0 2 + x*B 0 1

theorem determinant_symmetric (a b v w x : F) : minor a b v w x x [0,1,2,3,4] = symDet (a+b) (a*b) (v+w) (v*w) (a*w+b*v) x := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons,symDet,cross_eval]
  grind (ringSteps := 1000000)
#print axioms cross_eval
#print axioms determinant_symmetric
end TwoFat91
