import Std

/- Concrete field F_16 = F_2[X]/(X^4+X+1).  The centre-compression
   certificate checks the obstruction for every F_2-independent pair. -/
namespace HalasiCentralQuotient25
abbrev F := Fin 16

def add (a b : F) : F := Fin.ofNat 16 (a.val ^^^ b.val)
def xtime (a : Nat) : Nat :=
  let t := a <<< 1
  if t >= 16 then t ^^^ 19 else t

def rawMul (a b : Nat) : Nat :=
  let a1 := xtime a
  let a2 := xtime a1
  let a3 := xtime a2
  (if b &&& 1 != 0 then a else 0) ^^^
  (if b &&& 2 != 0 then a1 else 0) ^^^
  (if b &&& 4 != 0 then a2 else 0) ^^^
  (if b &&& 8 != 0 then a3 else 0)
def mul (a b : F) : F := Fin.ofNat 16 (rawMul a.val b.val)
def sq (a : F) : F := mul a a
def det (a b : F) : F := add (mul a (sq b)) (mul b (sq a))
def triple (a b c : F) : F := mul (det a b) (sq c)

def subfield (a : F) : Bool := a == 0 || a == 1 || a == 6 || a == 7
def U (a : F) : Bool := a == 0 || a == 2 || a == 12 || a == 14

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide
theorem add_comm : ∀ a b : F, add a b = add b a := by decide
theorem add_zero : ∀ a : F, add a 0 = a := by decide
theorem add_self : ∀ a : F, add a a = 0 := by decide
theorem mul_assoc : ∀ a b c : F, mul (mul a b) c = mul a (mul b c) := by decide
theorem mul_comm : ∀ a b : F, mul a b = mul b a := by decide
theorem mul_one : ∀ a : F, mul a 1 = a := by decide
theorem mul_zero : ∀ a : F, mul a 0 = 0 := by decide
theorem distrib : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem inv_exists : ∀ a : F, a ≠ 0 → ∃ b : F, mul a b = 1 := by decide
theorem U_zero : U 0 = true := by decide
theorem U_add : ∀ a b : F, U a = true → U b = true → U (add a b) = true := by decide
theorem U_size : ((List.range 16).filter (fun x => U (Fin.ofNat 16 x))).length = 4 := by decide
theorem subfield_root : ∀ a : F, subfield a = true ↔ sq (sq a) = a := by decide
theorem U_scaled : ∀ a : F, U a = true ↔ ∃ b : F, subfield b = true ∧ mul 2 b = a := by decide
theorem no_zero_det : ∀ a b : F, a ≠ 0 → b ≠ 0 → a ≠ b → det a b ≠ 0 := by decide
theorem triple_obstruction : ∀ a b : F, a ≠ 0 → b ≠ 0 → a ≠ b →
  ¬ (U (triple a b a) = true ∧ U (triple a b b) = true) := by decide

-- All possible codimension-one additive subspaces in a four-dimensional
-- binary vector space are kernels of nonzero linear functionals.  Check
-- that each contains one of the forbidden triple-output planes.
def dot (a b : F) : Bool :=
  let x := a.val &&& b.val
  ((x &&& 1) ^^^ ((x >>> 1) &&& 1) ^^^ ((x >>> 2) &&& 1) ^^^ ((x >>> 3) &&& 1)) == 1

theorem no_hyperplane : ∀ c : F, c ≠ 0 → ∃ a b : F,
  a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b ∧
  dot c (triple a b a) = false ∧ dot c (triple a b b) = false := by decide

#print axioms add_assoc
#print axioms add_comm
#print axioms add_zero
#print axioms add_self
#print axioms mul_assoc
#print axioms mul_comm
#print axioms mul_one
#print axioms mul_zero
#print axioms distrib
#print axioms inv_exists
#print axioms U_zero
#print axioms U_add
#print axioms U_size
#print axioms subfield_root
#print axioms U_scaled
#print axioms no_zero_det
#print axioms triple_obstruction
#print axioms no_hyperplane
end HalasiCentralQuotient25
