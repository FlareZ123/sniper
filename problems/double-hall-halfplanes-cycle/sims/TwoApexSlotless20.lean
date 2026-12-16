import Std

namespace TwoApexSlotless20

def Covers (H : Nat → Nat → Prop) (c : Nat) (e : Nat × Nat) : Prop :=
  H c e.1 ∧ H c e.2

-- Recolor the shared suffix using its predecessor.
theorem tail_rotation_legal (H : Nat → Nat → Prop) (c : Nat → Nat)
    (e : Nat → Nat × Nat) (j : Nat)
    (arc : ∀ i, Covers H (c i) (e (i+1))) :
    Covers H (c j) (e (j+1)) := arc j

theorem reversed_branch_legal (H : Nat → Nat → Prop) (c : Nat → Nat)
    (e : Nat → Nat × Nat) (j : Nat)
    (own : ∀ i, Covers H (c i) (e i))
    (arc : ∀ i, Covers H (c i) (e (i+1))) :
    Covers H (c j) (e (j+1)) ∧ Covers H (c j) (e j) :=
  ⟨arc j, own j⟩

theorem representative_count (m r k w : Nat)
    (h : w+r+k=m) : w+k+1+r=m+1 := by omega

theorem no_single_apex_count (m r k w available : Nat)
    (h : w+r+k=m) (ha : available+r=m)
    (dhp : w+k+1 ≤ available) : False := by omega

theorem no_common_union_count (m r w available : Nat)
    (h : w+r+1=m) (ha : available+r=m)
    (dhp : w+2 ≤ available) : False := by omega

theorem no_apex_one_common_count (m r w available : Nat)
    (h : w+r+1=m) (ha : available+r=m+1)
    (dhp : w+3 ≤ available) : False := by omega

theorem no_shared_anchor_count (m available : Nat)
    (h : available=m) (dhp : m+1 ≤ available) : False := by omega

theorem bridge_component_count (r k remaining : Nat)
    (_hr : 2 ≤ r) (hk : k+2=r) (hc : remaining+k+1=r) : remaining=1 := by omega

theorem path_remains_closed (S : Nat → Prop) (arc : Nat → Nat → Prop)
    (closed : ∀ u v, S u → arc u v → S v)
    (f : Nat → Nat) (walk : ∀ i, arc (f i) (f (i+1)))
    (i k : Nat) (hi : S (f i)) : S (f (i+k)) := by
  induction k with
  | zero => simpa using hi
  | succ k ih =>
    simpa [Nat.add_assoc] using closed (f (i+k)) (f (i+k+1)) ih (walk (i+k))

def supports : List Nat := [60,63,39,31,34,17]
def pop (x : Nat) : Nat := (List.range 6).countP (fun i => x.testBit i)
def eligible (c x : Nat) : Bool := pop (c &&& x) ≥ 2
def dhp : Bool := (List.range 64).all fun x =>
  pop x < 2 || supports.countP (fun c => eligible c x) ≥ pop x

def hullSlots : List Nat := [3,6,12,9]
def slotless : Bool := ([4,5] : List Nat).all fun c =>
  hullSlots.all fun e => !eligible supports[c]! e

def cycle : List (Nat × Nat) := [(9,3),(12,0),(17,5),(48,1),(34,4),(6,2)]
def validCycle : Bool := cycle.all fun (e,c) => eligible supports[c]! e

theorem witness_dhp : dhp=true := by decide
theorem witness_slotless : slotless=true := by decide
theorem witness_cycle : validCycle=true := by decide

#print axioms tail_rotation_legal
#print axioms reversed_branch_legal
#print axioms representative_count
#print axioms no_single_apex_count
#print axioms no_common_union_count
#print axioms no_apex_one_common_count
#print axioms no_shared_anchor_count
#print axioms bridge_component_count
#print axioms path_remains_closed
#print axioms witness_dhp
#print axioms witness_slotless
#print axioms witness_cycle
end TwoApexSlotless20
