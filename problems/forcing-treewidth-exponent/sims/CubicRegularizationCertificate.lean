import Std

/-! Finite certificate for the 18-vertex skew-forcing attachment.
    Index 9 means that no row is disabled. A sweep only adds colors;
    nine sweeps suffice for closure on nine targets. -/
namespace Agent38Cubic

def rowsL : Array Nat := #[50,50,194,140,289,260,280,137,69]
def rowsR : Array Nat := #[400,7,296,200,67,19,260,140,112]

def pop9 (s : Nat) : Nat :=
  (List.range 9).foldl (fun n i => if s.testBit i then n+1 else n) 0

def sweep (rows : Array Nat) (disabled : Nat) (seed : Nat) : Nat :=
  (List.range 9).foldl (fun blue i =>
    if i == disabled then blue else
      let white := rows[i]! &&& (511 ^^^ blue)
      if white != 0 && (white &&& (white-1)) == 0 then blue ||| white else blue) seed

def closure (rows : Array Nat) (disabled : Nat) (seed : Nat) : Nat :=
  (List.range 9).foldl (fun blue _ => sweep rows disabled blue) seed

def lower (rows : Array Nat) (port disabled bound : Nat) : Bool :=
  (List.range 512).all fun s =>
    if !s.testBit port && pop9 s < bound then
      closure rows disabled (s ||| (1 <<< port)) != 511
    else true

def upper (rows : Array Nat) (port disabled seed : Nat) : Bool :=
  pop9 seed == 2 && (closure rows disabled seed).testBit port &&
    closure rows 9 seed == 511

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lower_L : lower rowsL 6 9 2 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lower_R : lower rowsR 5 9 2 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem output_L : lower rowsL 6 5 3 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem output_R : lower rowsR 5 6 3 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem upper_L : upper rowsL 6 5 9 = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem upper_R : upper rowsR 5 6 3 = true := by decide

#print axioms lower_L
#print axioms lower_R
#print axioms output_L
#print axioms output_R
#print axioms upper_L
#print axioms upper_R
end Agent38Cubic
