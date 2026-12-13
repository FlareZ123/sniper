import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace DPVCardinality80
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

def cases : List (List Rat × List Rat × P × Rat × Nat × Nat × List P) := [
 ([2,0,0,1],[1,3,1,4],[4,-6,0,-2,36,-42,16],0,0,0, [[2,-3,0,-1,18,-21,8],[-1,0,-1,24,-35,16],[-57,80,7,-152,53],[-470,-34,1167,-2331],[20441,-45872,36486],[-571175,1042331],[-1]]),
 ([0,10,-21,20],[1,9,20,1],[0,0,1080,-200,540,-174,16],0,2,0, [[540,-100,270,-87,8],[-100,540,-261,32],[-20140,-12460,1809],[705511,-788312],[1]]),
 ([0,0,0,0],[1,1,1,1],[0,0,0,0,0,0,16],0,6,0, [[1]]),
 ([-26,25,-54,35],[7/100,321808/1225,660015/392,1],[-594,2313,-420,-815,120,132,16],-3,2,2, [[-66,301,-240,36,16],[301,-480,108,64],[2311,-6256,2884],[-55889,-2242],[-1]]),
 ([0,2,-3,3],[1,1,3,1],[-8,6,48,-42,24,-36,16],0,0,4, [[-4,3,24,-21,12,-18,8],[1,16,-21,16,-30,16],[61,-88,-193,120,26],[-1292,1970,3896,-3243],[-46573,403792,-278891],[8567908,-10015071],[-1]]),
 ([-26,25,-54,35],[7/100,366837/78400,3810215/3136,1],[-88451/128,201267/128,-420,-5835/8,120,132,16],-11/4,2,4, [[-731,2195,-1944,352,128],[2195,-3888,1056,512],[23643,-49376,24608],[-571753,590528],[1]]),
 ([-26,25,-54,35],[7/100,110158/1225,538575/392,1],[-807,1800,-420,-839,120,132,16],0,0,6, [[-807,1800,-420,-839,120,132,16],[600,-280,-839,160,220,32],[19512,-27080,-4749,8472,1780],[1758117,-4939360,2123341,950762],[-4259288779,2666748278,2109006340],[-8902305062907,10293691788259],[1]])]
def power (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (power p n)
def check (c : List Rat × List Rat × P × Rat × Nat × Nat × List P) : Bool :=
  let (b,β,w,z,m,n,ps) := c
  let (p,q) := polys b β
  b.length == 4 && β.length == 4 && β.all (fun a => decide (a > 0)) &&
  eqP (wr p q) w && w.length == 7 && w.getLast! == 16 &&
  posMultiple w (mul (power [-z,1] m) ps[0]!) &&
  (if m == 6 then ps == [[1]] && n == 0 && ev p z == 0 && ev q z == 0 && ev (der (der p)) z == 0 && ev (der (der q)) z == 0
   else sturm ps n && (if m == 2 then ev ps[0]! z != 0 && ev (der (der p)) z != 0 else m == 0))
def geometricCount (c : List Rat × List Rat × P × Rat × Nat × Nat × List P) : Nat :=
  let (_,_,_,_,m,n,_) := c
  n + (if m == 6 then 2 else if m == 2 then 1 else 0)
theorem exactCertificates : cases.all check = true := by decide +kernel
theorem sevenCounts : cases.map geometricCount = [0,1,2,3,4,5,6] := by decide
#print axioms exactCertificates
#print axioms sevenCounts
end DPVCardinality80
