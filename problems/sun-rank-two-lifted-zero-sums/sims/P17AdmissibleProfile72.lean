import ShortBadLiftModel
namespace P17AdmissibleProfile72

def p : Nat := 17
def X : Array (Nat × Nat) := #[
  (3,11),(11,11),(2,5),(6,1),(7,7),(9,13),(2,7),(16,3),(6,9),(4,5),
  (16,1),(14,5),(15,13),(12,1),(0,9),(9,3),(7,9),(15,3),(3,5),(8,7),(4,11)
]

structure Row where
  indices : List Nat
  weight : Nat
  sx : Nat
  sy : Nat
  rhsX : Nat
  rhsY : Nat
  deriving Repr

def rows : List Row := [
  ⟨[0,2,3,4,10,14],1,34,34,15,15⟩,
  ⟨[0,2,3,5,10,17],15,51,34,14,15⟩,
  ⟨[0,2,3,10,18,20],15,34,34,15,15⟩,
  ⟨[0,2,3,11,14,15],7,34,34,15,15⟩,
  ⟨[0,2,4,7,11,15],12,51,34,14,15⟩,
  ⟨[0,2,5,10,13,15],2,51,34,14,15⟩,
  ⟨[0,2,6,15,17,18],1,34,34,15,15⟩,
  ⟨[0,2,7,10,11,14],5,51,34,14,15⟩,
  ⟨[0,2,9,10,14,15],4,34,34,15,15⟩,
  ⟨[0,2,10,11,13,20],2,51,34,14,15⟩,
  ⟨[0,2,10,11,15,16],4,51,34,14,15⟩,
  ⟨[0,3,6,9,13,16],13,34,34,15,15⟩,
  ⟨[0,4,6,10,11,15],3,51,34,14,15⟩,
  ⟨[0,4,11,15,17,18],1,51,34,14,15⟩
]

def rigidityWitnesses : List (List Nat) := [
  [0,1,10,11,15,17], [0,1,10,11,15,17], [0,2,3,4,10,14],
  [0,2,3,4,10,14], [0,2,3,4,10,14], [0,2,3,5,10,17],
  [0,2,6,15,17,18], [0,2,4,7,11,15], [0,2,7,8,15,17],
  [0,2,9,10,14,15], [0,1,10,11,15,17], [0,1,10,11,15,17],
  [0,2,3,10,12,15], [0,2,5,10,13,15], [0,2,3,4,10,14],
  [0,1,10,11,15,17], [0,2,10,11,15,16], [0,1,10,11,15,17],
  [0,2,3,10,18,20], [0,2,4,10,17,19], [0,2,3,10,18,20]
]

def sumX (ids : List Nat) : Nat :=
  ids.foldl (fun s i => s + (X[i]!).1) 0
def sumY (ids : List Nat) : Nat :=
  ids.foldl (fun s i => s + (X[i]!).2) 0

def supportValid : Bool :=
  X.size == 21 && decide X.toList.Nodup &&
  X.toList.all (fun z => z.1 < p && z.2 < p && z != (0,0))

def rigidityValid : Bool :=
  rigidityWitnesses.length == 21 &&
  (List.range 21).all (fun i =>
    let ids := rigidityWitnesses[i]!
    ids.length == 6 && decide ids.Nodup && ids.contains i &&
    sumX ids % p == 0 && sumY ids % p == 0)

def rowValid (r : Row) : Bool :=
  r.indices.length == 6 && decide r.indices.Nodup &&
  sumX r.indices == r.sx && sumY r.indices == r.sy &&
  r.sx % p == 0 && r.sy % p == 0 &&
  r.rhsX == (p - ((r.sx / p) % p)) % p &&
  r.rhsY == (p - ((r.sy / p) % p)) % p

def coefficientSum (t : Nat) : Nat :=
  rows.foldl (fun s r => s + r.weight * r.indices.count t) 0 % p
def rhsSumX : Nat := rows.foldl (fun s r => s + r.weight * r.rhsX) 0 % p
def rhsSumY : Nat := rows.foldl (fun s r => s + r.weight * r.rhsY) 0 % p

def coefficientSumExact (t : Nat) : Nat :=
  rows.foldl (fun s r => s + r.weight * r.indices.count t) 0
def rhsSumXExact : Nat := rows.foldl (fun s r => s + r.weight * r.rhsX) 0
def rhsSumYExact : Nat := rows.foldl (fun s r => s + r.weight * r.rhsY) 0
def exactCoefficientVector : List Nat :=
  [85,0,68,51,17,17,17,17,0,17,51,34,0,17,17,34,17,17,17,0,17]
def exactCertificateValid : Bool :=
  (List.range 21).map coefficientSumExact == exactCoefficientVector &&
  rhsSumXExact == 1231 && rhsSumYExact == 1275

def certificateValid : Bool :=
  rows.length == 14 && rows.all rowValid &&
  (List.range 21).all (fun t => coefficientSum t == 0) &&
  rhsSumX == 7 && rhsSumY == 0

example : supportValid = true := by native_decide
example : rigidityValid = true := by native_decide
example : certificateValid = true := by native_decide
example : exactCertificateValid = true := by native_decide

theorem swapCarriesFromShortBadModel (prime : Int) (hprime : prime ≠ 0)
    (b₁ b₂ : ShortBadLiftModel.V)
    (h : ShortBadLiftModel.zmod (prime * prime)
      (ShortBadLiftModel.scale prime (ShortBadLiftModel.vsub b₁ b₂))) :
    ShortBadLiftModel.zmod prime (ShortBadLiftModel.vsub b₁ b₂) :=
  ShortBadLiftModel.swap_carries_equal hprime b₁ b₂ h

#print axioms supportValid
#print axioms rigidityValid
#print axioms certificateValid
#print axioms swapCarriesFromShortBadModel
end P17AdmissibleProfile72
