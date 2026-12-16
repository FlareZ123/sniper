import Std

/- Full integer arithmetic port of exact_onset61.py. Every cached power below
is separately recomputed by the ordinary kernel. Analytic Euler/beta identities,
the uniform remainder and the real integral correspondence are outside scope. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ExactOnset61

def scale : Int := 115792089237316195423570985008687907853269984665640564039457584007913129639936
def powerTerms : Nat := 192
def etaTerms : Nat := 128
def betaTerms : Nat := 160
def numerator : Int := 500001
def denominator : Int := 1000000
def firstFailure : Int := 10816562870
def binomialTail : Int := 9223372036854775808
def etaTail : Int := 340282366920938463463374607431768211456

structure Interval where
  lo : Int
  hi : Int
  ok : Bool
  deriving DecidableEq, Repr

def ceilDiv (x y : Int) : Int := -((-x) / y)
def pack (lo hi : Int) (ok : Bool := true) : Interval :=
  ⟨lo, hi, ok && decide (lo ≤ hi)⟩
def guardI (x : Interval) (ok : Bool) : Interval :=
  { x with ok := x.ok && ok }
def zero : Interval := ⟨0, 0, true⟩
def one : Interval := ⟨scale, scale, true⟩
def addI (x y : Interval) : Interval :=
  pack (x.lo+y.lo) (x.hi+y.hi) (x.ok && y.ok)
def negI (x : Interval) : Interval := pack (-x.hi) (-x.lo) x.ok
def subI (x y : Interval) : Interval := addI x (negI y)
def mulI (x y : Interval) : Interval :=
  let a := x.lo*y.lo
  let b := x.lo*y.hi
  let c := x.hi*y.lo
  let d := x.hi*y.hi
  pack ((min (min a b) (min c d))/scale)
    (ceilDiv (max (max a b) (max c d)) scale) (x.ok && y.ok)
def scaleI (x : Interval) (p q : Int) : Interval :=
  if p < 0 then
    pack (((-x.hi)*(-p))/q) (ceilDiv ((-x.lo)*(-p)) q)
      (x.ok && decide (0 < q))
  else
    pack ((x.lo*p)/q) (ceilDiv (x.hi*p) q)
      (x.ok && decide (0 < q))
def reciprocal (x : Interval) : Interval :=
  if x.hi < 0 then
    negI (pack ((scale*scale)/(-x.lo))
      (ceilDiv (scale*scale) (-x.hi)) (x.ok && decide (x.hi < 0)))
  else
    pack ((scale*scale)/x.hi) (ceilDiv (scale*scale) x.lo)
      (x.ok && decide (0 < x.lo))
def addUpper (x : Interval) (bound : Int) : Interval :=
  pack x.lo (x.hi+bound) (x.ok && decide (0 ≤ bound))
def addLowerError (x : Interval) (bound : Int) : Interval :=
  pack (x.lo-bound) x.hi (x.ok && decide (0 ≤ bound))
def rational (p q : Int) : Interval :=
  pack ((p*scale)/q) (ceilDiv (p*scale) q) (decide (0 < q))

def binomialLoop (p q u v : Int) : Nat → Nat → Interval → Interval → Interval
  | 0, _, _, total => total
  | count+1, k, term, total =>
    let total' := if k % 2 = 1 then addI total term else subI total term
    let ki : Int := Int.ofNat k
    let term' := scaleI term ((ki*q-p)*u) (q*(ki+1)*v)
    binomialLoop p q u v count (k+1) term' total'
def binomial (p q u v : Int) : Interval :=
  let total := binomialLoop p q u v powerTerms 1 (rational (p*u) (q*v)) one
  guardI (addUpper total binomialTail)
    (decide (0 < p ∧ p < q ∧ 0 ≤ u ∧ 2*u ≤ v ∧ 0 < v ∧
      0 < powerTerms ∧ powerTerms % 2 = 0))
def reduceBase : Nat → Int → Int → Nat → Int × Int × Nat × Bool
  | 0, u, v, k => (u,v,k,false)
  | fuel+1, u, v, k =>
    if 2*u < 3*v then (u,v,k,true)
    else reduceBase fuel (2*u) (3*v) (k+1)
def timesBase (base : Interval) : Nat → Interval → Interval
  | 0, value => value
  | count+1, value => timesBase base count (mulI value base)
def power (p q : Int) (base : Interval) (u v : Int) : Interval :=
  let invert : Bool := decide (u < v)
  let (num,den) := if invert then (v,u) else (u,v)
  let (r,s,k,reduced) := reduceBase 129 num den 0
  let localValue := binomial p q (r-s) s
  let result := timesBase base k localValue
  let result' := if invert then reciprocal result else result
  guardI result' (reduced && decide (0 < u ∧ 0 < v ∧ k ≤ 128))
def powerBatch (p q : Int) (start count : Nat) : List Interval :=
  let base := binomial p q 1 2
  (List.range count).map (fun j => power p q base (Int.ofNat (start+j)) 1)
