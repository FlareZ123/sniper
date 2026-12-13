import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace DPVLongBlock80
abbrev P := List Rat
-- Coefficients in ascending order. Normalize only trailing zeros.
def norm (p : P) : P := ((p.reverse.dropWhile (· == 0)).reverse)
def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q
def scale (a : Rat) (p : P) : P := p.map (a * ·)
def sub (p q : P) : P := add p (scale (-1) q)
def mul : P → P → P
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def der (p : P) : P := (p.zipIdx.map fun (a,i) => a * (i : Rat)).drop 1
def ev (p : P) (x : Rat) : Rat := p.foldr (fun a b => a + x*b) 0
def eqP (p q : P) : Bool := norm p == norm q
def step (b β : Rat) (p q : P) : P := norm (sub (mul [-b,1] p) (scale β q))
def polys (b β : List Rat) : P × P :=
  let p2 := step b[0]! β[0]! [0,1] [1]
  let p3 := step b[1]! β[1]! p2 [0,1]
  let p4 := step b[2]! β[2]! p3 p2
  let p5 := step b[3]! β[3]! p4 p3
  (p3,p5)
def wr (p q : P) : P := norm (sub (mul [0,1] (sub (mul (der p) (der (der q))) (mul (der (der p)) (der q)))) (sub (mul p (der (der q))) (mul (der (der p)) q)))
-- Positive scaling is allowed in a Sturm chain. Exact Euclidean division.
def remAux : Nat → P → P → P
  | 0, p, _ => norm p
  | n+1, p, q =>
    let p := norm p
    if p.isEmpty || q.isEmpty || p.length < q.length then p else
      remAux n (sub p (List.replicate (p.length-q.length) 0 ++ scale (p.getLast! / q.getLast!) q)) q
def remP (p q : P) : P := remAux (p.length+1) p q
def posMultiple (p q : P) : Bool :=
  let p := norm p; let q := norm q
  if p.isEmpty || q.isEmpty then false else
    let r := p.getLast! / q.getLast!
    decide (r > 0) && eqP p (scale r q)
def links : List P → Bool
  | a::b::c::rest => posMultiple (scale (-1) (remP a b)) c && links (b::c::rest)
  | _ => true
def sign (r : Rat) : Int := if r > 0 then 1 else if r < 0 then -1 else 0
def signs (neg : Bool) (ps : List P) : List Int := ps.map fun p =>
  (if neg && (p.length-1)%2 == 1 then -1 else 1) * sign p.getLast!
def changes : List Int → Nat
  | a::b::rest => (if a != b then 1 else 0) + changes (b::rest)
  | _ => 0
def sturm (ps : List P) (n : Nat) : Bool :=
  ps.length >= 2 && ps.all (fun p => !(norm p).isEmpty && norm p == p) &&
  posMultiple (der ps[0]!) ps[1]! && links ps && ps.getLast!.length == 1 &&
  changes (signs true ps) == changes (signs false ps) + n

