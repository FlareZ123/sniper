import Std
namespace C4AllRestriction85

def mask (q : Nat) (M : Array Nat) (i a b : Nat) : Nat := M[i*q*q+a*q+b]!
def hit (q : Nat) (M : Array Nat) (i a b c : Nat) : Bool := (mask q M i a b).testBit c
def count (q : Nat) (M : Array Nat) (i a b : Nat) : Nat := ((List.range q).filter fun c => hit q M i a b c).length
def valid (q : Nat) (M : Array Nat) : Bool := M.size == 4*q*q && (List.range 4).all fun i =>
  (List.range q).all fun a => (List.range q).all fun b =>
    mask q M i a b < 2^q && count q M i a b ≤ 2 &&
      !(hit q M i a b a) && !(hit q M i a b b)
def win (q : Nat) (M : Array Nat) : Bool := (List.range q).all fun a =>
  (List.range q).all fun b => (List.range q).all fun c => (List.range q).all fun d =>
    a == b || a == d || c == b || c == d ||
    hit q M 0 b d a || hit q M 1 a c b || hit q M 2 b d c || hit q M 3 a c d
def resource (q : Nat) (M : Array Nat) (rep two : Bool) : Nat :=
  ((List.range 4).flatMap fun i => (List.range q).flatMap fun a =>
    (List.range q).map fun b => if (a == b) == rep then
      if two then (if count q M i a b == 2 then 1 else 0) else count q M i a b
    else 0).sum

def M2 : Array Nat := #[
2,0,0,1,0,0,0,0,0,0,0,0,0,0,
0,0]
set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem witness2 : valid 2 M2 = true ∧ win 2 M2 = true ∧
  resource 2 M2 true false = 2 ∧ resource 2 M2 false false = 0 ∧
  resource 2 M2 true true = 0 ∧ resource 2 M2 false true = 0 := by decide

def M6 : Array Nat := #[
48,48,2,2,34,16,12,12,9,1,4,5,8,8,
10,2,2,16,4,4,3,3,6,5,32,32,33,1,
32,1,16,16,18,2,2,16,32,36,32,36,36,4,
16,16,16,0,0,16,48,48,48,33,33,17,48,48,
48,33,33,17,8,12,10,2,8,4,8,12,10,2,
8,4,6,4,2,16,6,6,48,48,1,17,40,16,
24,24,1,17,8,3,32,32,0,1,32,0,8,8,
8,1,8,8,0,0,0,17,0,0,18,16,18,2,
2,18,48,33,33,33,33,1,0,8,8,0,8,8,
48,16,48,32,32,16,34,8,8,4,4,12,18,8,
8,4,4,12]
set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem witness6 : valid 6 M6 = true ∧ win 6 M6 = true ∧
  resource 6 M6 true false = 34 ∧ resource 6 M6 false false = 158 ∧
  resource 6 M6 true true = 11 ∧ resource 6 M6 false true = 48 := by decide

def M7A : Array Nat := #[
48,48,2,2,34,16,10,12,12,9,1,4,5,9,
72,72,10,2,66,80,10,4,4,3,3,6,5,3,
96,96,33,1,96,65,33,80,80,18,2,66,80,2,
12,12,9,1,36,5,9,32,36,32,36,36,4,36,
16,80,80,64,64,80,16,48,48,48,33,33,17,17,
48,48,48,33,33,17,17,8,12,10,66,72,68,6,
8,12,10,66,72,68,6,10,8,10,3,9,1,3,
6,4,66,16,6,6,32,48,48,1,17,40,16,33,
24,24,1,17,8,3,1,96,96,64,1,96,64,32,
8,8,8,1,8,8,8,64,64,64,17,64,64,1,
6,4,3,1,8,6,1,18,16,18,2,2,18,18,
48,33,33,33,33,1,33,64,72,72,64,72,72,8,
48,16,48,32,32,16,48,34,72,72,68,68,12,8,
18,72,72,68,68,12,8,4,12,8,4,4,12,12]
set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem witness7A : valid 7 M7A = true ∧ win 7 M7A = true ∧
  resource 7 M7A true false = 49 ∧ resource 7 M7A false false = 274 ∧
  resource 7 M7A true true = 21 ∧ resource 7 M7A false true = 106 := by decide

