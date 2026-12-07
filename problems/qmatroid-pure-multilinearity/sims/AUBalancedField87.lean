import Std

namespace AUBalancedField87

/-- Bit-encoded polynomial/field multiplication over F2. With q=0 this
    is NOT used; q=2^m and p=0 gives unreduced polynomial multiplication
    provided all intermediate shifts are exact (xor with zero). -/
def mulAux (q p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    let t := a * 2
    let t := if t >= q then Nat.xor t p else t
    Nat.xor (if b % 2 == 1 then a else 0) (mulAux q p n t (b / 2))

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

-- Fixed top and bottom T,T^2 entries; the four off-diagonal entries
-- are arbitrary polynomial encodings.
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

def pivots : List (Nat × Nat × Nat) := (List.range 6).flatMap fun i =>
  (List.range 6).flatMap fun j => (List.range 6).filterMap fun k =>
    if i < j && j < k then some (i,j,k) else none

def bases : List (Nat × Nat × Nat) := pivots.flatMap fun (i,j,k) =>
  (rows i j k i).flatMap fun x => (rows i j k j).flatMap fun y =>
  (rows i j k k).map fun z => (x,y,z)

def fieldCheck (m p c1 c2 d1 d2 : Nat) : Bool :=
  bases.all fun (x,y,z) => (det m p (col c1 c2 d1 d2 x) (col c1 c2 d1 d2 y) (col c1 c2 d1 d2 z) == 0) ==
      (x == 1 && y == 2 && z == 4)

/-- Unreduced determinant: fuel 16 exceeds every operand bit length;
    p=0 does no reduction. Check the actual degree ≤12, not an extrapolation. -/
def polyCheck : Bool := bases.all fun (x,y,z) =>
  let d := det 16 0 (col 8 112 112 72 x) (col 8 112 112 72 y) (col 8 112 112 72 z)
  ((d == 0) == (x == 1 && y == 2 && z == 4)) && d < 8192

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
theorem basis_count : bases.length = 1395 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_polynomial_determinants : polyCheck = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width7 : fieldCheck 7 131 8 112 112 72 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width8 : fieldCheck 8 283 143 194 34 168 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width9 : fieldCheck 9 515 8 112 112 72 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width10 : fieldCheck 10 1033 8 112 112 72 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width11 : fieldCheck 11 2053 8 112 112 72 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width12 : fieldCheck 12 4105 8 112 112 72 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem moduli : [ (7,131), (8,283), (9,515), (10,1033), (11,2053), (12,4105) ].all
    (fun (m,p) => irreducibleCheck m p) = true := by decide

#print axioms basis_count
#print axioms all_polynomial_determinants
#print axioms width7
#print axioms width8
#print axioms width9
#print axioms width10
#print axioms width11
#print axioms width12
#print axioms moduli

end AUBalancedField87
