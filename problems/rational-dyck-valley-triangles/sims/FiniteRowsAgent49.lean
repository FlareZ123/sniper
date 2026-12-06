import Std

namespace RationalDyckFinite49

-- Literal chain/gap enumeration, no necklace formula. At each recursive
-- call there are k more interior points and one final gap. The coordinate
-- range is pruned only by the required positive remaining gap lengths.
def validGap (p q : Nat × Nat) : Bool :=
  p.1 < q.1 && p.2 < q.2 && (q.1 == p.1+1 || q.2 == p.2+1)

def mark (p q : Nat × Nat) : Nat := if q.1 == p.1+1 && q.2 == p.2+1 then 0 else 1

def restrictions (B A : Nat) (p : Nat × Nat) : Nat -> List Nat
  | 0 => if validGap p (B,A) then [0] else []
  | k+1 => (List.range (B-p.1-(k+1))).flatMap fun i =>
    (List.range (A-p.2-(k+1))).flatMap fun j =>
      let q := (p.1+i+1,p.2+j+1)
      if A*q.1 <= B*q.2 && validGap p q then
        (restrictions B A q k).map fun t => t+mark p q
      else []

def row (B A k : Nat) : List Nat :=
  let rs := restrictions B A (0,0) k
  (List.range (k+1)).map fun j => (rs.filter (· == j)).length

-- Strip the zero root and trailing zero coefficients before the sign test.
def reduced (p : List Nat) : List Int :=
  ((p.dropWhile (· == 0)).reverse.dropWhile (· == 0)).reverse.map Int.ofNat

-- d^deg p * p(n/d) with d positive; computed in integer arithmetic.
def value (p : List Int) (n d : Int) : Int :=
  (p.zipIdx).foldl (fun s (a,i) => s+a*n^i*d^(p.length-1-i)) 0

-- All roots are certified by disjoint negative open intervals with opposite
-- endpoint signs. The analytic implication is the intermediate value theorem
-- and degree bound; Lean checks the exact integer sign/disjointness facts.
structure Interval where
  loN : Int
  loD : Int
  hiN : Int
  hiD : Int
  deriving Repr

def intervalOK (p : List Int) (i : Interval) : Bool :=
  i.loD > 0 && i.hiD > 0 && i.hiN < 0 &&
  i.loN*i.hiD < i.hiN*i.loD &&
  value p i.loN i.loD * value p i.hiN i.hiD < 0

def ordered : List Interval -> Bool
  | [] => true
  | [_] => true
  | a::b::cs => a.hiN*b.loD <= b.loN*a.hiD && ordered (b::cs)

def rootCert (p : List Int) (is : List Interval) : Bool :=
  is.length == p.length-1 && is.all (intervalOK p) && ordered is

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r6_2_3_1_count : row 9 6 5 = [1, 6, 5, 0, 0, 0] := by decide +kernel
theorem r6_2_3_1_sign : rootCert (reduced [1, 6, 5, 0, 0, 0]) [⟨(-1001), 1000, (-999), 1000⟩, ⟨(-201), 1000, (-199), 1000⟩] = true := by decide
#print axioms r6_2_3_1_count
#print axioms r6_2_3_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r6_3_2_1_count : row 8 6 5 = [1, 3, 0, 0, 0, 0] := by decide +kernel
theorem r6_3_2_1_sign : rootCert (reduced [1, 3, 0, 0, 0, 0]) [⟨(-1003), 3000, (-997), 3000⟩] = true := by decide
#print axioms r6_3_2_1_count
#print axioms r6_3_2_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r6_3_2_2_count : row 10 6 5 = [1, 8, 11, 3, 0, 0] := by decide +kernel
theorem r6_3_2_2_sign : rootCert (reduced [1, 8, 11, 3, 0, 0]) [⟨(-52), 19, (-41), 15⟩, ⟨(-7), 9, (-10), 13⟩, ⟨(-3), 19, (-2), 13⟩] = true := by decide
#print axioms r6_3_2_2_count
#print axioms r6_3_2_2_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r7_2_4_1_count : row 12 8 6 = [0, 6, 66, 144, 76, 7, 0] := by decide +kernel
theorem r7_2_4_1_sign : rootCert (reduced [0, 6, 66, 144, 76, 7, 0]) [⟨(-189), 22, (-146), 17⟩, ⟨(-28), 17, (-23), 14⟩, ⟨(-36), 71, (-1), 2⟩, ⟨(-1), 8, (-3), 25⟩] = true := by decide
#print axioms r7_2_4_1_count
#print axioms r7_2_4_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r7_4_2_1_count : row 10 8 6 = [0, 6, 32, 21, 0, 0, 0] := by decide +kernel
theorem r7_4_2_1_sign : rootCert (reduced [0, 6, 32, 21, 0, 0, 0]) [⟨(-17), 13, (-13), 10⟩, ⟨(-2), 9, (-3), 14⟩] = true := by decide
#print axioms r7_4_2_1_count
#print axioms r7_4_2_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r8_2_4_1_count : row 12 8 7 = [1, 12, 28, 14, 0, 0, 0, 0] := by decide +kernel
theorem r8_2_4_1_sign : rootCert (reduced [1, 12, 28, 14, 0, 0, 0, 0]) [⟨(-13), 9, (-23), 16⟩, ⟨(-5), 11, (-9), 20⟩, ⟨(-1), 9, (-4), 37⟩] = true := by decide
#print axioms r8_2_4_1_count
#print axioms r8_2_4_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r8_3_3_1_count : row 12 9 7 = [0, 7, 68, 120, 39, 0, 0, 0] := by decide +kernel
theorem r8_3_3_1_sign : rootCert (reduced [0, 7, 68, 120, 39, 0, 0, 0]) [⟨(-19), 8, (-197), 83⟩, ⟨(-4), 7, (-17), 30⟩, ⟨(-2), 15, (-1), 8⟩] = true := by decide
#print axioms r8_3_3_1_count
#print axioms r8_3_3_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r8_4_2_1_count : row 10 8 7 = [1, 4, 0, 0, 0, 0, 0, 0] := by decide +kernel
theorem r8_4_2_1_sign : rootCert (reduced [1, 4, 0, 0, 0, 0, 0, 0]) [⟨(-251), 1000, (-249), 1000⟩] = true := by decide
#print axioms r8_4_2_1_count
#print axioms r8_4_2_1_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r8_4_2_3_count : row 14 8 7 = [1, 18, 73, 93, 38, 4, 0, 0] := by decide +kernel
theorem r8_4_2_3_sign : rootCert (reduced [1, 18, 73, 93, 38, 4, 0, 0]) [⟨(-87), 14, (-118), 19⟩, ⟨(-19), 9, (-40), 19⟩, ⟨(-4), 5, (-19), 24⟩, ⟨(-5), 16, (-4), 13⟩, ⟨(-1), 12, (-1), 13⟩] = true := by decide
#print axioms r8_4_2_3_count
#print axioms r8_4_2_3_sign

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem r8_5_2_1_count : row 12 10 7 = [0, 7, 86, 270, 254, 57, 0, 0] := by decide +kernel
theorem r8_5_2_1_sign : rootCert (reduced [0, 7, 86, 270, 254, 57, 0, 0]) [⟨(-43), 14, (-46), 15⟩, ⟨(-11), 12, (-10), 11⟩, ⟨(-5), 14, (-6), 17⟩, ⟨(-1), 8, (-10), 81⟩] = true := by decide
#print axioms r8_5_2_1_count
#print axioms r8_5_2_1_sign

end RationalDyckFinite49
