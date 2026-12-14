import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace GoodCutReservoir106

def dif (x y : Bool) : Nat := if x = y then 0 else 1

theorem pair_gate (x y z f : Bool) :
    2 * dif f x + dif f y + dif f z <= 1 ↔
    f = x ∧ ¬ (y ≠ x ∧ z ≠ x) := by
  cases x <;> cases y <;> cases z <;> cases f <;> decide

theorem connector_gate (x y f : Bool) :
    3 * dif f x + dif f y <= 1 ↔ f = x := by
  cases x <;> cases y <;> cases f <;> decide

theorem equality_gate (x y f : Bool) :
    2 * dif f x + 2 * dif f y <= 1 ↔ f = x ∧ x = y := by
  cases x <;> cases y <;> cases f <;> decide

def wt3 (x : Fin 8) : Nat :=
  (if x.val.testBit 0 then 1 else 0) +
  (if x.val.testBit 1 then 1 else 0) +
  (if x.val.testBit 2 then 1 else 0)

def wt5 (x : Fin 32) : Nat :=
  (if x.val.testBit 0 then 1 else 0) +
  (if x.val.testBit 1 then 1 else 0) +
  (if x.val.testBit 2 then 1 else 0) +
  (if x.val.testBit 3 then 1 else 0) +
  (if x.val.testBit 4 then 1 else 0)

-- Two nonconstant columns of any type give every compatible XOR.
theorem three_pair_11 : ∀ q : Fin 8, wt3 q % 2 = 0 →
    ∃ x y : Fin 8, wt3 x = 1 ∧ wt3 y = 1 ∧ x.val ^^^ y.val = q.val := by decide
theorem three_pair_12 : ∀ q : Fin 8, wt3 q % 2 = 1 →
    ∃ x y : Fin 8, wt3 x = 1 ∧ wt3 y = 2 ∧ x.val ^^^ y.val = q.val := by decide
theorem three_pair_21 : ∀ q : Fin 8, wt3 q % 2 = 1 →
    ∃ x y : Fin 8, wt3 x = 2 ∧ wt3 y = 1 ∧ x.val ^^^ y.val = q.val := by decide
theorem three_pair_22 : ∀ q : Fin 8, wt3 q % 2 = 0 →
    ∃ x y : Fin 8, wt3 x = 2 ∧ wt3 y = 2 ∧ x.val ^^^ y.val = q.val := by decide

-- For five rows, each normalized even column type is an additive basis.
def A (x : Fin 32) : Prop := wt5 x = 0 ∨ wt5 x = 4
def B (x : Fin 32) : Prop := wt5 x = 2
instance (x : Fin 32) : Decidable (A x) := inferInstanceAs (Decidable (_ ∨ _))
instance (x : Fin 32) : Decidable (B x) := inferInstanceAs (Decidable (_ = _))

theorem five_A_pair : ∀ q : Fin 32, wt5 q % 2 = 0 →
    ∃ x y : Fin 32, A x ∧ A y ∧ x.val ^^^ y.val = q.val := by decide

theorem five_B_pair : ∀ q : Fin 32, wt5 q % 2 = 0 →
    ∃ x y : Fin 32, B x ∧ B y ∧ x.val ^^^ y.val = q.val := by decide

theorem phase_swaps_nonconstant : ∀ a : Fin 4,
    (a.val = 1 ∨ a.val = 2) ↔ ¬ ((a.val + 2) % 4 = 1 ∨ (a.val + 2) % 4 = 2) := by decide

theorem five_complement : ∀ x : Fin 32, ∀ y : Fin 32,
    y.val = (31 ^^^ x.val) → wt5 y = 5 - wt5 x := by decide

#print axioms pair_gate
#print axioms connector_gate
#print axioms equality_gate
#print axioms three_pair_11
#print axioms three_pair_12
#print axioms three_pair_21
#print axioms three_pair_22
#print axioms five_A_pair
#print axioms five_B_pair
#print axioms phase_swaps_nonconstant
#print axioms five_complement

end GoodCutReservoir106
