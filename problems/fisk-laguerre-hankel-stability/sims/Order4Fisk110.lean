import Std
namespace Order4Fisk110
set_option maxRecDepth 200000
set_option maxHeartbeats 0
abbrev Poly := List Int

def scale : Nat := 1000000

def fLower (a b : Nat) : Nat :=
  let A := a^4
  let B := b^4
  scale * A * (3*B-A) * B / (A+B)^3

def boxSum (i k : Nat) : Nat :=
  (List.range 40).foldl (fun s j =>
    let b := (i+1)*(400+5*j*(k+1))
    if 10*b <= 13*40000 then
      s + min (fLower (i*(100+j*k)) 10000) (fLower b 40000)
    else s) 0

def boxOK (i k : Nat) : Bool :=
  decide (boxSum i k * i*k > 670000000+56000*i*k)

def rowOK (i : Nat) : Bool := (List.range 18).all (fun k => boxOK i (k+35))

def add : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def smul (c : Int) (p : Poly) : Poly := p.map (fun x => c*x)
def sub (p q : Poly) : Poly := add p (smul (-1) q)
def maxabs (p : Poly) : Nat := p.foldl (fun a x => max a x.natAbs) 0

def encode (base : Int) (p : Poly) : Int := p.foldr (fun v z => v+base*z) 0

def decode (base : Int) : Nat -> Int -> Poly
  | 0, _ => []
  | n+1,z =>
    let d := z % base
    let c := if d >= base/2 then d-base else d
    c::decode base n ((z-c)/base)

def mul (p q : Poly) : Poly :=
  if p.isEmpty || q.isEmpty then [] else
  let base : Int := Int.ofNat (2*(min p.length q.length)*maxabs p*maxabs q+2)
  decode base (p.length+q.length-1) (encode base p * encode base q)

def derivAux : Nat -> Poly -> Poly
  | _, [] => []
  | k, a::p => (Int.ofNat k*a)::derivAux (k+1) p

def deriv (p : Poly) : Poly := derivAux 1 (p.drop 1)
def fact (n : Nat) : Nat := (List.range n).foldl (fun s i => s*(i+1)) 1

def lagAux : Nat -> Nat -> Nat -> Poly
  | 0, _, c => [Int.ofNat c]
  | r+1, k, c => Int.ofNat c :: lagAux r (k+1) (c*(r+1)/((k+1)*(k+4)))
def lag (n : Nat) : Poly := lagAux n 0 (fact (n+3)/6)
def alt : Bool -> Poly -> Poly
  | _, [] => []
  | b, x::p => (if b then x else -x)::alt (!b) p

def evenAlt : Bool -> Poly -> Poly
  | _, [] => []
  | b, [x] => [if b then x else -x]
  | b, x::_::p => (if b then x else -x)::evenAlt (!b) p

def modulus (n : Nat) : Poly := let r := lag n; evenAlt true (mul r (alt true r))
def densityNumerator (n : Nat) : Poly :=
  let p := modulus n
  let dp := deriv p
  let v := add (mul p dp) (0 :: sub (mul p (deriv dp)) (mul dp dp))
  add (mul p v) (smul 2 (0 :: sub (mul p (deriv v)) (smul 2 (mul dp v))))
def finiteOK (n : Nat) : Bool :=
  let w := densityNumerator n
  (modulus n).all (fun c => decide (c > 0)) &&
  decide (w.headD 0 > 0) && (w.drop 1).all (fun c => decide (c <= 0)) && (w.drop 1).any (fun c => decide (c < 0))
end Order4Fisk110
