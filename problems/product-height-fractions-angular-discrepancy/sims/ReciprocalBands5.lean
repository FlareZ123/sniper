import Std

namespace ReciprocalBands

-- All dyadic intervals have endpoints in units of 2^(-128).
def S : Int := 2^128
structure Interval where
  lo : Int
  hi : Int
  ok : Bool := true
  deriving Repr, DecidableEq, Inhabited

def ceilDiv (n d : Int) : Int := -((-n) / d)
def rat (n d : Int) : Interval := ⟨n*S/d, ceilDiv (n*S) d, d > 0⟩
def fromInt (n : Int) : Interval := rat n 1
def add (a b : Interval) : Interval := ⟨a.lo+b.lo, a.hi+b.hi, a.ok && b.ok⟩
def neg (a : Interval) : Interval := ⟨-a.hi,-a.lo,a.ok⟩
def sub (a b : Interval) : Interval := add a (neg b)
def mul (a b : Interval) : Interval :=
  let p := a.lo*b.lo; let q := a.lo*b.hi
  let r := a.hi*b.lo; let t := a.hi*b.hi
  ⟨min (min p q) (min r t) / S, ceilDiv (max (max p q) (max r t)) S,a.ok && b.ok⟩
def sq (a : Interval) : Interval :=
  let p := a.lo*a.lo; let q := a.hi*a.hi
  ⟨if a.lo ≤ 0 && 0 ≤ a.hi then 0 else min p q / S, ceilDiv (max p q) S,a.ok⟩
def invPos (a : Interval) : Interval := ⟨S*S/a.hi, ceilDiv (S*S) a.lo,a.ok && a.lo > 0 && a.lo ≤ a.hi⟩
def inv (a : Interval) : Interval := if a.hi < 0 then neg (invPos (neg a)) else invPos a
def div (a b : Interval) : Interval := mul a (inv b)
def absUp (a : Interval) : Interval :=
  let v : Int := max a.lo.natAbs a.hi.natAbs
  ⟨v,v,a.ok⟩
def widen (a e : Interval) : Interval := ⟨a.lo-e.hi,a.hi+e.hi,a.ok && e.ok && e.hi ≥ 0⟩
def less (a b : Interval) : Bool := a.ok && b.ok && a.hi < b.lo
def greater (a b : Interval) : Bool := a.ok && b.ok && a.lo > b.hi

def zeroI : Interval := fromInt 0
def oneI : Interval := fromInt 1

structure Box where
  re : Interval
  im : Interval
  deriving Repr, DecidableEq, Inhabited

def real (a : Interval) : Box := ⟨a,zeroI⟩
def cint (a : Int) : Box := real (fromInt a)
def cadd (a b : Box) : Box := ⟨add a.re b.re, add a.im b.im⟩
def cneg (a : Box) : Box := ⟨neg a.re,neg a.im⟩
def csub (a b : Box) : Box := cadd a (cneg b)
def cmul (a b : Box) : Box := ⟨sub (mul a.re b.re) (mul a.im b.im),add (mul a.re b.im) (mul a.im b.re)⟩
def csq (a : Box) : Box := ⟨sub (sq a.re) (sq a.im), mul (mul (fromInt 2) a.re) a.im⟩
def cabs2 (a : Box) : Interval := add (sq a.re) (sq a.im)
def cinv (a : Box) : Box :=
  let r := inv (cabs2 a)
  ⟨mul a.re r,mul (neg a.im) r⟩
def cdiv (a b : Box) : Box := cmul a (cinv b)
def scale (a : Box) (b : Interval) : Box := ⟨mul a.re b,mul a.im b⟩
def cabs1 (a : Box) : Interval := add (absUp a.re) (absUp a.im)
def cwiden (a : Box) (e : Interval) : Box := ⟨widen a.re e,widen a.im e⟩

-- Bounded range reduction. If the bound fails the entire certificate fails,
-- not merely the Taylor tail estimate.
def expReduced (a : Box) : Box :=
  let (_,r) := (List.range 48).foldl (fun (t,r) j =>
    let t' := scale (cmul t a) (rat 1 (j+1))
    (t', cadd r t')) (cint 1,cint 1)
  cwiden r ⟨1,1,true⟩
