import Std

/-! Concrete kernel replay for the order-four tensor disk over F_4.
Elements of F_4 are 0,1,a,1+a encoded by 0,1,2,3; a^2=a+1.
A word of length four in x,y is encoded by a 4-bit mask of x positions.
Translation acts on the four factor labels F_2^2 by xor. In characteristic
2 every Koszul sign is +1, so vertical/horizontal parity is immaterial.
The chain gives explicit lifts of the degree-four diagonal to the nonzero
degree-zero diagonal, for the first potentially nonzero d_4. -/
namespace Agent39Disk

abbrev Vec := List Nat

def mul4 (a b : Nat) : Nat :=
  ([[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]][a]!).getD b 0

def basis (coeffs : List (Nat × Nat)) : Vec :=
  (List.range 16).map fun j =>
    coeffs.foldl (fun c e => if e.1 = j then c ^^^ e.2 else c) 0

def translated (m i : Nat) : Nat :=
  (List.range 4).foldl (fun r j => if m.testBit j then r + 2^(j ^^^ i) else r) 0

def u (v : Vec) : Vec :=
  (List.range 16).map fun j =>
    -- (g1-1) + a (g2-1); both g_i are involutions.
    v.getD (translated j 1) 0 ^^^ v.getD j 0 ^^^
      mul4 2 (v.getD (translated j 2) 0 ^^^ v.getD j 0)

def d (v : Vec) : Vec :=
  (List.range 16).map fun j =>
    (List.range 4).foldl (fun r i =>
      if j.testBit i then r else r ^^^ v.getD (j+2^i) 0) 0

def w4 := basis [(15,1)]
def w3 := basis [(7,3),(11,3)]
def w2 := basis [(5,3),(6,1)]
def w1 := basis [(1,1)]
def w0 := basis [(0,1)]
def zero := basis []

theorem diagonalCycle : u w4 = zero := by decide
theorem firstLift : u w3 = d w4 := by decide
theorem secondLift : u w2 = d w3 := by decide
theorem thirdLift : u w1 = d w2 := by decide
theorem lastDifferential : d w1 = w0 := by decide
theorem bottomCycle : u w0 = zero := by decide
theorem nonzeroBottom : w0 ≠ zero := by decide

-- All input basis vectors have u^2=0, d^2=0, and ud=du.
-- These are matrix-column checks, not a proof of the general orbit lemma.
def columns := (List.range 16).map fun j => basis [(j,1)]
theorem uNilpotentColumns : columns.all (fun v => u (u v) == zero) = true := by decide
theorem dNilpotentColumns : columns.all (fun v => d (d v) == zero) = true := by decide
theorem commuteColumns : columns.all (fun v => u (d v) == d (u v)) = true := by decide

#print axioms diagonalCycle
#print axioms firstLift
#print axioms secondLift
#print axioms thirdLift
#print axioms lastDifferential
#print axioms bottomCycle
#print axioms nonzeroBottom
#print axioms uNilpotentColumns
#print axioms dNilpotentColumns
#print axioms commuteColumns
end Agent39Disk
