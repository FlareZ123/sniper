import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace AUQuadraticJordan52

-- F4 = F2[a]/(a^2+a+1), R = F4[e]/(e^2).
def mul4 (a b : Nat) : Nat :=
  let aa := if a < 2 then 2*a else (2*a) ^^^ 7
  (if b % 2 == 1 then a else 0) ^^^ (if b / 2 == 1 then aa else 0)
def tr4 (a : Nat) : Nat := a / 2

def mulR (x y : Nat) : Nat :=
  let a := x % 4; let b := x / 4
  let c := y % 4; let d := y / 4
  mul4 a c + 4*(mul4 a d ^^^ mul4 b c)
def invR (x : Nat) : Nat :=
  let a := x % 4; let b := x / 4
  let aInv := mul4 a a
  aInv + 4 * mul4 b (mul4 aInv aInv)
def ell (x : Nat) : Nat := tr4 (x / 4)
def theta : Nat := 6

def units : List Nat := (List.range 16).filter (fun x => x % 4 != 0)
def idx (x : Nat) : Nat := 3*(x/4)+(x%4-1)
def val (m x : Nat) : Nat := (m >>> idx x) &&& 1

def parity4 (m : Nat) : Nat := (m ^^^ (m >>> 1) ^^^ (m >>> 2) ^^^ (m >>> 3)) &&& 1
def linearMask (f : Nat) : Nat := units.foldl (fun m x => m ||| (parity4 (f &&& x) <<< idx x)) 0
def linearMasks : List Nat := (List.range 16).map linearMask

def recurrence (m : Nat) : Bool := units.all (fun x =>
  (val m x ^^^ val m (mulR theta x) ^^^ val m (mulR (theta ^^^ 1) x)) == 0)

def recurrenceChunk (i : Nat) : Bool := (List.range 256).all (fun j =>
  let m := 256*i+j
  recurrence m == linearMasks.contains m)

-- Complete scalar recurrence, not merely a count: exactly the linear masks.
theorem rec00 : recurrenceChunk 0 = true := by decide
theorem rec01 : recurrenceChunk 1 = true := by decide
theorem rec02 : recurrenceChunk 2 = true := by decide
theorem rec03 : recurrenceChunk 3 = true := by decide
theorem rec04 : recurrenceChunk 4 = true := by decide
theorem rec05 : recurrenceChunk 5 = true := by decide
theorem rec06 : recurrenceChunk 6 = true := by decide
theorem rec07 : recurrenceChunk 7 = true := by decide
theorem rec08 : recurrenceChunk 8 = true := by decide
theorem rec09 : recurrenceChunk 9 = true := by decide
theorem rec10 : recurrenceChunk 10 = true := by decide
theorem rec11 : recurrenceChunk 11 = true := by decide
theorem rec12 : recurrenceChunk 12 = true := by decide
theorem rec13 : recurrenceChunk 13 = true := by decide
theorem rec14 : recurrenceChunk 14 = true := by decide
theorem rec15 : recurrenceChunk 15 = true := by decide

def g (m x : Nat) : Nat :=
  let u := m % 4; let v := (m/4)%4; let w := (m/16)%4; let z := m/64
  let a := x%4; let b := x/4
  (mul4 u a ^^^ mul4 v b) + 4*(mul4 w a ^^^ mul4 z b)
def rowConditions (m : Nat) : Bool := units.all (fun x =>
  let y := mulR (g m x) (invR x)
  ell y == 0 && ell (mulR theta y) == 0)
def rowFormula (m : Nat) : Bool :=
  let u := m%4; let v := (m/4)%4; let w := (m/16)%4; let z := m/64
  v <= 1 && w == tr4 u && z == (u ^^^ v)
def idealPreserved (m : Nat) : Bool := [4,8,12].all (fun x => g m x % 4 == 0)

theorem inverses : units.all (fun x => mulR x (invR x) == 1) = true := by decide
theorem exactRows : (List.range 256).all (fun m => rowConditions m == rowFormula m) = true := by decide
theorem exactScalarRows : (List.range 256).all (fun m =>
  (rowConditions m && idealPreserved m) == ([0,1,theta,theta ^^^ 1].any (fun c =>
    (List.range 16).all (fun x => g m x == mulR c x)))) = true := by decide

-- Reduced monomial support on F4^r. Each exponent is a base-four digit.
def exp (m i : Nat) : Nat := (m >>> (2*i)) &&& 3
def exps (r m : Nat) : List Nat := (List.range r).map (exp m)
def support (ty r m : Nat) : Bool :=
  let es := (exps r m).filter (fun a => a != 0)
  match ty with
  | 0 => es.foldl (· + ·) 0 <= 2
  | 1 => es.length <= 1 || es == [1,2] || es == [2,1]
  | _ => es == [] || es == [1] || es == [2] || es == [2,2]
def wanted (ty r m : Nat) : Bool :=
  let es := (exps r m).filter (fun a => a != 0)
  match ty with
  | 0 => es == [] || es == [1]
  | 1 => es == [] || es == [2]
  | _ => es == []
def inc (m i : Nat) : Nat :=
  let e := exp m i
  let e' := if e == 3 then 1 else e+1
  m ^^^ ((e ^^^ e') <<< (2*i))
def witness (ty r m i : Nat) : Bool :=
  !(support ty r (inc m i)) && (List.range (4^r)).all (fun z =>
    !(support ty r z) || z == m || inc z i != inc m i)
def supportTest (r : Nat) : Bool := (List.range 3).all (fun ty =>
  (List.range (4^r)).all (fun m =>
    !(support ty r m) || wanted ty r m || (List.range r).any (witness ty r m)))

theorem supportTwo : supportTest 2 = true := by decide
theorem supportThree : supportTest 3 = true := by decide
theorem supportFour : supportTest 4 = true := by decide

#print axioms rec00
#print axioms rec15
#print axioms inverses
#print axioms exactRows
#print axioms exactScalarRows
#print axioms supportTwo
#print axioms supportThree
#print axioms supportFour
end AUQuadraticJordan52
