import Std

namespace DowkerExtremal104

-- Exact scalar constraints coming from a facial bipartite RP2 support.
-- Use twice the number of distinct co-neighbor pairs, so no division appears.
theorem equalSideLower (n : Nat) (hn : 4 <= n)
    (h : 8*n - 10 <= n*(n-1)) : 8 <= n := by
  by_cases hb : 8 <= n
  · exact hb
  · have hcases : n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by omega
    rcases hcases with h4 | h5 | h6 | h7 <;> subst n <;> omega

theorem unequalSideLower (b : Nat) (hb : 3 <= b)
    (h : 8*b - 12 <= b*(b-1)) : 8 <= b := by
  by_cases hh : 8 <= b
  · exact hh
  · have hcases : b = 3 ∨ b = 4 ∨ b = 5 ∨ b = 6 ∨ b = 7 := by omega
    rcases hcases with h3 | h4 | h5 | h6 | h7 <;> subst b <;> omega

-- The three common-neighbor pairs in the equal-side order-16 obstruction
-- would force three columns to receive pairwise different binary block labels.
theorem threeCannotSplit (x y z : Bool) :
    ¬ (x ≠ y ∧ y ≠ z ∧ x ≠ z) := by
  cases x <;> cases y <;> cases z <;> decide

-- The port-balance equation for exactly four cubic defects.
theorem projectiveProfiles (a b x y : Nat) (hab : b <= a)
    (hxy : x + y = 4) (hdeg : 4*a + y = 4*b + x) :
    (a = b ∧ x = 2 ∧ y = 2) ∨ (a = b+1 ∧ x = 4 ∧ y = 0) := by omega

-- Exact lower bounds for the two types of grid-glide quotient.
-- Here the positive integers p, q are the axial displacement and the
-- transverse lattice period. Parity is encoded separately in the proof text.
theorem axialKleinLower (p q : Nat) (hp : 5 <= p) (hq : 6 <= q) :
    30 <= p*q := by
  calc
    30 = 5*6 := rfl
    _ <= p*6 := Nat.mul_le_mul_right 6 hp
    _ <= p*q := Nat.mul_le_mul_left p hq

theorem diagonalKleinLower (p q : Nat) (hp : 6 <= p) (hq : 3 <= q) :
    18 <= p*q := by
  calc
    18 = 6*3 := rfl
    _ <= p*3 := Nat.mul_le_mul_right 3 hp
    _ <= p*q := Nat.mul_le_mul_left p hq

-- Literal graph on 9 row vertices and 8 column vertices, in the normal
-- form proved in the manuscript. Low bits are columns a,b,c,d,e,f,g,h.
def masks : List Nat := [7,11,112,176,85,153,166,106,204]

def adj (i : Fin 9) (j : Fin 8) : Bool := (masks.getD i.val 0).testBit j.val

def allRows : List (Fin 9) := List.finRange 9

def allCols : List (Fin 8) := List.finRange 8

def rowDegree (i : Fin 9) : Nat := (allCols.filter (adj i)).length

def colDegree (j : Fin 8) : Nat := (allRows.filter (fun i => adj i j)).length

def rowCodegree (i k : Fin 9) : Nat := (allCols.filter (fun j => adj i j && adj k j)).length

def colCodegree (j l : Fin 8) : Nat := (allRows.filter (fun i => adj i j && adj i l)).length

-- A square is represented by its two distinct rows and columns. Each is
-- counted once. This definition uses *all* graph squares, not a selected list.
def squares : List (Fin 9 × Fin 9 × Fin 8 × Fin 8) :=
  allRows.flatMap fun i => allRows.flatMap fun k =>
  allCols.flatMap fun j => allCols.filterMap fun l =>
    if i < k && j < l && adj i j && adj i l && adj k j && adj k l
    then some (i,k,j,l) else none

def edgeFaces (i : Fin 9) (j : Fin 8) : Nat :=
  (squares.filter fun (r,s,c,d) => (r == i || s == i) && (c == j || d == j)).length

def edges : Nat := (allRows.map rowDegree).sum

-- Check the exact graph: 4 cubic rows, 5 quartic rows, all columns quartic,
-- 16 squares, 32 edges, and each incident edge in exactly two distinct squares.
theorem literalDegrees : ∀ i : Fin 9, rowDegree i = if i.val < 4 then 3 else 4 := by decide

theorem literalColumnDegrees : ∀ j : Fin 8, colDegree j = 4 := by decide

theorem literalRowCodegree : ∀ i k : Fin 9, i ≠ k → rowCodegree i k ≤ 2 := by decide

theorem literalColCodegree : ∀ j l : Fin 8, j ≠ l → colCodegree j l ≤ 2 := by decide

theorem literalEdges : edges = 32 := by decide

theorem literalSquares : squares.length = 16 := by decide

set_option maxHeartbeats 0 in
theorem literalEdgeFaces : ∀ i : Fin 9, ∀ j : Fin 8, adj i j = true → edgeFaces i j = 2 := by decide

-- All row vertices co-neighbor row 4, so the incidence graph is connected
-- (all column vertices have positive degree). The exceptional row itself
-- is connected to its adjacent columns.
theorem literalConnectivity : ∀ i : Fin 9, i ≠ 4 → 0 < rowCodegree i 4 := by decide

-- The actual Euler identity V-E+F = 1, expressed without Nat subtraction.
theorem literalEuler : 9+8+squares.length = edges+1 := by decide

-- Every column meets the cubic ports in at most one of the two pairs.
-- This is exactly the port-intersection property used in regular padding.
theorem portPairs : ∀ i k : Fin 9, ∀ j : Fin 8,
    i.val < 4 → k.val < 4 → adj i j = true → adj k j = true →
    i.val / 2 = k.val / 2 := by decide

theorem portPairCodegrees : rowCodegree 0 1 = 2 ∧ rowCodegree 2 3 = 2 := by decide

-- Literal correspondence with the frozen A14 high-bit witness, converted
-- here to low-bit column convention. The maps are explicit permutations.
def a14Masks : List Nat := [15,51,60,212,232,73,81,134,162]
def rowMap : List Nat := [5,6,7,8,0,1,4,3,2]
def colMap : List Nat := [0,6,3,4,1,7,2,5]

theorem rowMapPermutation : rowMap.Nodup ∧ ∀ x : Fin 9, x.val ∈ rowMap := by decide

theorem colMapPermutation : colMap.Nodup ∧ ∀ x : Fin 8, x.val ∈ colMap := by decide

theorem witnessIsomorphism : ∀ i : Fin 9, ∀ j : Fin 8,
    adj i j = (a14Masks.getD (rowMap.getD i.val 0) 0).testBit (colMap.getD j.val 0) := by decide

#print axioms equalSideLower
#print axioms unequalSideLower
#print axioms threeCannotSplit
#print axioms projectiveProfiles
#print axioms axialKleinLower
#print axioms diagonalKleinLower
#print axioms literalDegrees
#print axioms literalColumnDegrees
#print axioms literalRowCodegree
#print axioms literalColCodegree
#print axioms literalEdges
#print axioms literalSquares
#print axioms literalEdgeFaces
#print axioms literalConnectivity
#print axioms literalEuler
#print axioms portPairs
#print axioms portPairCodegrees
#print axioms rowMapPermutation
#print axioms colMapPermutation
#print axioms witnessIsomorphism

end DowkerExtremal104
