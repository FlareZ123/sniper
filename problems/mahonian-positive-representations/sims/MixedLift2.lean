import Std

/-! A kernel-checked algebraic core of exact modulo-eight lifting.  No
    Mathlib, native_decide, or extra axioms.  BitVec 3 is arithmetic mod 8. -/
namespace MixedLift2

abbrev R := BitVec 3

structure Jet where
  v : R
  z : R
  y : R
  q : R

namespace Jet

def constant (v : R) : Jet := ⟨v, 0, 0, 0⟩
def var (r z y : R) : Jet := ⟨r,z,y,0⟩
def eval (j : Jet) : R := j.v + 2*j.z + 4*(j.y+j.q)
def add (a b : Jet) : Jet := ⟨a.v+b.v,a.z+b.z,a.y+b.y,a.q+b.q⟩
def mul (a b : Jet) : Jet :=
  ⟨a.v*b.v, a.v*b.z+a.z*b.v, a.v*b.y+a.y*b.v,
    a.v*b.q+a.z*b.z+a.q*b.v⟩

theorem eval_constant (v : R) : (constant v).eval = v := by
  simp [constant,eval]

theorem eval_var (r z y : R) : (var r z y).eval = r+2*z+4*y := by
  simp [var,eval]

-- Each scaling lemma is a tiny universal finite computation checked by the
-- kernel. The unrestricted polynomial theorem below is structural, not a
-- finite sample of expressions.
private theorem l2 : ∀ x y : R, (2#3*x)*y = 2#3*(x*y) := by decide
private theorem r2 : ∀ x y : R, x*(2#3*y) = 2#3*(x*y) := by decide
private theorem l4 : ∀ x y : R, (4#3*x)*y = 4#3*(x*y) := by decide
private theorem r4 : ∀ x y : R, x*(4#3*y) = 4#3*(x*y) := by decide
private theorem m22 : ∀ x y : R, (2#3*x)*(2#3*y) = 4#3*(x*y) := by decide
private theorem m24 : ∀ x y : R, (2#3*x)*(4#3*y) = 0#3 := by decide
private theorem m42 : ∀ x y : R, (4#3*x)*(2#3*y) = 0#3 := by decide
private theorem m44 : ∀ x y : R, (4#3*x)*(4#3*y) = 0#3 := by decide

private theorem add_left_comm (a b c : R) : a+(b+c)=b+(a+c) := by
  rw [← BitVec.add_assoc, BitVec.add_comm a b, BitVec.add_assoc]

theorem eval_add (a b : Jet) : (add a b).eval = a.eval+b.eval := by
  obtain ⟨av,az,ay,aq⟩ := a
  obtain ⟨bv,bz,byy,bq⟩ := b
  unfold add eval
  dsimp
  simp only [BitVec.mul_add]
  simp only [BitVec.add_assoc, add_left_comm]

theorem eval_mul (a b : Jet) : (mul a b).eval = a.eval*b.eval := by
  obtain ⟨av,az,ay,aq⟩ := a
  obtain ⟨bv,bz,byy,bq⟩ := b
  unfold mul eval
  dsimp
  simp only [BitVec.mul_add,BitVec.add_mul]
  rw [l2 az bv, l4 ay bv, l4 aq bv, r2 av bz,
      m22 az bz, m42 ay bz, m42 aq bz, r4 av byy,
      m24 az byy, m44 ay byy, m44 aq byy, r4 av bq,
      m24 az bq, m44 ay bq, m44 aq bq]
  simp only [BitVec.add_zero, BitVec.zero_add, BitVec.add_assoc, BitVec.add_comm, add_left_comm]

end Jet

/-- An arbitrary integer polynomial expression, with constants reduced mod 8. -/
inductive Poly (d : Nat) where
  | c : R → Poly d
  | x : Fin d → Poly d
  | add : Poly d → Poly d → Poly d
  | mul : Poly d → Poly d → Poly d

def Poly.eval (x : Fin d → R) : Poly d → R
  | .c a => a
  | .x i => x i
  | .add a b => a.eval x + b.eval x
  | .mul a b => a.eval x * b.eval x

def Poly.jet (r z y : Fin d → R) : Poly d → Jet
  | .c a => Jet.constant a
  | .x i => Jet.var (r i) (z i) (y i)
  | .add a b => Jet.add (a.jet r z y) (b.jet r z y)
  | .mul a b => Jet.mul (a.jet r z y) (b.jet r z y)

/-- The complete degree-two Hasse expansion for every polynomial expression. -/
theorem poly_taylor (p : Poly d) (r z y : Fin d → R) :
    (p.jet r z y).eval = p.eval (fun i => r i + 2*z i + 4*y i) := by
  induction p with
  | c a => simp [Poly.jet, Poly.eval, Jet.eval_constant]
  | x i => simp [Poly.jet, Poly.eval, Jet.eval_var]
  | add a b ha hb => simp [Poly.jet, Poly.eval, Jet.eval_add, ha, hb]
  | mul a b ha hb => simp [Poly.jet, Poly.eval, Jet.eval_mul, ha, hb]

/-- If the zeroth jet is even, the first lift is a single parity equation. -/
theorem first_lift (v g : R) (hv : v &&& 1 = 0) :
    (v + 2*g) &&& 3 = 0 ↔ ((v >>> 1) + g) &&& 1 = 0 := by
  exact (show ∀ v g : R, v &&& 1 = 0 →
    ((v+2*g) &&& 3 = 0 ↔ ((v >>> 1)+g) &&& 1 = 0) by decide) v g hv

/-- A dependency of the first-gradient rows leaves an exact quadratic
    compatibility condition, not a heuristic linearization. -/
theorem dependent_lift (j : Jet)
    (hv : j.v &&& 3 = 0) (hz : j.z &&& 1 = 0) (hy : j.y &&& 1 = 0) :
    j.eval = 0 ↔ ((j.v >>> 2)+(j.z >>> 1)+j.q) &&& 1 = 0 := by
  obtain ⟨v,z,y,q⟩ := j
  unfold Jet.eval at *
  dsimp at *
  exact (show ∀ v z y q : R, v &&& 3 = 0 → z &&& 1 = 0 → y &&& 1 = 0 →
    (v+2*z+4*(y+q)=0 ↔ ((v >>> 2)+(z >>> 1)+q) &&& 1=0) by decide) v z y q hv hz hy

/-- For any fixed first lift, changing its second-lift vector affects only
    the linear derivative at the original residue. -/
theorem second_lift_shift (v gz gy q : R) :
    v+2*gz+4*(gy+q) = v+2*gz+4*q+4*gy := by
  exact (show ∀ v gz gy q : R, v+2*gz+4*(gy+q)=v+2*gz+4*q+4*gy by decide) v gz gy q

/-- Local exact GF(2) row elimination (both equations retained as a system). -/
theorem row_add_equiv (p q a b : Bool) :
    (p=a ∧ q=b) ↔ (p=a ∧ (p ^^ q) = (a ^^ b)) := by
  cases p <;> cases q <;> cases a <;> cases b <;> decide

/-- The equation with an isolated pivot admits exactly one extension. -/
theorem pivot_exists (p b : Bool) :
    ∃ x : Bool, (x ^^ p)=b ∧ ∀ x' : Bool, (x' ^^ p)=b → x'=x := by
  cases p <;> cases b <;> decide

def sign (b : Bool) : Int := if b then -1 else 1

def pairTerm (x y a b c : Bool) : Int :=
  sign ((x && y) ^^ (x && a) ^^ (y && b) ^^ c)

/-- Exact elimination of a coupled quadratic pair in a Boolean character sum. -/
theorem pair_sum (a b c : Bool) :
    pairTerm false false a b c + pairTerm false true a b c +
    pairTerm true false a b c + pairTerm true true a b c =
    2 * sign ((a && b) ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

/-- Independent-variable character orthogonality. -/
theorem single_sum (a c : Bool) :
    sign c + sign (a ^^ c) = if a then 0 else 2*sign c := by
  cases a <;> cases c <;> decide

/-- The product of two affine Boolean forms reduces squares to linear terms. -/
theorem boolean_square (x : Bool) : (x && x) = x := by cases x <;> rfl

/-- The indicator of two simultaneous equations is their character average,
    stated without any rational divisions. -/
theorem two_character_indicator (a b : Bool) :
    1 + sign a + sign b + sign (a ^^ b) = if !a && !b then 4 else 0 := by
  cases a <;> cases b <;> decide

#print axioms Jet.eval_constant
#print axioms Jet.eval_var
#print axioms Jet.eval_add
#print axioms Jet.eval_mul
#print axioms poly_taylor
#print axioms first_lift
#print axioms dependent_lift
#print axioms second_lift_shift
#print axioms row_add_equiv
#print axioms pivot_exists
#print axioms pair_sum
#print axioms single_sum
#print axioms boolean_square
#print axioms two_character_indicator
end MixedLift2
