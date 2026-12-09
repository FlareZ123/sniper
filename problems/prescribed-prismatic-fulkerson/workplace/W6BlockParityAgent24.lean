import W6BoundaryClassificationAgent24

namespace W6BlockParityAgent24

open W6BoundaryClassificationAgent24

def fullOrder (wOrder cOrder : List Nat) (a b : Nat) : List Nat :=
  wOrder.take 2 ++ (cOrder.take a).map (fun x => x + 6) ++
  (wOrder.drop 2).take 2 ++ ((cOrder.drop a).take b).map (fun x => x + 6) ++
  wOrder.drop 4 ++ (cOrder.drop (a + b)).map (fun x => x + 6)

def validPairs : List (Nat × Nat) :=
  (List.range 18).flatMap fun a =>
    (List.range 18).filterMap fun b =>
      if a + b <= 17 then some (a, b) else none

def eeo (a b : Nat) : Bool :=
  a % 2 == 0 && b % 2 == 0 && (17 - a - b) % 2 == 1

def fiveSetOdd (boundary : Fin 2) (a b : Nat) : Bool :=
  let wOrder := if boundary.val = 0 then [0, 1, 2, 3, 4, 5]
                else [0, 3, 1, 4, 2, 5]
  oddGapBoundary (fullOrder wOrder (List.range 17) a b) [1, 2, 3, 4, 5]

def fiveSetOddBoth (a b : Nat) : Bool :=
  fiveSetOdd ⟨0, by decide⟩ a b && fiveSetOdd ⟨1, by decide⟩ a b

theorem validPairs_count : validPairs.length = 171 := by decide

theorem singleton_five_set_forces_eeo :
    validPairs.all (fun p =>
      (fiveSetOddBoth p.1 p.2 == eeo p.1 p.2)) = true := by decide

theorem red_five_set_forces_eeo :
    validPairs.all (fun p =>
      (fiveSetOdd ⟨0, by decide⟩ p.1 p.2 == eeo p.1 p.2)) = true := by decide

theorem blue_five_set_forces_eeo :
    validPairs.all (fun p =>
      (fiveSetOdd ⟨1, by decide⟩ p.1 p.2 == eeo p.1 p.2)) = true := by decide

end W6BlockParityAgent24
