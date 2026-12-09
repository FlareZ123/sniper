import Std

namespace ScatteredSmall53

-- Independent binary model GF(2)[X]/(X^5+X^2+1), bit encoding.
def xt (x : Nat) : Nat := if x &&& 16 = 0 then x <<< 1 else (x <<< 1) ^^^ 37

def mul (a b : Nat) : Nat := (List.range 5).foldl (fun (v, p) i =>
  ((if (b >>> i) &&& 1 = 1 then v ^^^ p else v), xt p)) (0,a) |>.1

def mul3 (a v : Nat) : Nat := mul a (v &&& 31) ||| (mul a ((v >>> 5) &&& 31) <<< 5) ||| (mul a ((v >>> 10) &&& 31) <<< 10)

def rows : List Nat := [1,32,1024,16882,28885,535,28339]

-- Eliminate from bit 14 down to bit 0; rank by greedily adding pivots.
def red (v : Nat) (basis : Array Nat) : Nat := (List.range 15).foldl (fun u i =>
  let j := 14-i
  if (u >>> j) &&& 1 = 1 then u ^^^ basis[j]! else u) v

def insert (basis : Array Nat) (v : Nat) : Array Nat :=
  let u := red v basis
  if u = 0 then basis else
    let j := (List.range 15).foldl (fun k i => if (u >>> i) &&& 1 = 1 then i else k) 0
    basis.set! j u

def rank (vs : List Nat) : Nat := (vs.foldl insert (Array.replicate 15 0)).foldl (fun n v => if v = 0 then n else n+1) 0

-- Absence of roots of all monic polynomials of degrees 1,2 suffices for degree 5.
-- Here verify that every nonzero field representative has a multiplicative inverse;
-- this directly proves the quotient ring is a field using its polynomial arithmetic.
def inverseOK (a : Nat) : Bool := (List.range 32).any fun b => mul a b == 1

def binaryRankOK (a : Nat) : Bool := rank (rows ++ rows.map (mul3 a)) == 14

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary_field : (List.range 31).all (fun i => inverseOK (i+1)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary_rank : rank rows = 7 := by decide

-- Chunk the actual 30 nonground scalars; no PGL orbit assumptions.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_2_6 : (List.range 5).all (fun j => binaryRankOK (j+2)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_7_11 : (List.range 5).all (fun j => binaryRankOK (j+7)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_12_16 : (List.range 5).all (fun j => binaryRankOK (j+12)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_17_21 : (List.range 5).all (fun j => binaryRankOK (j+17)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_22_26 : (List.range 5).all (fun j => binaryRankOK (j+22)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_27_31 : (List.range 5).all (fun j => binaryRankOK (j+27)) = true := by decide

#print axioms binary_field
#print axioms binary_rank
#print axioms rank_2_6
#print axioms rank_7_11
#print axioms rank_12_16
#print axioms rank_17_21
#print axioms rank_22_26
#print axioms rank_27_31
end ScatteredSmall53
