import Std

namespace W6BoundaryClassificationAgent24

def lastValue : List Nat -> Nat
  | [] => 0
  | [x] => x
  | _ :: xs => lastValue xs

def alternatingFrom (previous : Nat) : List Nat -> Bool
  | [] => true
  | x :: xs => (x != previous) && alternatingFrom x xs

def oddAlternating (bits : List Nat) : Bool :=
  match bits with
  | [] => false
  | first :: rest =>
      bits.length % 2 == 1 &&
      lastValue bits == first &&
      alternatingFrom first rest

def paritySequence (order selected : List Nat) : List Nat :=
  (order.zipIdx).filterMap fun p =>
    if selected.contains p.1 then some (p.2 % 2) else none

def oddGapBoundary (order selected : List Nat) : Bool :=
  oddAlternating (paritySequence order selected)

def triples6 : List (List Nat) :=
  (List.range 6).flatMap fun a =>
    (List.range 6).flatMap fun b =>
      (List.range 6).filterMap fun c =>
        if a < b && b < c then some [a, b, c] else none

def hasCommonTriple (red blue : List Nat) : Bool :=
  triples6.any fun s => oddGapBoundary red s && oddGapBoundary blue s

def insertions (x : Nat) : List Nat -> List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertions x ys).map (fun zs => y :: zs)

def permutations : List Nat -> List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertions x)

def permutations6 : List (List Nat) := permutations (List.range 6)

def lexLe : List Nat -> List Nat -> Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => if x == y then lexLe xs ys else x < y

def lexMin (xs : List (List Nat)) : List Nat :=
  match xs with
  | [] => []
  | x :: rest => rest.foldl (fun best y => if lexLe y best then y else best) x

def transform (order : List Nat) (z s a d : Nat) : List Nat :=
  (List.range 6).map fun i =>
    let x := order.getD ((a + d * i) % 6) 0
    (s * ((x + 6 - z) % 6)) % 6

def dihedralImages (order : List Nat) : List (List Nat) :=
  (List.range 6).flatMap fun z =>
    [1, 5].flatMap fun s =>
      (List.range 6).flatMap fun a =>
        [1, 5].map fun d => transform order z s a d

def canonical (order : List Nat) : List Nat :=
  lexMin (dihedralImages order)

def canonicalReps : List (List Nat) :=
  [ [0, 1, 2, 3, 4, 5]
  , [0, 1, 2, 3, 5, 4]
  , [0, 1, 2, 4, 3, 5]
  , [0, 2, 4, 1, 3, 5]
  , [0, 2, 4, 1, 5, 3] ]

def knownCanonical (order : List Nat) : Bool :=
  canonicalReps.contains (canonical order)

def canonicalStatusMatches (order : List Nat) : Bool :=
  hasCommonTriple (List.range 6) order ==
    hasCommonTriple (List.range 6) (canonical order)

theorem permutations6_count : permutations6.length = 720 := by decide

theorem all_boundaries_reduce_to_five_classes :
    permutations6.all knownCanonical = true := by decide

theorem common_triple_is_dihedral_invariant_on_all_boundaries :
    permutations6.all canonicalStatusMatches = true := by decide

theorem canonical_representatives_are_distinct :
    canonicalReps.eraseDups = canonicalReps := by decide

theorem three_boundary_classes_have_common_triple :
    hasCommonTriple (List.range 6) [0, 1, 2, 3, 4, 5] = true ∧
    hasCommonTriple (List.range 6) [0, 1, 2, 3, 5, 4] = true ∧
    hasCommonTriple (List.range 6) [0, 1, 2, 4, 3, 5] = true := by decide

theorem two_exceptional_boundary_classes_have_no_common_triple :
    hasCommonTriple (List.range 6) [0, 2, 4, 1, 3, 5] = false ∧
    hasCommonTriple (List.range 6) [0, 2, 4, 1, 5, 3] = false := by decide

theorem canonical_boundary0 :
    canonical [0, 3, 1, 4, 2, 5] = [0, 2, 4, 1, 5, 3] := by decide

theorem canonical_boundary1 :
    canonical [0, 2, 4, 1, 3, 5] = [0, 2, 4, 1, 3, 5] := by decide

end W6BoundaryClassificationAgent24
