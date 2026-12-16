import Std

namespace Agent77

def ev (m x : Nat) : Nat :=
  (if x.testBit 0 then m &&& 15 else 0) ^^^
  (if x.testBit 1 then (m >>> 4) &&& 15 else 0) ^^^
  (if x.testBit 2 then (m >>> 8) &&& 15 else 0) ^^^
  (if x.testBit 3 then (m >>> 12) &&& 15 else 0)

def parity (x : Nat) : Bool :=
  ((x.testBit 0 != x.testBit 1) != x.testBit 2) != x.testBit 3

def pts := (List.range 15).map (· + 1)
def qBasis := [1,4,8,3]
def aBasis := [13,11,7,3]
def mat (l : List Nat) := l.foldr (fun a z => a ||| (z <<< 4)) 0

def alpha (x : Nat) := ev (mat aBasis) (if x == 8 then 8 else x ^^^ 8)
def qvec (x : Nat) := ev (mat qBasis) x

def annihilates (q a : Nat) :=
  [33825,4698,10141].all (fun r => !(parity (q &&& ev r a)))

-- Every claimed rank-one tensor annihilates the normalized pencil,
-- and for each nonzero q its alpha is the only nonzero annihilator.
theorem normalForm : pts.all (fun x =>
  pts.all (fun a => annihilates (qvec x) a == (a == alpha x))) = true := by decide

theorem pencilFullRank : [33825,4698,10141,33825 ^^^ 4698,
  33825 ^^^ 10141,4698 ^^^ 10141,33825 ^^^ 4698 ^^^ 10141].all
  (fun r => pts.all (fun x => ev r x != 0)) = true := by decide

def outer (q a : Nat) :=
  (if a.testBit 0 then q else 0) |||
  (if a.testBit 1 then q <<< 4 else 0) |||
  (if a.testBit 2 then q <<< 8 else 0) |||
  (if a.testBit 3 then q <<< 12 else 0)

def d (x : Nat) := outer (qvec x) (alpha x)
def xorSum (l : List Nat) := l.foldl (· ^^^ ·) 0

-- The rank-one tensor with exceptional output e is the sum of all 15.
theorem rankOneSum : xorSum (pts.map d) = d 8 := by decide

-- The seven allowed alpha annihilators of a point with exceptional
-- alpha pairing one sum to zero (the eight odd relation obstructions).
theorem oddRelations : pts.all (fun p =>
  if parity (alpha 8 &&& p) then
    let allowed := pts.filter (fun x => !(parity (alpha x &&& p)))
    allowed.length == 7 && xorSum (allowed.map d) == 0
  else true) = true := by decide

end Agent77
