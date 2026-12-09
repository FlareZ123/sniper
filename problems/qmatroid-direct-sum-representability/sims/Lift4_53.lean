import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Lift4_53

-- GF(2^9) represented in ascending polynomial bits. 529=X^9+X^4+1.
def step (a : Nat) : Nat :=
  let t := a <<< 1
  if t.testBit 9 then t ^^^ 529 else t

def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, s => s
  | n+1, a, b, s => mulAux n (step a) (b >>> 1) (if b.testBit 0 then s ^^^ a else s)
def mul (a b : Nat) : Nat := mulAux 9 a b 0

def pow (a : Nat) (n : Nat) : Nat := (List.range n).foldl (fun x _ => mul x a) 1

def r : Nat := 336

def a : List Nat := [1,r,mul r r,2,mul 2 r]

def omega (v : Nat) : Nat :=
  let x := v % 512
  let y := v / 512
  y + ((x ^^^ y) <<< 9)

def rm (v : Nat) : Nat := mul (v % 512) r + (mul (v / 512) r <<< 9)

def sc (v c : Nat) : Nat :=
  if c=0 then 0 else if c=1 then v else if c=2 then omega v else v ^^^ omega v

def determinant (b : List Nat) (i j : Nat) : Nat :=
  mul a[i]! b[j]! ^^^ mul a[j]! b[i]!

def cols (b u : List Nat) (j : Nat) : List Nat :=
  ((List.range 5).filter (· != j)).map fun i =>
    (List.range 5).foldl (fun x k => x ^^^ sc (determinant b k i) u[k]!) 0

def rows2 (b u : List Nat) (j : Nat) : List Nat :=
  (cols b u j).flatMap fun z => [z,rm z]

def rows4 (b u : List Nat) (j : Nat) : List Nat :=
  (cols b u j).flatMap fun z => [z,omega z,rm z,omega (rm z)]

-- Fixed descending pivots, independent rows iff each adds a new pivot.
def reduce (ps : List (Nat × Nat)) (x : Nat) : Nat :=
  ps.foldl (fun t p => if t.testBit p.1 then t ^^^ p.2 else t) x

def insertPivot (ps : List (Nat × Nat)) (x : Nat) : List (Nat × Nat) :=
  let t := reduce ps x
  if t=0 then ps else
    let j := t.log2
    (ps.filter (fun p => p.1 > j)) ++ [(j,t)] ++ (ps.filter (fun p => p.1 < j))

def independent (xs : List Nat) : Bool :=
  (xs.foldl insertPivot []).length == xs.length

def u2 (j n : Nat) : List Nat :=
  (List.range 5).map fun i => if i<j then 0 else if i=j then 1 else (n >>> (i-j-1)) % 2

def good2 (b : List Nat) : Bool :=
  (List.range 5).all fun j =>
    (List.range (2^(4-j))).all fun n => independent (rows2 b (u2 j n) j)

def b1 : List Nat := [0,1,237,153,26]
def b2 : List Nat := [0,1,341,119,94]
def b3 : List Nat := [0,1,313,235,317]
def b4 : List Nat := [0,1,189,215,393]

-- The literal multiplication cycle enumerates every nonzero residue; this proves fieldness.
-- Compute iterates linearly rather than repeated exponentiation.
def cycle (n : Nat) : List Nat :=
  ((List.range n).foldl (fun (p : Nat × List Nat) _ => (step p.1,p.1::p.2)) (1,[])).2

theorem primitive_cycle : ((cycle 511).eraseDups.length == 511) = true := by decide
theorem cycle_return : pow 2 511 = 1 := by decide
theorem ratio_subfield : pow r 8 = r ∧ r ≠ 0 ∧ r ≠ 1 := by decide
theorem ratio_code : pow 2 73 = r := by decide

theorem binary_witness_1 : good2 b1 = true := by decide
theorem binary_witness_2 : good2 b2 = true := by decide
theorem binary_witness_3 : good2 b3 = true := by decide
theorem binary_witness_4 : good2 b4 = true := by decide

-- Explicit nonzero binary dependence masks of the 16 F2 rows in the lifted F4 test.
def rel (rows : List Nat) (mask : Nat) : Nat :=
  (List.range rows.length).foldl (fun t i => if mask.testBit i then t ^^^ rows[i]! else t) 0

theorem lifted_failure_1 : rel (rows4 b1 [1,3,0,2,1] 0) 27602 = 0 := by decide
theorem lifted_failure_2 : rel (rows4 b2 [1,1,1,2,1] 0) 22847 = 0 := by decide
theorem lifted_failure_3 : rel (rows4 b3 [1,1,2,0,0] 0) 28074 = 0 := by decide
theorem lifted_failure_4 : rel (rows4 b4 [1,1,2,1,0] 0) 30133 = 0 := by decide

#print axioms primitive_cycle
#print axioms cycle_return
#print axioms ratio_subfield
#print axioms ratio_code
#print axioms binary_witness_1
#print axioms binary_witness_2
#print axioms binary_witness_3
#print axioms binary_witness_4
#print axioms lifted_failure_1
#print axioms lifted_failure_2
#print axioms lifted_failure_3
#print axioms lifted_failure_4
end Lift4_53