def cexpAux (fuel : Nat) (a : Box) : Option Box :=
  if (cabs1 a).hi ≤ S then some (expReduced a)
  else match fuel with
  | 0 => none
  | n+1 => (cexpAux n (scale a (rat 1 2))).map csq

-- A range-reduction failure propagates an invalid flag through every operation.
def cexp (a : Box) : Box := (cexpAux 16 a).getD ⟨⟨0,0,false⟩,⟨0,0,false⟩⟩

def logRatio (n d : Nat) : Interval :=
  let z := rat ((n : Int)-d) ((n : Int)+d)
  let z2 := sq z
  let (_,r) := (List.range 64).foldl (fun (p,r) j =>
    (mul p z2, add r (div (mul (fromInt 2) p) (fromInt (2*j+1))))) (z,zeroI)
  ⟨r.lo,r.hi+1,r.ok && d > 0 && d ≤ n && n ≤ 2*d⟩
def log2 : Interval := logRatio 2 1
def logInt (n : Nat) : Interval :=
  let e := n.log2
  add (logRatio n (2^e)) (mul (fromInt e) log2)

def powLog (l : Interval) (w : Box) : Box := cexp (scale w l)
def power (n : Nat) (w : Box) : Box := powLog (logInt n) w

def fact (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

def bernoulli (j : Nat) : Interval :=
  match j with
  | 1 => rat 1 6
  | 2 => rat (-1) 30
  | 3 => rat 1 42
  | 4 => rat (-1) 30
  | 5 => rat 5 66
  | 6 => rat (-691) 2730
  | 7 => rat 7 6
  | 8 => rat (-3617) 510
  | _ => zeroI

def rising (w : Box) (j : Nat) : Box :=
  (List.range j).foldl (fun r (i : Nat) => cmul r (cadd w (cint (i : Int)))) (cint 1)

def emcoef (w : Box) (j : Nat) : Box :=
  scale (rising w (2*j-1)) (div (bernoulli j) (fromInt (fact (2*j))))

def emerror (w : Box) (m J : Nat) : Interval :=
  let a := (List.range (2*J)).foldl (fun a (j : Nat) => mul a (cabs1 (cadd w (cint (j : Int))))) (rat 4 (6^(2*J)))
  let b := (power m (real (sub (fromInt (1-2*(J : Int))) w.re))).re
  let e := div (mul a b) (add w.re (fromInt (2*(J : Int)-1)))
  ⟨max 0 e.lo,e.hi,e.ok && e.hi ≥ 0⟩

def hurwitzTail (w : Box) (m J : Nat) : Box :=
  let z := cadd (cdiv (power m (csub (cint 1) w)) (csub w (cint 1))) (scale (power m (cneg w)) (rat 1 2))
  let z := (List.range J).foldl (fun z i =>
    let j := i+1
    cadd z (cmul (emcoef w j) (power m (csub (cint (1-2*(j : Int))) w)))) z
  cwiden z (emerror w m J)

def hz (w : Box) (m : Nat := 1) : Box :=
  let z := (List.range (64-m)).foldl (fun z i => cadd z (power (m+i) (cneg w))) (cint 0)
  cadd z (hurwitzTail w 64 8)

def center : Box := ⟨rat 1 2, rat 1413472514 100000000⟩
def halfzero : Box := ⟨rat 1 4, ⟨(rat 1413472504 200000000).lo,(rat 1413472524 200000000).hi,true⟩⟩
def f0 : Box := hz center
def secant : Box := scale (csub (hz (cadd center (real (rat 1 1000000)))) f0) (fromInt 1000000)

def rootTest : Bool := less (cabs1 f0) (rat 1 100000000) && greater (cabs2 secant) (rat 9 25)

def largeTest : Bool :=
  let w := cdiv (hz (csub (scale halfzero (fromInt 2)) (cint 1))) (csub halfzero (cint 1))
  greater (cabs2 w) (rat 9 400) && less (cabs2 halfzero) (rat 1296 25) && less (cabs2 (cadd halfzero (cint 1))) (rat 1369 25)

-- Finite p-prefix and fourth-order Euler-Maclaurin for its tail.
def pneg : Array Box := (List.range 417).toArray.map (fun n => if n=0 then cint 0 else power n (cneg halfzero))
def pref (k : Nat) : Box :=
  (List.range 16).foldl (fun a i =>
    let p := i+1
    (List.range (k*p)).foldl (fun a j => cadd a (cmul pneg[p]! pneg[k*p+j]!)) a) (cint 0)
def h0 : Box := hz (csub (scale halfzero (fromInt 2)) (cint 1)) 17
def h1 : Box := cneg ((List.range 16).foldl (fun z i => cadd z (csq pneg[i+1]!)) (cint 0))
def higher : Array Box := (List.range 4).toArray.map (fun i =>
  let j := i+1
  cmul (emcoef halfzero j) (hz (cadd (scale halfzero (fromInt 2)) (cint (2*(j : Int)-1))) 17))
def band (k : Nat) : Box :=
  let s := halfzero
  let w := csub (cint 1) s
  let a := cadd (pref k) (cmul (cdiv (csub (power k w) (power (2*k) w)) (csub s (cint 1))) h0)
  let a := cadd a (cmul (scale (csub (power k (cneg s)) (power (2*k) (cneg s))) (rat 1 2)) h1)
  let a := (List.range 4).foldl (fun a i =>
    let w := csub (cint (1-2*((i+1 : Nat) : Int))) s
    cadd a (cmul (csub (power k w) (power (2*k) w)) higher[i]!)) a
  let errconst := emerror s 1 4
  let psum := div (power 16 (real (sub (fromInt (-6)) (mul (fromInt 2) s.re)))).re (add (mul (fromInt 2) s.re) (fromInt 6))
  let ew := real (sub (fromInt (-7)) s.re)
  let err := mul (mul errconst psum) (add (power k ew).re (power (2*k) ew).re)
  cwiden a err

def bandTest (k : Nat) : Bool := greater (cabs2 (band k)) (rat 1 4)

-- The full evaluator is run independently by Lean's compiled evaluator. The
-- following purely integer rounding and tail/cutoff inequalities use ordinary
-- kernel-checked proofs. No theorem identifying the evaluator with complex zeta
-- is claimed (that bridge is proved in the accompanying manuscript).

theorem floorCeilEnclosure (n d : Int) (hd : 0 < d) :
    n / d * d ≤ n ∧ n ≤ ceilDiv n d * d := by
  constructor
  · exact Int.ediv_mul_le n (by omega)
  · have h := Int.ediv_mul_le (-n) (show d ≠ 0 by omega)
    unfold ceilDiv
    rw [Int.neg_mul]
    omega

theorem seriesTailConstants : 3 * (2 : Nat)^128 < 3^129 ∧
    3 * (2 : Nat)^128 < fact 49 := by decide

theorem largeBandCutoff (k : Nat) (hk : k ≥ 14) : 195 < k*k := by
  have h : 14*14 ≤ k*k := Nat.mul_le_mul hk hk
  omega

theorem leadingConstant : (5 : Nat)^4 < 8 * 3^4 := by decide

theorem roucheConstants :
    3 * 1000000 > 5 * (500000 + 2560) ∧
    2 * (1000000 + 2560) < 10000000 := by decide

theorem eulerMaclaurinConstant :
    3 * (36 * 5 * 15 + 36 * 37 * 12) < 13 * (25 * 12 * 15) := by decide

#print axioms floorCeilEnclosure
#print axioms seriesTailConstants
#print axioms largeBandCutoff
#print axioms leadingConstant
#print axioms roucheConstants
#print axioms eulerMaclaurinConstant

#eval rootTest
#eval largeTest
#eval (List.range 13).map (fun i => bandTest (i+1))

end ReciprocalBands
