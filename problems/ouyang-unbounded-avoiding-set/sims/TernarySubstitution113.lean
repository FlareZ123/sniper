import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TernarySubstitution113

structure State where
  suffix : List Nat
  phase : Nat
  bad : Bool
  deriving BEq, DecidableEq, Repr

def packet : List State := [
  ⟨[1,1,2,1,1,2,1,2,2], 2, false⟩,
  ⟨[1,1,2,1,1,2,2,2,2], 2, true⟩,
  ⟨[1,1,2,1,2,2,1,1,2], 2, false⟩,
  ⟨[1,1,2,1,2,2,1,2,2], 2, false⟩,
  ⟨[1,1,2,1,2,2,2,2,2], 2, true⟩,
  ⟨[1,1,2,2,1,2,2,2,2], 2, true⟩,
  ⟨[1,1,2,2,2,2,2,2,2], 2, true⟩,
  ⟨[1,2,1,1,2,1,2,2,1], 0, false⟩,
  ⟨[1,2,1,1,2,1,2,2,2], 0, true⟩,
  ⟨[1,2,1,1,2,2,2,2,2], 0, true⟩,
  ⟨[1,2,1,2,2,1,1,2,1], 0, false⟩,
  ⟨[1,2,1,2,2,1,1,2,2], 0, true⟩,
  ⟨[1,2,1,2,2,1,2,2,1], 0, false⟩,
  ⟨[1,2,1,2,2,1,2,2,2], 0, true⟩,
  ⟨[1,2,1,2,2,2,2,2,2], 0, true⟩,
  ⟨[1,2,2,1,1,2,1,1,2], 2, false⟩,
  ⟨[1,2,2,1,1,2,1,2,2], 2, false⟩,
  ⟨[1,2,2,1,1,2,2,1,2], 2, true⟩,
  ⟨[1,2,2,1,1,2,2,2,2], 2, true⟩,
  ⟨[1,2,2,1,2,2,1,1,2], 2, false⟩,
  ⟨[1,2,2,1,2,2,1,2,2], 2, false⟩,
  ⟨[1,2,2,1,2,2,2,2,2], 0, true⟩,
  ⟨[1,2,2,1,2,2,2,2,2], 2, true⟩,
  ⟨[1,2,2,2,2,2,2,2,2], 0, true⟩,
  ⟨[1,2,2,2,2,2,2,2,2], 2, true⟩,
  ⟨[2,1,1,2,1,1,2,1,2], 1, false⟩,
  ⟨[2,1,1,2,1,1,2,2,2], 1, true⟩,
  ⟨[2,1,1,2,1,2,2,1,1], 1, false⟩,
  ⟨[2,1,1,2,1,2,2,1,2], 1, false⟩,
  ⟨[2,1,1,2,1,2,2,2,2], 1, true⟩,
  ⟨[2,1,1,2,2,1,2,2,2], 1, true⟩,
  ⟨[2,1,1,2,2,2,2,2,2], 1, true⟩,
  ⟨[2,1,2,2,1,1,2,1,1], 1, false⟩,
  ⟨[2,1,2,2,1,1,2,1,2], 1, false⟩,
  ⟨[2,1,2,2,1,1,2,2,1], 1, true⟩,
  ⟨[2,1,2,2,1,1,2,2,2], 1, true⟩,
  ⟨[2,1,2,2,1,2,2,1,1], 1, false⟩,
  ⟨[2,1,2,2,1,2,2,1,2], 1, false⟩,
  ⟨[2,1,2,2,1,2,2,2,2], 1, true⟩,
  ⟨[2,1,2,2,2,2,2,2,2], 1, true⟩,
  ⟨[2,1,2,2,2,2,2,2,2], 2, true⟩,
  ⟨[2,2,1,1,2,1,1,2,1], 0, false⟩,
  ⟨[2,2,1,1,2,1,1,2,2], 0, true⟩,
  ⟨[2,2,1,1,2,1,2,2,1], 0, false⟩,
  ⟨[2,2,1,1,2,1,2,2,2], 0, true⟩,
  ⟨[2,2,1,1,2,2,1,2,2], 0, true⟩,
  ⟨[2,2,1,1,2,2,2,2,2], 0, true⟩,
  ⟨[2,2,1,2,2,1,1,2,1], 0, false⟩,
  ⟨[2,2,1,2,2,1,1,2,2], 0, true⟩,
  ⟨[2,2,1,2,2,1,2,2,1], 0, false⟩,
  ⟨[2,2,1,2,2,1,2,2,2], 0, true⟩,
  ⟨[2,2,1,2,2,2,2,2,2], 0, true⟩,
  ⟨[2,2,1,2,2,2,2,2,2], 1, true⟩,
  ⟨[2,2,2,2,2,2,2,2,2], 0, true⟩,
  ⟨[2,2,2,2,2,2,2,2,2], 1, true⟩,
  ⟨[2,2,2,2,2,2,2,2,2], 2, true⟩,
  ⟨[3], 1, false⟩,
  ⟨[3,2], 2, false⟩,
  ⟨[3,2,1], 0, false⟩,
  ⟨[3,2,1,2], 1, false⟩,
  ⟨[3,2,1,2,2], 2, false⟩,
  ⟨[3,2,1,2,2,1], 0, false⟩,
  ⟨[3,2,1,2,2,1,1], 1, false⟩,
  ⟨[3,2,1,2,2,1,1,2], 2, false⟩,
  ⟨[3,2,1,2,2,1,1,2,1], 0, false⟩,
  ⟨[3,2,1,2,2,1,1,2,2], 0, true⟩,
  ⟨[3,2,1,2,2,1,2], 1, false⟩,
  ⟨[3,2,1,2,2,1,2,2], 2, false⟩,
  ⟨[3,2,1,2,2,1,2,2,1], 0, false⟩,
  ⟨[3,2,1,2,2,1,2,2,2], 0, true⟩,
  ⟨[3,2,1,2,2,2], 0, true⟩,
  ⟨[3,2,1,2,2,2,2], 1, true⟩,
  ⟨[3,2,1,2,2,2,2,2], 2, true⟩,
  ⟨[3,2,1,2,2,2,2,2,2], 0, true⟩,
  ⟨[3,2,2], 0, true⟩,
  ⟨[3,2,2,2], 1, true⟩,
  ⟨[3,2,2,2,2], 2, true⟩,
  ⟨[3,2,2,2,2,2], 0, true⟩,
  ⟨[3,2,2,2,2,2,2], 1, true⟩,
  ⟨[3,2,2,2,2,2,2,2], 2, true⟩,
  ⟨[3,2,2,2,2,2,2,2,2], 0, true⟩
]

