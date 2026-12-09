import Std

namespace Partial2Defect43

-- Bit 2*r+d means terminal relation r (0 equal, 1 distinct), first parity d.
def bit (m r d : Nat) : Bool := m.testBit (2*r+d)
def mkMask (f : Nat → Nat → Bool) : Nat :=
  (if f 0 0 then 1 else 0) + (if f 0 1 then 2 else 0) +
  (if f 1 0 then 4 else 0) + (if f 1 1 then 8 else 0)
def compRel (a b r : Nat) : Bool :=
  if a == 1 && b == 1 then true else r == (a+b)%2

def series (x y k t : Nat) : Nat := mkMask fun r d =>
  ([0,1] : List Nat).any fun a => ([0,1] : List Nat).any fun b =>
    bit x a d && bit y b ((d+k+t)%2) && compRel a b r
def parallel (x y : Nat) : Nat := mkMask fun r d =>
  ([0,1] : List Nat).any fun b => bit x r b && bit y r ((d+b)%2)

structure State where
  connected : Bool
  direct : Bool
  mask : Nat
  deriving DecidableEq, Repr

def allowed : List State :=
  [5,10].map (State.mk false false) ++
  [7,11,12,13,14,15].map (State.mk true false) ++
  [6,7,9,11,12,13,14,15].map (State.mk true true)

def ser (x y : State) (k t : Nat) : State :=
  ⟨x.connected && y.connected, false, series x.mask y.mask k t⟩
def par (x y : State) : State :=
  ⟨x.connected || y.connected, x.direct || y.direct, parallel x.mask y.mask⟩

-- All 16 admitted states are closed for both internal mark parities.
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem series_table : allowed.all (fun x => allowed.all (fun y =>
  if x.connected || y.connected then
    ([0,1] : List Nat).all (fun k => ([0,1] : List Nat).all
      (fun t => allowed.contains (ser x y k t))) else true)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem parallel_table : allowed.all (fun x => allowed.all (fun y =>
  if x.direct && y.direct then true else allowed.contains (par x y))) = true := by decide

theorem terminal_table : allowed.all (fun x =>
  if x.connected then
    (bit x.mask 0 0 || bit x.mask 1 0) && (bit x.mask 0 1 || bit x.mask 1 1)
  else true) = true := by decide

theorem base_table : allowed.contains ⟨false,false,5⟩ = true ∧
  allowed.contains ⟨true,true,9⟩ = true := by decide

-- Verify the terminal-relation composition rule directly on three actual types.
theorem relation_table : ∀ a b r : Fin 2,
  compRel a.val b.val r.val = true ↔ ∃ x y z : Fin 3,
    (if x == y then 0 else 1) = a.val ∧
    (if y == z then 0 else 1) = b.val ∧
    (if x == z then 0 else 1) = r.val := by decide

#print axioms series_table
#print axioms parallel_table
#print axioms terminal_table
#print axioms base_table
#print axioms relation_table
end Partial2Defect43
