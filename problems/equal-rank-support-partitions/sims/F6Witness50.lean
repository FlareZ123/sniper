import Std

/-! A small, kernel-checked arithmetic companion for Agent42's 10x10 rank-six witness.
It verifies the four integer row dependencies, an odd 6x6 minor, and all 63
nonempty XOR combinations of the six selected rows. It is not a formalization of
the support-partition search or of the all-order upper bound. -/

def witnessRows : List (List Int) :=
  [[0,0,0,0,0,0,1,1,1,1],
   [0,0,1,0,0,0,1,0,1,0],
   [1,1,1,1,0,0,1,1,1,0],
   [0,0,1,1,0,1,0,0,0,0],
   [0,1,0,1,0,0,0,1,1,1],
   [0,1,1,1,0,0,0,0,1,0],
   [1,0,1,0,1,1,1,0,0,0],
   [1,1,0,0,1,0,0,0,0,0],
   [0,0,0,0,1,1,0,0,0,1],
   [0,1,0,0,1,0,0,0,1,1]]

def witnessBasisRows : List (List Int) :=
  [witnessRows[0]!, witnessRows[1]!, witnessRows[2]!,
   witnessRows[3]!, witnessRows[4]!, witnessRows[6]!]

def rowCombination (coeffs : List Int) (rows : List (List Int)) : List Int :=
  (List.range 10).map (fun j =>
    (coeffs.zip rows).foldl (fun acc p => acc + p.1 * p.2[j]!) 0)

theorem witness_row6_dependency :
    rowCombination [-1,1,0,0,1,0] witnessBasisRows = witnessRows[5]! := by decide

theorem witness_row8_dependency :
    rowCombination [-1,0,0,-1,1,1] witnessBasisRows = witnessRows[7]! := by decide

theorem witness_row9_dependency :
    rowCombination [0,0,-1,0,1,1] witnessBasisRows = witnessRows[8]! := by decide

theorem witness_row10_dependency :
    rowCombination [-1,1,-1,-1,2,1] witnessBasisRows = witnessRows[9]! := by decide

def rowMask (row : List Int) : Nat :=
  (List.range 10).foldl
    (fun acc j => if row[j]! = 1 then acc + 2^j else acc) 0

def witnessBasisMasks : List Nat := witnessBasisRows.map rowMask

theorem witness_basis_masks_match :
    witnessBasisMasks = [960,324,463,44,906,117] := by decide

def xorSubset (s : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => Nat.xor (if Nat.testBit s 0 then x else 0) (xorSubset (s / 2) xs)

def basisXor (s : Fin 64) : Nat := xorSubset s.val witnessBasisMasks

theorem rank_six_witness_rows_are_F2_independent :
    ∀ s : Fin 64, basisXor s = 0 → s.val = 0 := by decide

def eraseAt {α : Type} (xs : List α) (j : Nat) : List α :=
  xs.take j ++ xs.drop (j + 1)

def detAux : Nat → List (List Int) → Int
  | 0, row :: _ => row[0]!
  | 0, [] => 0
  | _ + 1, [] => 0
  | n + 1, row :: tail =>
      (List.range (n + 2)).foldl
        (fun acc j =>
          acc + (if j % 2 = 0 then 1 else -1) * row[j]! *
            detAux n (tail.map (fun r => eraseAt r j))) 0

def rankSixMinor : List (List Int) :=
  [[0,0,0,0,0,1],
   [0,0,1,0,0,1],
   [1,1,1,1,0,1],
   [0,0,1,1,0,0],
   [0,1,0,1,0,1],
   [1,0,1,0,1,0]]

theorem rank_six_witness_has_odd_six_minor : detAux 5 rankSixMinor = 1 := by decide

#print axioms witness_row6_dependency
#print axioms witness_row8_dependency
#print axioms witness_row9_dependency
#print axioms witness_row10_dependency
#print axioms rank_six_witness_rows_are_F2_independent
#print axioms rank_six_witness_has_odd_six_minor
