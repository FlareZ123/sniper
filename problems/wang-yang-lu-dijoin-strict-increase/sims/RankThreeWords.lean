import Std

namespace RankThreeWords

-- A symmetric 3x3 form is coded by entries 00,01,02,11,12,22.
def entries : List (Nat × Nat) := [(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]
def outer (x : Nat) : Nat :=
  (entries.zipIdx).foldl (fun r ((i,j),k) =>
    if x.testBit i && x.testBit j then r + 2^k else r) 0

def symOuter (x y : Nat) : Nat :=
  (entries.zipIdx).foldl (fun r ((i,j),k) =>
    if xor (x.testBit i && y.testBit j) (y.testBit i && x.testBit j)
    then r + 2^k else r) 0

-- A permutation is represented by the new rank of each of the four positions.
def perms : List (List Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).flatMap fun c => (List.range 4).filterMap fun d =>
      if a != b && a != c && a != d && b != c && b != d && c != d
      then some [a,b,c,d] else none

def contribution (w p : List Nat) (m : Nat) : Nat :=
  (List.range 4).foldl (fun r i =>
    let x := w[i]!
    let r := if m.testBit i then Nat.xor r (outer x) else r
    (List.range i).foldl (fun r j =>
      if p[i]! < p[j]! then Nat.xor r (symOuter x w[j]!) else r) r) 0

def reached (w : List Nat) : List Nat :=
  perms.flatMap fun p => (List.range 16).map (contribution w p)

-- All targets are attained for the two canonical subwords.
theorem repeated_basis_reaches_all :
  (List.range 64).all (fun t => (reached [1,1,2,4]).contains t) = true := by decide

theorem dependent_triple_reaches_all :
  (List.range 64).all (fun t => (reached [1,2,3,4]).contains t) = true := by decide

theorem exactly_24_permutations : perms.length = 24 := by decide

#print axioms repeated_basis_reaches_all
#print axioms dependent_triple_reaches_all
#print axioms exactly_24_permutations

end RankThreeWords
