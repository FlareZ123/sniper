import ShortBadLiftModel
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
  deriving Repr, DecidableEq, Inhabited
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
def rigidityOthers : Array (Array Nat) := #[
  #[1,2,3,4,5], #[0,2,3,4,5], #[0,1,3,4,5], #[0,1,2,4,5],
  #[0,1,2,3,5], #[0,1,2,3,4], #[0,1,3,4,8], #[0,1,2,4,18],
  #[0,1,2,5,11], #[0,1,3,4,12], #[0,1,2,5,19], #[0,1,2,5,8],
  #[0,1,2,3,14], #[0,1,2,5,18], #[0,1,2,3,12], #[0,1,2,8,19],
  #[0,1,3,5,10], #[0,1,2,8,13], #[0,1,2,4,7], #[0,1,2,5,10],
  #[0,1,3,5,11]
]
def pairComplements : Array (Array Nat) := #[
  #[2,3,6,11], #[1,2,3,14], #[0,2,7,18], #[0,1,5,18], #[0,1,5,18],
  #[0,1,3,10], #[0,1,8,9], #[0,1,3,10], #[0,1,3,10], #[0,1,2,13],
  #[0,1,2,13], #[0,3,7,18], #[0,1,8,13], #[0,1,8,13], #[0,1,7,8]
]
def sumX (indices : List Nat) : Nat :=
  indices.foldl (fun s i => s + (X[i]!).1) 0 % p
def sumY (indices : List Nat) : Nat :=
  indices.foldl (fun s i => s + (X[i]!).2) 0 % p
def rigidityWitnessValid : Bool :=
  rigidityOthers.size == 21 &&
  (List.range 21).all (fun i =>
    let os := rigidityOthers[i]!.toList
    os.length == 5 && os.Nodup && !(os.contains i) &&
    sumX (i :: os) == 0 && sumY (i :: os) == 0)
def pairComplementValid : Bool :=
  pairComplements.size == cert.length &&
  (List.range cert.length).all (fun n =>
    let r : Row := cert[n]!
    let c := pairComplements[n]!.toList
    c.length == 4 && c.Nodup &&
    !(c.contains r.i) && !(c.contains r.j) &&
    !(c.contains r.k) && !(c.contains r.l) &&
    sumX ([r.i,r.j] ++ c) == 0 && sumY ([r.i,r.j] ++ c) == 0 &&
    sumX ([r.k,r.l] ++ c) == 0 && sumY ([r.k,r.l] ++ c) == 0)
def certValid : Bool :=
  X.size == 21 && cert.length == 15 &&
  cert.all rowValid && rigidityWitnessValid && pairComplementValid &&
  (List.range 21).all (fun t => coeffSum t == 0) &&
  rhsX == 8 && rhsY == 0
example : certValid = true := by native_decide
/-- The repository's swap-rigidity lemma turns equal short-bad pattern sums
    into equality of the occurrence carries modulo p. -/
theorem swapCarriesFromShortBadModel (prime : Int) (hprime : prime ≠ 0)
    (b₁ b₂ : ShortBadLiftModel.V)
    (h : ShortBadLiftModel.zmod (prime * prime)
      (ShortBadLiftModel.scale prime (ShortBadLiftModel.vsub b₁ b₂))) :
    ShortBadLiftModel.zmod prime (ShortBadLiftModel.vsub b₁ b₂) :=
  ShortBadLiftModel.swap_carries_equal hprime b₁ b₂ h
#print axioms certValid
#print axioms swapCarriesFromShortBadModel
end P17LiftCertificate72