def left (c : Nat) : Bool := c == 1 || c == 3
def right (c : Nat) : Bool := c == 2 || c == 3

-- Literal oriented edges; the order test prevents truncated Nat subtraction.
def edge (offsets word : List Nat) (i j : Nat) : Bool :=
  left (word[i]?.getD 0) && right (word[j]?.getD 0) &&
  decide (j ≤ i) && offsets.contains (i-j)

def matching (offsets word : List Nat) : Bool :=
  let positions := List.range word.length
  positions.all (fun i => decide (positions.countP (fun j => edge offsets word i j) ≤ 1)) &&
  positions.all (fun j => decide (positions.countP (fun i => edge offsets word i j) ≤ 1))

def offsets : List Nat := [0,1,3,9]

def successor (s : State) (c : Nat) : State :=
  let w := s.suffix ++ [c]
  ⟨w.drop (w.length-9), (s.phase+1)%3,
    s.bad || (s.phase == 1 && c != 2) || (s.phase == 2 && c != 1)⟩

def stateOK (s : State) : Bool :=
  decide (1 ≤ s.suffix.length ∧ s.suffix.length ≤ 9 ∧ s.phase < 3) &&
  matching offsets s.suffix &&
  (!(matching offsets (s.suffix ++ [3])) || (s.phase == 0 && !s.bad)) &&
  [1,2].all (fun c => !(matching offsets (s.suffix ++ [c])) ||
    packet.contains (successor s c))

def packetOK : Bool :=
  packet.length == 81 && packet.contains ⟨[3],1,false⟩ && packet.all stateOK

theorem packet_checked : packetOK = true := by decide

def binaryWords : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (binaryWords n).flatMap (fun w => [1,2].map (fun c => w ++ [c]))

-- A gap of length at most eight has at most seven interior symbols.
def shortBaseGapCheck : Bool :=
  (List.range 8).all (fun n => (binaryWords n).all (fun w =>
    !(matching [0,1,3] ([3] ++ w ++ [3]))))

theorem no_short_base_gap : shortBaseGapCheck = true := by decide

#print axioms packet_checked
#print axioms no_short_base_gap

end TernarySubstitution113
