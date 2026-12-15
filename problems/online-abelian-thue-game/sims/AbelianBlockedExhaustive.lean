import Std

namespace AbelianBlockedExhaustive

def segment (w : List Nat) (s e : Nat) : List Nat := (w.drop s).take (e - s)

def insertAt (w : List Nat) (p x : Nat) : List Nat :=
  w.take p ++ [x] ++ w.drop p

def sameParikh (w u v : List Nat) : Bool :=
  (List.range (w.length + 1)).all (fun a => decide (u.count a = v.count a))

def hasAbelianSquare (w : List Nat) : Bool :=
  (List.range (w.length + 1)).any (fun k =>
    (List.range (w.length + 1)).any (fun s =>
      if 0 < k ∧ s + 2 * k ≤ w.length then
        sameParikh w (segment w s (s + k)) (segment w (s + k) (s + 2 * k))
      else false))

def firstHalfFormula (w : List Nat) (s k x : Nat) : Bool :=
  let m := s + k - 1
  let e := s + 2 * k - 1
  (List.range (w.length + 1)).all (fun a =>
    decide ((segment w s m).count a + (if x = a then 1 else 0) =
      (segment w m e).count a))

def secondHalfFormula (w : List Nat) (s k x : Nat) : Bool :=
  let m := s + k
  let e := s + 2 * k - 1
  (List.range (w.length + 1)).all (fun a =>
    decide ((segment w s m).count a =
      (segment w m e).count a + (if x = a then 1 else 0)))

def formulaCreates (w : List Nat) (p x : Nat) : Bool :=
  (List.range (w.length + 1)).any (fun k =>
    (List.range (w.length + 1)).any (fun s =>
      if 0 < k ∧ s + 2 * k - 1 ≤ w.length then
        let first := s ≤ p && p ≤ s + k - 1
        let second := s + k ≤ p && p ≤ s + 2 * k - 1
        (first && firstHalfFormula w s k x) || (second && secondHalfFormula w s k x)
      else false))

def exactForWord (w : List Nat) : Bool :=
  if hasAbelianSquare w then true else
    (List.range (w.length + 1)).all (fun p =>
      (List.range (w.length + 1)).all (fun x =>
        decide (hasAbelianSquare (insertAt w p x) = formulaCreates w p x)))

def maxSymbol (w : List Nat) : Nat := w.foldl Nat.max 0

def nextSymbols (w : List Nat) : List Nat :=
  if w.isEmpty then [0] else List.range (maxSymbol w + 2)

def restrictedGrowth : Nat → List (List Nat)
  | 0 => [[]]
  | n + 1 => (restrictedGrowth n).flatMap (fun w =>
      (nextSymbols w).map (fun x => w ++ [x]))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem blocked_formula_matches_literal_through_six :
    (restrictedGrowth 6).all exactForWord = true := by
  decide

end AbelianBlockedExhaustive
