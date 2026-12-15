import Std.Tactic

namespace RectReservoir20
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def good3 (b : Fin 4) : Bool := b.val == 1 || b.val == 2

def colMask (k : Nat) (r : Nat) : Nat :=
  (List.range (2^k)).foldl (fun m x =>
    if (List.range k).countP (fun j => x.testBit j) % 4 == r % 4
    then m ||| (1 <<< x) else m) 0

def xorSum (k a b : Nat) : Nat :=
  (List.range (2^k)).foldl (fun m x =>
    if a.testBit x then
      (List.range (2^k)).foldl (fun n y =>
        if b.testBit y then n ||| (1 <<< (x ^^^ y)) else n) m
    else m) 0

-- Three-reserve-row sumsets: two nonconstant columns span the required parity coset.
theorem three_row_sumsets :
  xorSum 3 (colMask 3 1) (colMask 3 1) = 105 ∧
  xorSum 3 (colMask 3 1) (colMask 3 2) = 150 ∧
  xorSum 3 (colMask 3 2) (colMask 3 2) = 105 := by decide

-- Four reserve rows: a unit/three-unit column plus any second column spans
-- the parity coset except when the second column is also odd; three odd
-- columns, or two odd columns and any even third column, repair that case.
theorem four_row_sumsets :
  xorSum 4 (colMask 4 1) (colMask 4 0) = 27030 ∧
  xorSum 4 (colMask 4 1) (colMask 4 2) = 27030 ∧
  xorSum 4 (xorSum 4 (colMask 4 1) (colMask 4 1)) (colMask 4 1) = 27030 ∧
  xorSum 4 (xorSum 4 (colMask 4 1) (colMask 4 1)) (colMask 4 0) = 38505 ∧
  xorSum 4 (xorSum 4 (colMask 4 1) (colMask 4 1)) (colMask 4 2) = 38505 := by decide

-- On five selected center bits, condition on total parity. The other four
-- are independent and every translated pair of consecutive residues is hit >= 6 times.
def count4 (s : Fin 4) : Nat :=
  (List.range 16).countP fun x =>
    let b := (s.val + (List.range 4).countP (fun j => x.testBit j)) % 4
    b == 1 || b == 2

theorem five_bit_probability : ∀ s : Fin 4, count4 s ≥ 6 := by decide

-- Opposite phases exchange (n0,n1,n2,n3) with (n2,n3,n0,n1).
-- For three free columns, only the all-zero/all-one choice can be rigid.
def phaseRigid (n1 n2 s : Nat) : Bool :=
  (n1 == 0 && n2 == 3 && s % 4 == 0) ||
  (n1 == 3 && n2 == 0 && s % 4 == 3)

theorem degree_six_no_two_rigid : ∀ n0 n1 n2 n3 t : Fin 4,
    n0.val+n3.val = 3 → n1.val+n2.val = 3 →
    phaseRigid n1.val n2.val (t.val+4-n3.val) = true →
    phaseRigid n3.val n0.val (t.val+6-n1.val) = false := by decide

theorem degree_five_rigid : ∀ n0 n1 n2 n3 t : Fin 4,
    n0.val+n3.val = 2 → n1.val+n2.val = 3 →
    phaseRigid n1.val n2.val (t.val+4-n3.val) = true →
    (t.val+6-n1.val)%4 = (n3.val+2)%4 := by decide

-- Generic exact 3-column/3-reserve-row profile test. 0<=center<8,
-- and the row parity is the XOR of all three column masks.
def centerWt (d x : Nat) : Nat :=
  (List.range d).countP (fun j => x.testBit j)

def reachable (k a : Nat) (bs : List Nat) (x : Nat) : Nat :=
  let h := (a + centerWt bs.length x + 2) % 4
  (bs.zipIdx).foldl (fun m (b,j) =>
    xorSum k m (colMask k ((h+8-b-(if x.testBit j then 1 else 0))%4))) 1

def repair (k a p : Nat) (bs : List Nat) : Bool :=
  (List.range (2^bs.length)).any fun x =>
    (a+centerWt bs.length x)%2 == 1 && (reachable k a bs x).testBit p

def compat (k a p : Nat) (bs : List Nat) : Bool :=
  (a+centerWt k p+bs.sum)%2 == (bs.length+1)%2

-- No code generator, oracle, or native_decide is used. Each of the 4^4*8
-- input profiles is decided in the kernel; the analytic argument is separate.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_three_full : ∀ a b c d : Fin 4, ∀ p : Fin 8,
    compat 3 a.val p.val [b.val,c.val,d.val] = true →
    repair 3 a.val p.val [b.val,c.val,d.val] = true := by decide

#print axioms three_row_sumsets
#print axioms four_row_sumsets
#print axioms five_bit_probability
#print axioms degree_six_no_two_rigid
#print axioms degree_five_rigid
#print axioms degree_three_full

end RectReservoir20
