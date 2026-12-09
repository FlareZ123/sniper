import Std

namespace AURankThree64

/-- Bit-encoded binary polynomial multiplication reduced modulo p. -/
def mulAux (q p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    let next := a * 2
    let next := if next >= q then Nat.xor next p else next
    Nat.xor (if b % 2 == 1 then a else 0) (mulAux q p n next (b / 2))

def mul (m p a b : Nat) : Nat := mulAux (2^m) p m a b
def add3 (a b c : Nat) : Nat := Nat.xor a (Nat.xor b c)

def det (m p : Nat) (u v w : Nat × Nat × Nat) : Nat :=
  let times := mul m p
  let (a,b,c) := u
  let (d,e,f) := v
  let (g,h,i) := w
  add3 (times a (Nat.xor (times e i) (times f h)))
       (times b (Nat.xor (times d i) (times f g)))
       (times c (Nat.xor (times d h) (times e g)))

def col (c1 c2 d1 d2 : Nat) (v : Nat) : Nat × Nat × Nat :=
  (Nat.xor (if v.testBit 0 then 1 else 0)
    (add3 (if v.testBit 2 then 2 else 0) (if v.testBit 4 then c1 else 0) (if v.testBit 5 then d1 else 0)),
   Nat.xor (if v.testBit 1 then 1 else 0)
    (add3 (if v.testBit 2 then 4 else 0) (if v.testBit 4 then c2 else 0) (if v.testBit 5 then d2 else 0)),
   add3 (if v.testBit 3 then 1 else 0) (if v.testBit 4 then 2 else 0) (if v.testBit 5 then 4 else 0))

def rows (i j k pivot : Nat) : List Nat :=
  (List.range 64).filter fun x =>
    x % (2^pivot) == 0 && x.testBit pivot &&
      (pivot == i || !x.testBit i) && (pivot == j || !x.testBit j) && (pivot == k || !x.testBit k)

def checkCell (m p c1 c2 d1 d2 i j k : Nat) : Bool :=
  (rows i j k i).all fun x => (rows i j k j).all fun y => (rows i j k k).all fun z =>
    (det m p (col c1 c2 d1 d2 x) (col c1 c2 d1 d2 y) (col c1 c2 d1 d2 z) == 0) ==
      (x == 1 && y == 2 && z == 4)

def pivots : List (Nat × Nat × Nat) := (List.range 6).flatMap fun i =>
  (List.range 6).flatMap fun j => (List.range 6).filterMap fun k =>
    if i < j && j < k then some (i,j,k) else none

def check (m p c1 c2 d1 d2 : Nat) : Bool :=
  pivots.all fun (i,j,k) => checkCell m p c1 c2 d1 d2 i j k

def countBases : Nat := pivots.foldl (fun acc (i,j,k) => acc + (rows i j k i).length * (rows i j k j).length * (rows i j k k).length) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis_count : countBases = 1395 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width7 : check 7 131 8 112 112 72 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width8 : check 8 283 143 194 34 168 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width9 : check 9 529 8 112 112 72 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width10 : check 10 1033 8 112 112 72 = true := by decide

/-- Long division in F2[T]. Check every monic possible factor through half degree. -/
def remAux (p d : Nat) : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => remAux p d k (if n.testBit (d+k) then Nat.xor n (p * 2^k) else n)

def irreducibleCheck (m p : Nat) : Bool :=
  (2^m ≤ p && p < 2^(m+1)) &&
  (List.range (m/2)).all fun i =>
    let d := i+1
    (List.range (2^d)).all fun a => remAux (2^d+a) d (m-d+1) p != 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem moduli : [ (6,67), (7,131), (8,283), (9,529), (10,1033) ].all
    (fun (m,p) => irreducibleCheck m p) = true := by decide

#print axioms moduli
#print axioms basis_count
#print axioms width7
#print axioms width8
#print axioms width9
#print axioms width10
end AURankThree64
