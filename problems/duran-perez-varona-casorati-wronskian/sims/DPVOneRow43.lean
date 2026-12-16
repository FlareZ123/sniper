import Std

/-! Independent exact algebra for DPV 2.14(1). The finite measure below is a
    second explicit witness, not a change to Agent 77's reviewed manuscript.
    The polynomial and moment identities hold over every field; the root
    characterization is also field-generic. Positivity, degree and the
    passage from these identities to real orthogonal polynomials are in prose. -/
namespace DPV43
open Lean.Grind

section Scalar
variable {K : Type} [Field K]
def p1 (x : K) : K := x
def p3 (x : K) : K := x*x*x-x*x-6*x
def p3d (x : K) : K := 3*x*x-2*x-6
def wronskian (x : K) : K := p1 x * p3d x - p3 x

def integ (f : K → K) : K := 4*f (-3) + 42*f (-1) + 21*f 2 + 3*f 4

theorem exact_orthogonality (a b c : K) :
    integ (fun x => p1 x * a) = 0 ∧
    integ (fun x => p3 x * (a+b*x+c*x*x)) = 0 := by
  simp [integ,p1,p3]; constructor <;> grind

theorem norm_identities :
    integ (fun _ : K => 1) = 70 ∧
    integ (fun x : K => p1 x * p1 x) = 210 ∧
    integ (fun x : K => p3 x * p3 x) = 5040 := by
  simp [integ,p1,p3]; grind

theorem determinant_factor (x : K) : wronskian x = x*x*(2*x-1) := by
  simp [wronskian,p1,p3,p3d]; grind

theorem exact_roots (x : K) : wronskian x = 0 ↔ x = 0 ∨ 2*x = 1 := by
  rw [determinant_factor]; grind

theorem kernel_parametrization (x u v : K) (h : wronskian x = 0) :
    (x*u+v = 0 ∧ p3 x*u+p3d x*v = 0) ↔ v = -x*u := by
  simp [wronskian,p1] at h
  grind

theorem shifted_product (x t q qd : K) :
    x * (q+(x-t)*qd) - (x-t)*q = t*q + x*(x-t)*qd := by grind
end Scalar

def atoms : List (Int × Int) := [(-3,4),(-1,42),(2,21),(4,3)]
theorem positive_atoms : atoms.length = 4 ∧
    (atoms.map Prod.fst).Nodup ∧ (atoms.map Prod.snd).all (fun w => w > 0) = true := by decide

theorem rank_one_pivot : (1 : Int) ≠ 0 := by decide

theorem sign_test : let w := fun x : Int => 2*x*x*x-4*x*x+1;
  w (-1) < 0 ∧ w 0 > 0 ∧ w 1 < 0 ∧ w 3 > 0 := by decide

#print axioms positive_atoms
#print axioms exact_orthogonality
#print axioms norm_identities
#print axioms determinant_factor
#print axioms exact_roots
#print axioms kernel_parametrization
#print axioms rank_one_pivot
#print axioms shifted_product
#print axioms sign_test
end DPV43
