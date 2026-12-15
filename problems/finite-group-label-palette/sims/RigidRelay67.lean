import Std

/-
The rigid pendant relay has two core incidence bits b0,b1, a leaf bit t,
and complementary negative-loop indicators n and 1-n.  The residues are
taken modulo four after the odd half-degree normalization.
-/
def bitVal (b : Bool) : Nat := if b then 1 else 0

def relayResidue (b0 b1 t n : Bool) : Nat :=
  (1 + bitVal b0 + bitVal b1 + bitVal t + 2 * bitVal n) % 4

def leafResidue (t n : Bool) : Nat :=
  (bitVal t + 2 * (1 - bitVal n)) % 4

/-- The relay and leaf are properly separated exactly when the two core
incidence bits agree.  This is the local rigidity equation used to reduce
18 physical loop/edge cases to the ten distinct response masks. -/
theorem rigid_relay_iff (b0 b1 t n : Bool) :
    relayResidue b0 b1 t n != leafResidue t n ↔ b0 = b1 := by
  cases b0 <;> cases b1 <;> cases t <;> cases n <;> decide

/-- For a fixed common core bit and loop placement, the two leaf-bit
choices give consecutive relay residues. -/
theorem relay_choices_consecutive (z n : Bool) :
    relayResidue z z true n = (relayResidue z z false n + 1) % 4 := by
  cases z <;> cases n <;> decide

/-- Those two choices are distinct, so the relay exposes exactly two
consecutive possible residues at its finalized vertex. -/
theorem relay_choices_distinct (z n : Bool) :
    relayResidue z z false n != relayResidue z z true n := by
  cases z <;> cases n <;> decide

/-
In the single-edge tree obstruction, a tester branch response has x != 2.
The complement symmetry from the signed-pair normal form sends (x,t) to
(-x,1-t) while keeping the loop-presence indicators fixed.  One of the
two representatives always makes the changed endpoint residue differ
from its constant cavity neighbor.  This explicitly supplies the
symmetry choice needed in the leaf case of the bridge-tree descent.
-/
def delta (x : Nat) : Nat := (x + 2) % 4
def complementResidue (x : Nat) : Nat := (4 - x) % 4
def leafGood (x : Nat) (t : Bool) : Prop :=
  Not ((delta x + bitVal t) % 4 = 0)

theorem leaf_adjustment (x : Nat) (t : Bool)
    (hx : x < 4) (hx2 : Not (x = 2)) :
    leafGood x t ∨ leafGood (complementResidue x) (!t) := by
  have hx0 : x = 0 ∨ x = 1 ∨ x = 3 := by omega
  rcases hx0 with h | h | h <;> cases t <;>
    simp [leafGood, delta, complementResidue, bitVal, h]

/-
The cubic obstruction has one open cavity O=(a,a+2) and two closed
cavities C=(a+1,a+1).  With the required sum of the three tree-edge bits
equal to 1+t, the following six words avoid all three neighbor residues.
The witnesses are exactly 100/011, 001/101, 100/011 for delta=1,2,3.
-/
def cavityO (b : Bool) : Nat := (3 * bitVal b) % 4
def cavityC (b : Bool) : Nat := (1 + bitVal b) % 4
def cubicGood (d : Fin 3) (t z0 z1 z2 : Bool) : Bool :=
  let r := (d.val + 2 + bitVal t) % 4
  decide (r != cavityO z0) && decide (r != cavityC z1) &&
    decide (r != cavityC z2)

theorem cubic_cavity_adjustment (d : Fin 3) (t : Bool) :
    exists z0 z1 z2 : Bool, cubicGood d t z0 z1 z2 = true := by
  cases d using Fin.cases with
  | zero =>
    cases t with
    | false => exact ⟨true, false, false, by decide⟩
    | true => exact ⟨false, true, true, by decide⟩
  | succ d =>
    cases d using Fin.cases with
    | zero =>
      cases t with
      | false => exact ⟨false, false, true, by decide⟩
      | true => exact ⟨true, false, true, by decide⟩
    | succ d => cases d using Fin.cases with
      | zero =>
        cases t with
        | false => exact ⟨true, false, false, by decide⟩
        | true => exact ⟨false, true, true, by decide⟩
      | succ d => exact Fin.elim0 d

theorem high_choices (d : Nat) (p : Bool) (hd : 3 <= d) :
    exists m0 m1 : Nat, m0 <= d /\ m1 <= d /\
      m0 % 2 = p.toNat /\ m1 % 2 = p.toNat /\
      Not ((d / 2 + m0) % 4 = (d / 2 + m1) % 4) := by
  cases p with
  | false =>
    refine ⟨0, 2, ?_, ?_, ?_, ?_, ?_⟩
    all_goals try simp [Bool.toNat]
    all_goals omega
  | true =>
    refine ⟨1, 3, ?_, ?_, ?_, ?_⟩
    all_goals try simp [Bool.toNat]
    all_goals omega

theorem d2_beta_zero (m : Nat) (_hm : m <= 2) (hp : m % 2 = 1) :
    (1 + m) % 4 = 2 := by omega

theorem d2_beta_one (m : Nat) (_hm : m <= 2) (hp : m % 2 = 0) :
    (1 + m) % 4 = 1 \/ (1 + m) % 4 = 3 := by omega

theorem d1_single_choice (m : Nat) (p : Bool) (hm : m <= 1)
    (hp : m % 2 = p.toNat) : m = p.toNat := by
  cases p <;> simp [Bool.toNat] at hp <;> omega

#print axioms rigid_relay_iff
#print axioms relay_choices_consecutive
#print axioms relay_choices_distinct
#print axioms leaf_adjustment
#print axioms cubic_cavity_adjustment

#print axioms d1_single_choice
#print axioms high_choices
#print axioms d2_beta_zero
#print axioms d2_beta_one
