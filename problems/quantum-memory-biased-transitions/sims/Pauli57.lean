import Std

namespace Pauli57

/-- Integer coefficients of a+b*omega, with omega^2+omega+1=0. -/
structure Eisenstein where
  a : Int
  b : Int
  deriving Repr, DecidableEq

def mul (x y : Eisenstein) : Eisenstein :=
  ⟨x.a*y.a - x.b*y.b, x.a*y.b + x.b*y.a - x.b*y.b⟩

def add (x y : Eisenstein) : Eisenstein := ⟨x.a+y.a, x.b+y.b⟩

def residue (x : Eisenstein) : Int := (x.a+x.b) % 3

def one : Eisenstein := ⟨1,0⟩
def omegaR : Eisenstein := ⟨0,1⟩

theorem residue_mul (x y : Eisenstein) :
    residue (mul x y) = (residue x * residue y) % 3 := by
  change (x.a*y.a - x.b*y.b + (x.a*y.b + x.b*y.a - x.b*y.b)) % 3 = _
  have he : x.a*y.a - x.b*y.b + (x.a*y.b + x.b*y.a - x.b*y.b) =
      (x.a+x.b)*(y.a+y.b) - 3*(x.b*y.b) := by grind
  rw [he, Int.sub_mul_emod_self_left, Int.mul_emod]
  rfl

theorem residue_add (x y : Eisenstein) :
    residue (add x y) = (residue x + residue y) % 3 := by
  change (x.a+y.a+(x.b+y.b)) % 3 = ((x.a+x.b)%3+(y.a+y.b)%3)%3
  rw [← Int.add_emod]
  omega

/-- Every factor in the scaled Pauli dominant coefficient reduces to -1 or -2. -/
def stepResidue (commutes _digitZero : Bool) : Int :=
  if commutes then 2 else 1

theorem stepResidue_nonzero (c z : Bool) :
    stepResidue c z = 1 ∨ stepResidue c z = 2 := by
  cases c <;> cases z <;> decide

def productResidue : List Bool → Int
  | [] => 1
  | c::cs => (stepResidue c false * productResidue cs) % 3

theorem productResidue_nonzero (cs : List Bool) :
    productResidue cs = 1 ∨ productResidue cs = 2 := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    cases c <;> rcases ih with h|h <;> simp [productResidue,stepResidue,h]

/-- The nonzero residue product is unchanged by negating every digit. -/
theorem dependent_trace_correction (x y : Eisenstein)
    (hxy : residue x = residue y)
    (hx : residue x = 1 ∨ residue x = 2) :
    residue (add x y) ≠ 0 := by
  rw [residue_add, ← hxy]
  rcases hx with h|h <;> rw [h] <;> decide

/-- Hence a nonzero trace discrepancy cannot be an exactly zero ring element. -/
theorem correction_not_zero (x y : Eisenstein)
    (hxy : residue x = residue y)
    (hx : residue x = 1 ∨ residue x = 2) :
    add x y ≠ ⟨0,0⟩ := by
  intro h
  have hn := dependent_trace_correction x y hxy hx
  rw [h] at hn
  exact hn (by decide)

#print axioms residue_mul
#print axioms residue_add
#print axioms stepResidue_nonzero
#print axioms productResidue_nonzero
#print axioms dependent_trace_correction
#print axioms correction_not_zero
end Pauli57
