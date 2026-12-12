import Std
namespace C4Restriction85

def indicator (b : Bool) : Nat := if b then 1 else 0
-- Every covered selected diagonal has exactly one mandatory slot iff
-- both opposite guesses miss; all additional slots are surplus.
theorem surplus_identity : ∀ u w p r : Bool,
    (u || w || p || r) = true →
    indicator u + indicator w = indicator (!p && !r) +
      indicator ((u || w) && (p || r)) + indicator (u && w) := by decide

def mask (q : Nat) (M : Array Nat) (i a b : Nat) : Nat := M[i*q*q+a*q+b]!
def hit (q : Nat) (M : Array Nat) (i a b c : Nat) : Bool := (mask q M i a b).testBit c
def count (q : Nat) (M : Array Nat) (i a b : Nat) : Nat :=
  ((List.range q).filter fun c => hit q M i a b c).length
def valid (q : Nat) (M : Array Nat) : Bool := (List.range 4).all fun i =>
  (List.range q).all fun a => (List.range q).all fun b =>
    mask q M i a b < 2^q && count q M i a b ≤ 2 &&
      !(hit q M i a b a) && !(hit q M i a b b)
def win (q : Nat) (M : Array Nat) : Bool := (List.range q).all fun a =>
  (List.range q).all fun b => (List.range q).all fun c => (List.range q).all fun d =>
    a == b || a == d || c == b || c == d ||
    hit q M 0 b d a || hit q M 1 a c b || hit q M 2 b d c || hit q M 3 a c d
def resource (q : Nat) (M : Array Nat) (repeatView two : Bool) : Nat :=
  ((List.range 4).flatMap fun i => (List.range q).flatMap fun a =>
    (List.range q).map fun b => if (a == b) == repeatView then
      if two then indicator (count q M i a b == 2) else count q M i a b
    else 0).sum

def M3 : Array Nat := #[
0,0,0,0,0,0,0,0,2,0,0,0,0,1,0,0,
0,2,4,4,0,0,1,1,2,1,1,0,4,2,0,0,
0,0,1,0]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness3 : valid 3 M3 = true ∧ win 3 M3 = true ∧
  resource 3 M3 true false = 6 ∧ resource 3 M3 false false = 7 ∧
  resource 3 M3 true true = 0 ∧ resource 3 M3 false true = 0 := by decide

def M4 : Array Nat := #[
8,8,2,4,4,4,1,4,8,0,1,1,0,0,2,2,
0,8,0,0,4,4,1,0,8,0,0,1,6,0,2,0,
2,4,8,2,0,8,8,0,0,8,8,0,6,4,1,0,
10,0,10,0,0,0,0,1,0,8,9,1,0,4,0,1]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness4 : valid 4 M4 = true ∧ win 4 M4 = true ∧
  resource 4 M4 true false = 13 ∧ resource 4 M4 false false = 32 ∧
  resource 4 M4 true true = 2 ∧ resource 4 M4 false true = 3 := by decide

def M5 : Array Nat := #[
24,0,2,16,0,8,0,1,0,1,8,0,10,16,2,16,
0,0,16,2,8,0,10,0,2,8,20,2,20,12,8,0,
1,1,8,8,16,3,18,9,2,1,0,2,1,10,0,3,
6,4,2,8,8,0,2,16,0,16,17,1,2,0,1,1,
1,6,4,2,4,2,6,4,1,5,1,2,8,16,2,2,
0,8,0,1,9,2,8,16,17,2,2,16,18,18,2,2,
4,0,0,6]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness5 : valid 5 M5 = true ∧ win 5 M5 = true ∧
  resource 5 M5 true false = 22 ∧ resource 5 M5 false false = 80 ∧
  resource 5 M5 true true = 5 ∧ resource 5 M5 false true = 16 := by decide

#print axioms surplus_identity
#print axioms witness3
#print axioms witness4
#print axioms witness5
end C4Restriction85
