import Std

/- Exact finite residue checks for the arbitrary-degree odd-tree offset lemma.
   The tree induction and boundary-column lifting are mathematical prose. -/
namespace PaletteOddTree83

-- A code i in [0,8) gives one allowed value for each parent bit, of equal parity.
def val (i : Nat) (bit : Bool) : Nat :=
  (i / 2 + (if bit then 2 * (i % 2) else 0)) % 4

def multis : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, lo => ((List.range 8).filter (fun i => lo ≤ i)).flatMap
      (fun i => (multis n i).map (fun xs => i :: xs))

def bitsum (k mask : Nat) : Nat :=
  ((List.range k).filter (fun i => mask.testBit i)).length

def valid (kids : List Nat) (p mask : Nat) : Bool :=
  let s := bitsum kids.length mask
  (kids.zipIdx).all (fun (t,i) =>
    (s + p - (if mask.testBit i then 1 else 0)) % 4 != val t (mask.testBit i))

def residues (kids : List Nat) (p : Nat) : List Nat :=
  (((List.range (2^kids.length)).filter (valid kids p)).map
    (fun mask => bitsum kids.length mask % 4)).eraseDups

def parityCommon (kids : List Nat) : Bool :=
  (residues kids 0).any (fun a => (residues kids 1).any (fun b => a % 2 == b % 2))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_child_parity : (multis 2 0).all parityCommon = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_child_parity : (multis 4 0).all parityCommon = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem three_child_unique_failure :
    (multis 3 0).filter (fun kids => (residues kids 0).isEmpty) = [[1,2,2]] := by decide

-- For the unique bad root triple, each of its six entries is the sole blocker
-- of some assignment. Adding a different cavity value at any entry repairs it.
def blockers (kids : List Nat) (mask : Nat) : List Nat :=
  let s := bitsum kids.length mask
  ((kids.zipIdx).filter (fun (t,i) =>
    (s - (if mask.testBit i then 1 else 0)) % 4 == val t (mask.testBit i))).map Prod.snd

theorem unique_failure_entry_essential :
    (List.range 3).all (fun i => [false,true].all (fun b =>
      (List.range 8).any (fun mask => mask.testBit i == b && blockers [1,2,2] mask == [i]))) = true := by decide

theorem message_opposite : residues [2,2] 0 = [0] ∧ residues [2,2] 1 = [2] := by decide

theorem message_constant : residues [1,2] 0 = [1] ∧ residues [1,2] 1 = [1] := by decide

#print axioms two_child_parity
#print axioms four_child_parity
#print axioms three_child_unique_failure
#print axioms unique_failure_entry_essential
#print axioms message_opposite
#print axioms message_constant
end PaletteOddTree83