def power (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (power p n)

-- Atom pair total weight 1/4; delta is positive-side minus negative-side weight.
def momentPoly (d : List Rat) : P :=
  ([0,1,2,3] : List Nat).foldl (fun p i =>
    let t : Rat := 10000 * ((i+1 : Nat) : Rat)
    let v : Rat := d[i]!
    add p (add (scale ((1/4+v)/2) (power [-t,1] 7))
               (scale ((1/4-v)/2) (power [t,1] 7)))) []

def sturmAux : Nat → P → P → List P
 | 0, _, _ => []
 | k+1, a, b =>
   if b.length <= 1 then [b] else
     let r := norm (scale (-1) (remP a b))
     b :: sturmAux k b r
def sturmSeq (p : P) : List P := p :: sturmAux p.length p (norm (der p))

def divAux : Nat → P → P → P
 | 0, _, _ => []
 | k+1, p, q =>
   let p := norm p
   if p.isEmpty || q.isEmpty || p.length < q.length then [] else
     let t := List.replicate (p.length-q.length) 0 ++ [p.getLast! / q.getLast!]
     add t (divAux k (sub p (mul t q)) q)

def cases7 : List (Rat × Rat × List Rat × Rat × Nat × Nat) := [
 (-2,0,[(-13395999996099999937/960000000000000000000),(11313999996999999937/4800000000000000000000),(-5683999998499999937/43200000000000000000000),0],0,0,0),
 (-10,10,[(-70868001239/960000000000),(57542001239/4800000000000),(-28852001239/43200000000000),0],0,2,0),
 (4,-2,[(6373999997599999433/240000000000000000000),(-5576000012449999433/1200000000000000000000),(2806000037199999433/10800000000000000000000),0],0,0,2),
 (1,(7/4),[(-42319989566599127871244114354403799499736831/7680000000000309119990524800000000000000000000),(-5320001906350698210965614555596200500263169/9600000000000386399988156000000000000000000000),(12080002945401357235848873850365804502368521/345600000000013910399573616000000000000000000000),0],-3,2,2),
 (-2,2,[(-14044000243900000063/960000000000000000000),(11476000244800000063/4800000000000000000000),(-5756000246300000063/43200000000000000000000),0],0,0,4),
 (1,(7/4),[(-299536155767847912432210796855534548776481396212149/54358179840001520391252858768998400000000000000000000),(-37654375834802750814522112017284651223518603787851/67947724800001900489066073461248000000000000000000000),(9500100472328117430347515712068651223518603787851/271790899200007601956264293844992000000000000000000000),0],(-11/4),2,4),
 (1,(7/4),[(-52899986490250189/9600000000000000000),(-26600009891749811/48000000000000000000),(15100003861749811/432000000000000000000),0],0,0,6)]

def check7 (c : Rat × Rat × List Rat × Rat × Nat × Nat) : Bool :=
  let (a,b,d,z,m,n) := c
  let p := momentPoly d
  let q : P := [b,0,a,1]
  let w := wr q p
  let factor := power [-z,1] m
  let r := norm (divAux (w.length+1) w factor)
  let ps := sturmSeq r
  d.length == 4 && d.all (fun v => decide (-1/4 < v) && decide (v < 1/4)) &&
  w.length == 9 && decide (w.getLast! > 0) &&
  eqP w (mul factor r) && sturm ps n &&
  (if m == 2 then ev r z != 0 && ev (der (der q)) z != 0 else m == 0)

def count7 (c : Rat × Rat × List Rat × Rat × Nat × Nat) : Nat :=
  let (_,_,_,_,m,n) := c
  n + (if m == 2 then 1 else 0)

-- Individual kernel replay reduces each certificate separately.
theorem row0 : check7 cases7[0]! = true := by decide +kernel
theorem row1 : check7 cases7[1]! = true := by decide +kernel
theorem row2 : check7 cases7[2]! = true := by decide +kernel
theorem row3 : check7 cases7[3]! = true := by decide +kernel
theorem row4 : check7 cases7[4]! = true := by decide +kernel
theorem row5 : check7 cases7[5]! = true := by decide +kernel
theorem row6 : check7 cases7[6]! = true := by decide +kernel
theorem allCounts : cases7.map count7 = [0,1,2,3,4,5,6] := by decide
#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
#print axioms allCounts
-- Sextic targets in the general lifting proof, independent of K.
-- (a,c,B,D,E,z,m,n), m=2 iff one double root; n counts other simple roots.
def targets : List (Rat × Rat × Rat × Rat × Rat × Rat × Nat × Nat) := [
 (-2,0,-3,1,-1,0,0,0),
 (-10,10,-9,0,0,0,2,0),
 (4,-2,8,-66,36,0,0,2),
 (1,7/4,20,390,771/2,-3,2,2),
 (-2,2,-2,1,1,0,0,4),
 (1,7/4,20,5555/16,67089/256,-11/4,2,4),
 (1,7/4,20,402,300,0,0,6)]

def checkTarget (t : Rat × Rat × Rat × Rat × Rat × Rat × Nat × Nat) : Bool :=
 let (a,c,b,d,e,z,m,n) := t
 let q : P := [c,0,a,1]
 let p : P := [e,0,d,0,b,1]
 let w := wr q p
 let f := power [-z,1] m
 let r := norm (divAux (w.length+1) w f)
 w.length == 7 && w.getLast! == 16 && eqP w (mul f r) && sturm (sturmSeq r) n &&
 (if m == 2 then ev r z != 0 && ev (der (der q)) z != 0 && ev [-c,0,a,2] z != 0 else m == 0)

theorem targetChecks : targets.all checkTarget = true := by decide +kernel
#print axioms targetChecks
end DPVLongBlock80