def M7B : Array Nat := #[
16,96,96,48,96,80,16,20,65,65,20,65,20,20,
24,40,40,48,32,24,24,6,65,65,6,65,6,6,
12,40,40,36,32,12,12,66,65,65,18,65,2,2,
10,32,32,34,33,10,10,16,40,80,20,68,68,20,
20,1,17,20,5,5,20,96,33,65,96,65,65,32,
34,33,3,34,3,65,34,10,40,72,96,72,72,40,
10,9,10,2,10,8,10,16,40,16,20,4,20,20,
72,8,72,66,64,72,8,64,32,32,33,32,20,32,
2,1,1,3,3,2,2,64,32,1,1,2,20,32,
34,32,32,34,2,2,34,20,1,1,5,2,20,20,
2,9,9,3,2,2,2,96,4,72,96,72,24,40,
16,4,16,20,4,20,20,18,1,18,18,10,16,18,
16,4,18,16,6,17,18,96,4,2,6,6,6,6,
64,1,65,65,65,65,1,32,5,9,33,9,9,40]
set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem witness7B : valid 7 M7B = true ∧ win 7 M7B = true ∧
  resource 7 M7B true false = 43 ∧ resource 7 M7B false false = 287 ∧
  resource 7 M7B true true = 15 ∧ resource 7 M7B false true = 119 := by decide


def M7C : Array Nat := #[
48,48,2,2,34,16,10,12,12,9,1,4,5,9,
72,72,10,2,66,80,10,4,4,3,3,6,5,3,
96,96,33,1,96,65,33,80,80,18,2,66,16,2,
12,12,9,1,36,5,9,32,36,32,36,36,4,36,
16,80,80,64,64,80,16,48,48,48,33,33,17,17,
48,48,48,33,33,17,17,8,12,10,66,72,68,6,
8,12,10,66,72,68,6,10,40,10,3,9,1,3,
6,4,66,16,6,6,32,48,48,1,17,40,16,33,
24,24,1,17,8,3,1,96,96,64,1,96,64,32,
8,8,8,1,8,8,8,64,64,64,17,64,64,1,
6,4,3,1,8,6,1,18,16,18,2,2,18,18,
48,33,33,33,33,1,33,64,72,72,64,72,72,8,
48,16,48,32,32,16,48,34,72,72,68,68,12,8,
18,72,72,68,68,12,8,36,12,40,36,36,12,12]
set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem witness7C : valid 7 M7C = true ∧ win 7 M7C = true ∧
  resource 7 M7C true false = 48 ∧ resource 7 M7C false false = 279 ∧
  resource 7 M7C true true = 20 ∧ resource 7 M7C false true = 111 := by decide

-- A nonnegative weighted average cannot separate the seven-colour budget.
theorem sevenNoSeparation (r d u v : Nat) :
  49*r+274*d+21*u+106*v ≤ 48*r+280*d+20*u+112*v ∨
  43*r+287*d+15*u+119*v ≤ 48*r+280*d+20*u+112*v := by omega

theorem sixDominance : 7*34 ≤ 240 ∧ 158 ≤ 160 ∧ 7*11 ≤ 80 ∧ 48 ≤ 48 := by decide

theorem sevenConvexDominance : 5*49+43 = 6*48 ∧ 5*274+287 ≤ 6*280 ∧
  5*21+15 = 6*20 ∧ 5*106+119 ≤ 6*112 := by decide
#print axioms witness2
#print axioms witness6
#print axioms witness7A
#print axioms witness7B
#print axioms witness7C
#print axioms sevenNoSeparation
#print axioms sixDominance
#print axioms sevenConvexDominance
end C4AllRestriction85
