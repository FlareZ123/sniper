import Std
open Lean.Grind
namespace Overlap68
variable {R : Type} [CommRing R]

def num : Nat → R
| 0 => 0
| n+1 => num n+1

def s0 (w : R) : Nat → R
| 0 => 0
| n+1 => s0 w n+w^n

def s1 (w : R) : Nat → R
| 0 => 0
| n+1 => s1 w n+(num n : R)*w^n

def s2 (w : R) : Nat → R
| 0 => 0
| n+1 => s2 w n+(num n : R)*(num n : R)*w^n

theorem geom (w : R) (n : Nat) : (1-w)*s0 w n = 1-w^n := by
  induction n with
  | zero => simp [s0] <;> grind
  | succ n ih => simp only [s0,Semiring.pow_succ]; grind

theorem geom1 (w : R) (n : Nat) : (1-w)*s1 w n = s0 w n-1+(1-(num n : R))*w^n := by
  induction n with
  | zero => simp [s0,s1,num] <;> grind
  | succ n ih => simp only [s0,s1,Semiring.pow_succ,num]; grind

theorem geom2 (w : R) (n : Nat) : (1-w)*s2 w n = 2*s1 w n-s0 w n+1-((num n : R)-1)*((num n : R)-1)*w^n := by
  induction n with
  | zero => simp [s0,s1,s2,num]; grind
  | succ n ih => simp only [s0,s1,s2,Semiring.pow_succ,num]; grind

theorem root_ratio (w : R) (n : Nat) (hw : w^n=1) (hs : s0 w n=0) :
  (1-w)*s2 w n = ((num n : R)+(2-(num n : R))*w)*s1 w n := by
  have h1 := geom1 w n
  have h2 := geom2 w n
  rw [hw,hs] at h1 h2
  grind

theorem root_s1 (w : R) (n : Nat) (hw : w^n=1) (hs : s0 w n=0) :
  (1-w)*s1 w n = -(num n : R) := by
  have h1 := geom1 w n
  rw [hw,hs] at h1
  grind

-- Algebra of the limiting stationary-phase jet at the chosen center.
theorem center_defect (k o : R) :
    0*0-(-k)*(-2*o+k*o*o) = (k*o)*(k*o-2) := by grind

section Order
variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
theorem center_defect_neg (k o : R) (h0 : 0 < k*o) (h2 : k*o < 2) :
    0*0-(-k)*(-2*o+k*o*o) < 0 := by
  rw [center_defect]
  exact OrderedRing.mul_neg_of_pos_of_neg h0 (by grind)

theorem phase_product_bound (k o t : R) (he : 2*k*o=1-2*t*t)
    (ht : 2*t*t < 1) (hn : 0 ≤ t*t) : 0<k*o ∧ k*o<2 := by
  constructor <;> grind
end Order

#print axioms geom
#print axioms geom1
#print axioms geom2
#print axioms root_ratio
#print axioms root_s1
#print axioms center_defect
#print axioms center_defect_neg
#print axioms phase_product_bound
end Overlap68
