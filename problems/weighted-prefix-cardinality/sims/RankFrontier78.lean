import Lean

/-
Finite kernel-checked certificates for the rank-frontier stress profiles
used in Agent 78's 2026-12-14 investigation.  These are concrete witnesses,
not a formalization of the general frontier theorem.
-/

def a : Bool := false
def b : Bool := true

def word (s : String) : List Bool := s.toList.map (fun c => c == 'b')

def weight (w : List Bool) : Nat := 2 ^ (w.length - w.count true)

def profile (k : Nat) (P : List (List Bool)) : Nat :=
  (P.filter (fun w => w.length == k)).foldl (fun n w => n + weight w) 0

def prefixFree (P : List (List Bool)) : Bool :=
  P.all (fun x => P.all (fun y =>
    if x == y then true else !(x.isPrefixOf y || y.isPrefixOf x)))

def allWords : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (allWords n).flatMap (fun w => [w ++ [a], w ++ [b]])

def freeWords (K : Nat) (P : List (List Bool)) : List (List Bool) :=
  ((allWords K).filter (fun x => !(P.any (fun w => w.isPrefixOf x))))
    |>.filter (fun x => x != List.replicate K a)

def rankCount (K j : Nat) (P : List (List Bool)) : Nat :=
  ((freeWords K P).filter (fun x => x.count b == j)).length

def extensionCost (d h : Nat) : Nat := max (2^d) (2^(d+1)-h)

def P42 : List (List Bool) := [word "ba", word "aba", word "aaba", word "aaab"]
def Q42 : List (List Bool) := [word "ba", word "bba", word "abb", word "abaa", word "abab", word "aabb"]

def P53 : List (List Bool) :=
  [word "ba", word "aba", word "aaba", word "aaaba", word "aaaab",
   word "bba", word "abba", word "aabba", word "aaabb"]

def Q53 : List (List Bool) :=
  [word "ba", word "aba", word "bba", word "abba", word "aabb", word "bbba",
   word "abbb", word "aabaa", word "aaaba", word "aabab", word "aaabb"]

example : prefixFree P42 = true := by decide
example : prefixFree Q42 = true := by decide
example : prefixFree P53 = true := by decide
example : prefixFree Q53 = true := by decide

example : (profile 2 P42, profile 3 P42, profile 4 P42) = (2,4,16) := by decide
example : (profile 2 Q42, profile 3 Q42, profile 4 Q42) = (2,4,16) := by decide
example : (profile 2 P53, profile 3 P53, profile 4 P53, profile 5 P53) = (2,6,12,48) := by decide
example : (profile 2 Q53, profile 3 Q53, profile 4 Q53, profile 5 Q53) = (2,6,12,48) := by decide

example : (rankCount 4 1 P42, rankCount 4 2 P42) = (0,3) := by decide
example : (rankCount 4 1 Q42, rankCount 4 2 Q42) = (1,1) := by decide
example : (rankCount 5 1 P53, rankCount 5 2 P53, rankCount 5 3 P53) = (0,0,3) := by decide
example : (rankCount 5 1 Q53, rankCount 5 2 Q53, rankCount 5 3 Q53) = (1,0,0) := by decide

example : (P42.length, Q42.length, P53.length, Q53.length) = (4,6,9,11) := by decide
example : extensionCost 2 3 = 5 := by decide
example : extensionCost 1 1 = 3 := by decide
example : extensionCost 3 3 = 13 := by decide
example : (P42.length + extensionCost 2 3, Q42.length + extensionCost 1 2) = (9,8) := by decide
example : (P53.length + extensionCost 3 3, Q53.length + extensionCost 1 1) = (22,14) := by decide

example : P42.all (fun w => w.contains b) = true := by decide
example : Q42.all (fun w => w.contains b) = true := by decide
example : P53.all (fun w => w.contains b) = true := by decide
example : Q53.all (fun w => w.contains b) = true := by decide
