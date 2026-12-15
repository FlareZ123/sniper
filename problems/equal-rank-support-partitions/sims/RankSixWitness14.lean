import Std

namespace RankSixWitness14

def rows : List Nat := [960,324,463,44,906,270,117,19,560,786]
def cols : List Nat := [196,692,110,60,960,328,71,21,567,785]

-- A subspace of F_2^10 is represented by its 1024-bit characteristic mask.
def extendSpan (w x : Nat) : Nat :=
  if Nat.testBit w x then w else
    (List.range 1024).foldl (fun acc y =>
      if Nat.testBit w y then Nat.lor acc (Nat.shiftLeft 1 (Nat.xor y x)) else acc) w

def span (xs : List Nat) : Nat := xs.foldl extendSpan 1

def card (w : Nat) : Nat :=
  (List.range 1024).foldl (fun n i => if Nat.testBit w i then n+1 else n) 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem row_span_size : card (span rows) = 64 := by decide
theorem col_span_size : card (span cols) = 64 := by decide

def basisRows : List Nat := [960,324,463,44,906,117]
def basisCols : List Nat := [0,1,2,3,4,6]
def entry (r c : Nat) : Int := if Nat.testBit r c then 1 else 0

def minorRows (rs : List (List Int)) (j : Nat) : List (List Int) :=
  rs.map (fun r => r.take j ++ r.drop (j+1))

-- Laplace expansion along the first row.
def detAux : Nat -> List (List Int) -> Int
  | 0, _ => 1
  | _ + 1, [] => 1
  | n + 1, row :: tail =>
    (List.range row.length).foldl (fun acc j =>
      acc + (if j % 2 == 0 then row.getD j 0 else -(row.getD j 0)) * detAux n (minorRows tail j)) 0

def basisMatrix : List (List Int) := basisRows.map (fun r => basisCols.map (entry r))

theorem basis_minor_det : detAux 6 basisMatrix = 1 := by decide

def rowLinear (coeffs : List Int) (j : Nat) : Int :=
  (List.range 6).foldl (fun s i => s + (if Nat.testBit (basisRows.getD i 0) j then coeffs.getD i 0 else 0)) 0

def dependency (target : Nat) (coeffs : List Int) : Bool :=
  (List.range 10).all (fun j => rowLinear coeffs j == entry target j)

theorem dependency_r6 : dependency 270 [-1,1,0,0,1,0] = true := by decide
theorem dependency_r8 : dependency 19 [-1,0,0,-1,1,1] = true := by decide
theorem dependency_r9 : dependency 560 [0,0,-1,0,1,1] = true := by decide
theorem dependency_r10 : dependency 786 [-1,1,-1,-1,2,1] = true := by decide

theorem dependency_r6_pointwise (j : Nat) (hj : j ∈ List.range 10) :
    rowLinear [-1,1,0,0,1,0] j = entry 270 j := by
  have h : (List.range 10).all (fun i => rowLinear [-1,1,0,0,1,0] i == entry 270 i) = true := by decide
  exact beq_iff_eq.mp ((List.all_eq_true.mp h) j hj)

theorem dependency_r8_pointwise (j : Nat) (hj : j ∈ List.range 10) :
    rowLinear [-1,0,0,-1,1,1] j = entry 19 j := by
  have h : (List.range 10).all (fun i => rowLinear [-1,0,0,-1,1,1] i == entry 19 i) = true := by decide
  exact beq_iff_eq.mp ((List.all_eq_true.mp h) j hj)

theorem dependency_r9_pointwise (j : Nat) (hj : j ∈ List.range 10) :
    rowLinear [0,0,-1,0,1,1] j = entry 560 j := by
  have h : (List.range 10).all (fun i => rowLinear [0,0,-1,0,1,1] i == entry 560 i) = true := by decide
  exact beq_iff_eq.mp ((List.all_eq_true.mp h) j hj)

theorem dependency_r10_pointwise (j : Nat) (hj : j ∈ List.range 10) :
    rowLinear [-1,1,-1,-1,2,1] j = entry 786 j := by
  have h : (List.range 10).all (fun i => rowLinear [-1,1,-1,-1,2,1] i == entry 786 i) = true := by decide
  exact beq_iff_eq.mp ((List.all_eq_true.mp h) j hj)

#print axioms row_span_size
#print axioms basis_minor_det
#print axioms dependency_r6_pointwise
end RankSixWitness14
