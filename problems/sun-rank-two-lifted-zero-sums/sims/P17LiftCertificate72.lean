import Std
namespace P17LiftCertificate72
def p : Nat := 17
def X : Array (Nat × Nat) := #[(0,16),(16,3),(10,7),(9,7),(1,9),(15,9),(15,5),
  (4,7),(10,11),(8,5),(9,9),(0,5),(0,11),(7,7),
  (16,7),(14,7),(2,7),(8,7),(3,9),(1,7),(11,11)]
structure Row where
  i : Nat
  j : Nat
  k : Nat
  l : Nat
  weight : Nat
  rx : Nat
  ry : Nat
  deriving Repr, DecidableEq
def cert : List Row := [
  ⟨1,19,0,12,14,16,1⟩, ⟨11,11,0,12,3,0,1⟩, ⟨3,9,1,4,14,0,0⟩,
  ⟨3,17,2,13,3,0,0⟩, ⟨14,19,2,13,13,0,0⟩, ⟨5,16,4,14,1,0,0⟩,
  ⟨10,17,4,14,1,0,0⟩, ⟨11,12,4,14,7,1,0⟩, ⟨15,18,4,14,1,0,0⟩,
  ⟨10,10,5,18,8,0,0⟩, ⟨12,19,5,18,10,1,0⟩, ⟨11,19,2,9,14,1,0⟩,
  ⟨4,11,2,17,7,1,0⟩, ⟨14,16,2,17,14,0,0⟩, ⟨16,16,13,15,1,1,0⟩
]
def indicator (a b : Nat) : Nat := if a == b then 1 else 0
def coefficient (r : Row) (t : Nat) : Nat :=
  (indicator t r.i + indicator t r.j + 34 - indicator t r.k - indicator t r.l) % p
def xSum (i j : Nat) : Nat := (X[i]!).1 + (X[j]!).1
def ySum (i j : Nat) : Nat := (X[i]!).2 + (X[j]!).2
def carryMatches (a b r : Nat) : Bool :=
  if r == 16 then a == b + 17
  else if r == 1 then b == a + 17
  else if r == 0 then a == b
  else false
def rowValid (r : Row) : Bool :=
  xSum r.i r.j % p == xSum r.k r.l % p &&
  ySum r.i r.j % p == ySum r.k r.l % p &&
  carryMatches (xSum r.i r.j) (xSum r.k r.l) r.rx &&
  carryMatches (ySum r.i r.j) (ySum r.k r.l) r.ry
def coeffSum (t : Nat) : Nat :=
  cert.foldl (fun s r => s + r.weight * coefficient r t) 0 % p
def rhsX : Nat := cert.foldl (fun s r => s + r.weight * r.rx) 0 % p
def rhsY : Nat := cert.foldl (fun s r => s + r.weight * r.ry) 0 % p
def certValid : Bool :=
  X.size == 21 && cert.length == 15 &&
  cert.all rowValid &&
  (List.range 21).all (fun t => coeffSum t == 0) &&
  rhsX == 8 && rhsY == 0
example : certValid = true := by native_decide
#print axioms certValid
end P17LiftCertificate72
