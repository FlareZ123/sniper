import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace ChuPositive66

def B : Nat := 128
def mask : Nat := 2^B-1
def l : Nat := 0x9d8c14d5c9d961184676f1126987d62c
def r : Nat := 0x1481f491594406255ca689dbbe439728
def lc : Nat := mask ^^^ l
def rc : Nat := mask ^^^ r

def sumMask (a b : Nat) : Nat :=
  (List.range B).foldl (fun acc x => if a.testBit x then acc ||| (b <<< x) else acc) 0

def missing (a b : Nat) : List Nat :=
  (List.range B).filter (fun i => !(sumMask a b).testBit i)

def bridge (a : Nat) : Bool :=
  (List.range 65).all (fun i => (sumMask a a).testBit (128+i))

def early (a : Nat) : Nat := ((List.range 65).filter a.testBit).length

theorem masks_in_range : l < 2^B ∧ r < 2^B := by decide

theorem seed_first : missing l l = [0,1,2,3,9] ∧
    missing r r = [0,1,2,3,4,5,7,9] ∧ missing l r = [0,1,2,3,4,9,16] := by decide

theorem seed_second : missing lc lc = [3] ∧
    missing rc rc = [] ∧ missing lc rc = [16] := by decide

theorem bridges : bridge l = true ∧ bridge r = true ∧
    bridge lc = true ∧ bridge rc = true := by decide

theorem early_counts : early l = 31 ∧ early r = 34 ∧
    early lc = 34 ∧ early rc = 31 := by decide

theorem survival (s a bad : Nat) (hs : 3*a ≤ s) (hb : 8*bad ≤ s-a) :
    s-2*a ≤ 4*((s-2*a+1)/2-bad) := by omega

theorem base_failure_lt_cent :
    400*(384*4^64 + 8*3^64*2^31) < 2^31*4^64 := by decide

#print axioms masks_in_range
#print axioms seed_first
#print axioms seed_second
#print axioms bridges
#print axioms early_counts
#print axioms survival
#print axioms base_failure_lt_cent
end ChuPositive66