def powersA : List Interval :=
  powerBatch 500001 1000000 1 32 ++ powerBatch 500001 1000000 33 32 ++
  powerBatch 500001 1000000 65 32 ++ powerBatch 500001 1000000 97 32
def powersB : List Interval :=
  powerBatch 499999 1000000 1 32 ++ powerBatch 499999 1000000 33 32 ++
  powerBatch 499999 1000000 65 32 ++ powerBatch 499999 1000000 97 32
def inputIndices : List Nat :=
  (List.range 32).map (fun j => 1+j) ++ (List.range 32).map (fun j => 33+j) ++
  (List.range 32).map (fun j => 65+j) ++ (List.range 32).map (fun j => 97+j)

def differences : List Interval → List Interval
  | [] => []
  | x :: xs =>
    match xs with
    | [] => []
    | y :: _ => subI x y :: differences xs
def etaLoop : Nat → Nat → Bool → List Interval → Interval → Interval
  | 0, _, _, _, total => total
  | count+1, j, negative, row, total =>
    match row with
    | [] => guardI total false
    | x :: _ =>
      let signOk := if negative && decide (1 ≤ j)
        then decide (x.hi < 0) else decide (0 < x.lo)
      let total' := guardI (addI total (scaleI x 1 ((2 : Int)^(j+1)))) signOk
      etaLoop count (j+1) negative (differences row) total'
def eulerEta (values : List Interval) (negative : Bool) : Interval :=
  let row := if negative then values else values.map reciprocal
  let total := etaLoop etaTerms 0 negative row zero
  let result := if negative then addLowerError total etaTail else addUpper total etaTail
  guardI result (decide (values.length = 128 ∧ 2 ≤ etaTerms))

def betaLoop (p q : Int) : Nat → Nat → Interval → Interval → Interval × Interval
  | 0, _, term, total => (term,total)
  | count+1, k, term, total =>
    let ki : Int := Int.ofNat k
    let num := (p+ki*q)*((ki+1)*q-p)
    let den := 2*q*(ki+1)*((ki+2)*q-p)
    let total' := guardI (addI total term) (decide (0 < term.lo))
    let term' := guardI (scaleI term num den) (decide (2*num ≤ den))
    betaLoop p q count (k+1) term' total'
def symmetricBeta (p q : Int) : Interval :=
  let (last,total) := betaLoop p q betaTerms 0 (rational q (q-p)) zero
  let series := addUpper total (2*last.hi)
  let twoPower := power p q (binomial p q 1 2) 2 1
  guardI (mulI twoPower series) (last.ok && decide (0 < p ∧ p < q))

structure Coefficients where
  c : Interval
  a : Interval
  b2 : Interval
  ok : Bool
  deriving DecidableEq, Repr
def coefficients (etaA etaMinus : Interval) : Coefficients :=
  let p := numerator
  let q := denominator
  let twoB := power (q-p) q (binomial (q-p) q 1 2) 2 1
  let denA := subI one twoB
  let denMinus := subI one (scaleI twoB 2 1)
  let zetaA := mulI etaA (reciprocal denA)
  let zetaMinus := mulI etaMinus (reciprocal denMinus)
  let beta := symmetricBeta p q
  let c := scaleI beta (2*p-q) p
  let a := scaleI (subI (scaleI zetaA 2 1) one) p (p+q)
  let b2 := subI
    (scaleI zetaMinus (-2*p*(p*p+p*q+q*q)) (q*(p+2*q)*(q-p)))
    (rational (p*(p+q)) (2*q*(p+2*q)))
  ⟨c,a,b2, c.ok && a.ok && b2.ok && etaA.ok && etaMinus.ok &&
    decide (denA.hi < 0 ∧ denMinus.hi < 0 ∧ 0 < c.lo ∧ a.hi < 0 ∧ 0 < b2.lo)⟩
def probe (c : Coefficients) (n : Int) : Interval :=
  let p := numerator
  let q := denominator
  let leading := mulI c.c (power (q-p) q (binomial (q-p) q 1 2) n 1)
  let corrected := addI (addI leading c.a) (scaleI c.b2 1 n)
  let error := scaleI (reciprocal (power p q (binomial p q 1 2) n 1)) 12 n
  pack (corrected.lo-error.hi) (corrected.hi+error.hi)
    (c.ok && corrected.ok && error.ok && decide (20 ≤ n ∧ 0 < error.lo))
def signCertificate (etaA etaMinus : Interval) : Bool :=
  let c := coefficients etaA etaMinus
  let left := probe c 10816562869
  let right := probe c 10816562870
  left.ok && right.ok &&
    decide (left.hi < 0 ∧ 0 < right.lo ∧
      (-41)*scale < left.lo*1000000000000 ∧
      left.hi*1000000000000 < (-40)*scale ∧
      19*scale < right.lo*1000000000000 ∧
      right.hi*1000000000000 < 20*scale)

end ExactOnset61
