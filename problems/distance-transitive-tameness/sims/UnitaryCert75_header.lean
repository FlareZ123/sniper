import Std

namespace UnitaryCert75

-- Polynomial-basis arithmetic in GF(2^m) with monic irreducible modulus p.
def xt (m p a : Nat) : Nat :=
  if a &&& (1 <<< (m-1)) != 0 then (a <<< 1) ^^^ p else a <<< 1

def mulLoop (m p : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | k+1, a, b, acc => mulLoop m p k (xt m p a) (b >>> 1)
      (if b &&& 1 != 0 then acc ^^^ a else acc)

def mul (m p a b : Nat) : Nat := mulLoop m p m a b 0

def powLoop (m p : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | k+1, a, n, acc => powLoop m p k (mul m p a a) (n >>> 1)
      (if n &&& 1 != 0 then mul m p acc a else acc)

def pow (m p a n : Nat) : Nat := powLoop m p m a n 1

-- Exact arithmetic; the generated certificate chooses kernel or native checking.
def sig (m p r a : Nat) : Nat := pow m p a (((1 <<< m)-1)/r)
def conj (m p q a : Nat) : Nat := pow m p a q

def bits (n k : Nat) : Nat := (n >>> (8*k)) &&& 255

-- Packing: [a,e,b,d] in four bytes. Row=(a,b), column=(e,d).
def rowKey (block : Bool) (n : Nat) : Nat :=
  if block then bits n 3 else (bits n 3 <<< 8) ||| bits n 1

def colKey (block : Bool) (n : Nat) : Nat :=
  if block then bits n 2 else (bits n 2 <<< 8) ||| bits n 0

def entryOK (m p q r t : Nat) (block : Bool) (n : Nat) : Bool :=
  let a := bits n 3
  let e := bits n 2
  let b := bits n 1
  let d := bits n 0
  let ca := conj m p q a
  let ce := conj m p q e
  let cb := conj m p q b
  let cd := conj m p q d
  let ct := conj m p q t
  let tra := a ^^^ ca
  let tre := e ^^^ ce
  let z := 1 ^^^ mul m p a ce ^^^ mul m p b cd
  let st := sig m p r t
  let sct := sig m p r ct
  a != 0 && e != 0 &&
  a < (1 <<< m) && b < (1 <<< m) && e < (1 <<< m) && d < (1 <<< m) &&
  sig m p r (mul m p a ct) != 1 && sig m p r e != sct &&
  tra == mul m p b cb && tre == mul m p d cd &&
  (!block || (tra == 0) == (tre == 0)) && z != 0 && sig m p r z == st

def unique : List Nat → Bool
  | [] => true
  | a::l => !(l.contains a) && unique l

def certOK (m p q r t expected : Nat) (block : Bool) (l : List Nat) : Bool :=
  l.length == expected && unique (l.map (rowKey block)) &&
  unique (l.map (colKey block)) && l.all (entryOK m p q r t block)

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

-- A nonzero element whose (2^m-1)st power is one is invertible, so
-- this also checks that the specified polynomial quotient is a field.
def fieldOK (m p : Nat) : Bool :=
  ((List.range (1 <<< m)).drop 1).all (fun a => pow m p a ((1 <<< m)-1) == 1)

def repsOK (m p r : Nat) (ts : List Nat) : Bool :=
  ts.length == r && ts.all (fun t => t != 0 && t < (1 <<< m)) &&
  unique (ts.map (sig m p r))

end UnitaryCert75
