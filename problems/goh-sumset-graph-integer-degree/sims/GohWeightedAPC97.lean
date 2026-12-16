import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace GohWeightedAPC97

def eNum (m e : Nat) : Nat := e * (m - 2*e)
def eDen (p e : Nat) : Nat := p - 2*e

def bestE (p m : Nat) : Nat :=
  (List.range (m/3)).foldl (fun j i =>
    let e := i+1
    if eNum m e * eDen p j > eNum m j * eDen p e then e else j) 1

def lineOK (p b t s : Nat) : Bool := Id.run do
  let m := (p+1)/2
  let e := bestE p m
  let ne := eNum m e
  let de := eDen p e
  if e == 0 || 3*e > m || de == 0 then return false
  if b*t*de <= ne*s then return true
  let n := b*t*de - ne*s
  return (List.range ((m+1)/3)).any fun j =>
    let v := j+1
    let a := m+1-2*v
    let z := p+1-2*v
    a*v*s >= b*t*z && a*v*b*de > a*n + ne*b*z

def scalarOK (p t g k : Nat) : Bool := Id.run do
  let m := (p+1)/2
  let q := t+g-1
  let l := m-q-t
  if t < 2 || g == 0 || g+2 > t || l < q+1 then return true
  let b := min (m+1-2*t) (l-q+3*g+1)
  if b < 2 then return true
  let b := if (p == 29 && t == 4 && (g == 1 || g == 2)) ||
    (p == 31 && t == 4 && g == 1) then b-1 else b
  let s := max (2*b+q) (if k == 2 then b+2*q-1+min b t else b+3*q)
  return lineOK p b t s

def primeTest (p : Nat) : Bool :=
  p >= 2 && !(List.range (p-2)).any (fun j => p % (j+2) == 0)

def checkP (p : Nat) : Bool :=
  !primeTest p || (List.range ((p+3)/4+1)).all fun t =>
    (List.range t).all fun g => scalarOK p t g 2 && scalarOK p t g 3

theorem scalar_29_59 : (List.range 16).all (fun i => checkP (29+2*i)) = true := by decide
theorem scalar_61_89 : (List.range 15).all (fun i => checkP (61+2*i)) = true := by decide
theorem scalar_91_119 : (List.range 15).all (fun i => checkP (91+2*i)) = true := by decide
theorem scalar_121_149 : (List.range 15).all (fun i => checkP (121+2*i)) = true := by decide
theorem scalar_151_179 : (List.range 15).all (fun i => checkP (151+2*i)) = true := by decide
theorem scalar_181_209 : (List.range 15).all (fun i => checkP (181+2*i)) = true := by decide
theorem scalar_211_223 : (List.range 7).all (fun i => checkP (211+2*i)) = true := by decide

def inK (mask z : Nat) : Bool := mask.testBit z

def bandOK (q g mask : Nat) : Bool :=
  (List.range (q+1)).all fun x =>
    ((List.range (q+1)).filter (fun y => inK mask (x+y))).length <= g

def allowed (p q mask z : Nat) : Bool :=
  let r := z % p
  r > 2*q || inK mask r

def candidates (p q t mask : Nat) : List Nat :=
  (List.range (p-q-2*t+1)).map (fun i => q+t+i) |>.filter fun x =>
    allowed p q mask (2*x) &&
      (List.range (q+1)).all (fun y => allowed p q mask (x+y))

def search (p q m mask : Nat) : Nat -> List Nat -> Nat -> Bool -> Bool -> Bool
  | 0, _, need, lo, hi => need == 0 && lo && hi
  | fuel+1, xs, need, lo, hi =>
    if need == 0 then lo && hi else
    if xs.length < need then false else
    match xs with
    | [] => false
    | x::rest =>
      search p q m mask fuel rest need lo hi ||
      search p q m mask fuel (rest.filter (fun y => allowed p q mask (x+y)))
        (need-1) (lo || x < m) (hi || x >= m+q)

def noCap (p q t g cap : Nat) : Bool :=
  (List.range (2^(2*q+1))).all fun mask =>
    if bandOK q g mask then
      let xs := candidates p q t mask
      !search p q ((p+1)/2) mask xs.length xs cap false false
    else true

theorem literal29q4 : noCap 29 4 4 1 7 = true := by decide
theorem literal29q5 : noCap 29 5 4 2 8 = true := by decide
theorem literal31q4 : noCap 31 4 4 1 8 = true := by decide

#print axioms scalar_29_59
#print axioms scalar_61_89
#print axioms scalar_91_119
#print axioms scalar_121_149
#print axioms scalar_151_179
#print axioms scalar_181_209
#print axioms scalar_211_223
#print axioms literal29q4
#print axioms literal29q5
#print axioms literal31q4

end GohWeightedAPC97
