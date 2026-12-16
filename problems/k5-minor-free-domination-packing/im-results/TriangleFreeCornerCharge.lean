import Lean

/-
Finite corner model for the factor-four theorem for triangle-free G.
0 = no good actual triangle; 1 = SSS triangle, charge 1/3;
3 = SSO triangle at its unique S-S corner, charge 1.
A certificate is either disjoint good pairs leaving an original neighbor,
or a cyclic partition of all endpoints into at most three coverable groups.
Only the finite combinatorial model is formalized here.
-/
namespace CornerCharge

def words : Nat -> List (List Nat)
  | 0 => [[]]
  | n+1 => (words n).flatMap (fun w => [0::w, 1::w, 3::w])

def corner (w : List Nat) (i : Nat) : Nat := w[i % w.length]!

def good (w : List Nat) (i : Nat) : Bool := corner w i != 0

def oedge (w : List Nat) (i : Nat) : Bool := corner w i == 3

-- A subset of cyclic edges with no shared endpoints.
def pairCert (w : List Nat) (mask : Nat) : Bool :=
  let d := w.length
  let sel := (List.range d).filter (fun i => mask.testBit i)
  decide (sel.length >= d - 4 ∧ 2 * sel.length < d) &&
  sel.all (fun i => good w i && !(mask.testBit ((i+1) % d)))

def groupOK (w : List Nat) (start size : Nat) : Bool :=
  match size with
  | 2 => good w start
  | 3 => oedge w start && oedge w (start+1)
  | _ => false

def groupsOK (w : List Nat) (start : Nat) (sizes : List Nat) : Bool :=
  match sizes with
  | [] => true
  | s::rest => groupOK w start s && groupsOK w (start+s) rest

def blockCert (w : List Nat) : Bool :=
  let d := w.length
  let sizes := if d == 8 then [[2,3,3],[3,2,3],[3,3,2]]
               else if d == 9 then [[3,3,3]] else []
  (List.range d).any (fun i => sizes.any (groupsOK w i))

def check (w : List Nat) : Bool :=
  w.sum <= 3 * (2*w.length - 10) ||
  if w.length <= 7 then (List.range (2^w.length)).any (pairCert w)
  else blockCert w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_corner_charge : ([5,6,7,8,9] : List Nat).all
    (fun d => (words d).all check) = true := by native_decide

#print axioms finite_corner_charge
#eval ([5,6,7,8,9] : List Nat).map (fun d => (words d).length)
#eval ([5,6,7,8,9] : List Nat).map (fun d =>
  ((words d).filter (fun w => w.sum > 3 * (2*d-10))).length)
end CornerCharge
