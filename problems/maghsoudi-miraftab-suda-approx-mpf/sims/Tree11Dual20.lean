import Std

set_option maxRecDepth 8192

namespace Tree11Dual20

/-- Zero-based row-major upper-triangle edge index on K11. -/
def edgeIndex (i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  a * (21-a) / 2 + (b-a-1)

def adj (mask i j : Nat) : Bool :=
  i != j && mask.testBit (edgeIndex i j)

/-- Coefficients over F2 of the literal anticommutator equation
    (BC+CB)[i,j]=1 for the undirected C-edge variables. -/
def wedgeCoeffRow (bmask i j : Nat) : Nat :=
  (List.range 11).foldl (fun acc k =>
    if k == i || k == j then acc
    else
      let a := if adj bmask i k then Nat.shiftLeft 1 (edgeIndex k j) else 0
      let b := if adj bmask j k then Nat.shiftLeft 1 (edgeIndex k i) else 0
      Nat.xor acc (Nat.xor a b)) 0

def combineSelectedRows (bmask cert : Nat) : Nat :=
  (List.range 11).foldl (fun acc i =>
    (List.range 11).foldl (fun acc j =>
      if i < j && cert.testBit (edgeIndex i j)
      then Nat.xor acc (wedgeCoeffRow bmask i j)
      else acc) acc) 0

/-- Edge-disjointness from the zero diagonal excludes B-edges as C variables. -/
def freeMask (bmask : Nat) : Nat :=
  Nat.xor (Nat.shiftLeft 1 55 - 1) bmask

def oddSelected (cert : Nat) : Bool :=
  (List.range 55).foldl (fun p e => xor p (cert.testBit e)) false

/-- Selected equations have odd RHS parity but their free-variable coefficient
    XOR vanishes, an explicit contradiction to a binary second factor. -/
def dualCertificate (bmask cert : Nat) : Bool :=
  (Nat.land (combineSelectedRows bmask cert) (freeMask bmask) == 0) &&
    oddSelected cert

/-- Each theorem evaluates every C coefficient, not only a scalar parity. -/
theorem tree57 : dualCertificate 4544281692341777 17601065822376 = true := by decide
theorem tree140 : dualCertificate 738888994264609 2427722968601765 = true := by decide
theorem tree147 : dualCertificate 4538801179858593 1168777422848 = true := by decide
theorem tree162 : dualCertificate 18055080440239377 1407413894816256 = true := by decide

end Tree11Dual20
