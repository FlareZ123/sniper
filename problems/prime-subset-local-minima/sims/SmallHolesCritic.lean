import Std

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (true :: ·) ++ (masks n).map (false :: ·)

def sumMask : List Nat → List Bool → Nat
  | [], _ => 0
  | a::as, b::bs => (if b then a else 0) + sumMask as bs
  | _, _ => 0

def absDiff (a b : Nat) : Nat := if a ≤ b then b-a else a-b

def flipAt : List Bool → Nat → List Bool
  | [], _ => []
  | b::bs, 0 => (!b)::bs
  | b::bs, i+1 => b :: flipAt bs i

def strictLocalB (ws : List Nat) (n : Nat) (bits : List Bool) : Bool :=
  (List.range ws.length).all (fun i =>
    absDiff (sumMask ws (flipAt bits i)) n > absDiff (sumMask ws bits) n)

def countLocal (ws : List Nat) (n : Nat) : Nat :=
  ((masks ws.length).filter (fun bits => strictLocalB ws n bits)).length

def localSums (ws : List Nat) (n : Nat) : List Nat :=
  ((masks ws.length).filter (fun bits => strictLocalB ws n bits)).map (sumMask ws)

theorem small_hole_counts :
    countLocal [3,5,7,11,13,17] 1 = 1 ∧
    countLocal [3,5,7,11,13,17] 2 = 1 ∧
    countLocal [3,5,7,11,13,17] 4 = 3 ∧
    countLocal [3,5,7,11,13,17] 6 = 3 ∧
    countLocal [3,5,7,11,13,17] 9 = 5 := by
  decide

theorem small_hole_local_sums :
    localSums [3,5,7,11,13,17] 1 = [0] ∧
    localSums [3,5,7,11,13,17] 2 = [3] ∧
    localSums [3,5,7,11,13,17] 4 = [3,5,7] ∧
    localSums [3,5,7,11,13,17] 6 = [5,7,11] ∧
    localSums [3,5,7,11,13,17] 9 = [8,10,11,13,17] := by
  decide

#print axioms small_hole_counts
#print axioms small_hole_local_sums
