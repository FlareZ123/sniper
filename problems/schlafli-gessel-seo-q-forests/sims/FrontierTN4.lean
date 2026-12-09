import Std

/-! Independent sparse integer certificate for the TN3/TN4 frontier.
No external algebra libraries. All signs are exact; the mathematical
reduction to these coefficients is in frontier-tn4-agent8.md. -/
namespace FrontierTN4
abbrev Exponent := Nat × Nat × Nat
abbrev Poly := Std.HashMap Exponent Int

def zero : Poly := {}
def put (p : Poly) (e : Exponent) (c : Int) : Poly :=
  let c := p.getD e 0 + c
  if c == 0 then p.erase e else p.insert e c

def mono (e : Exponent) (c : Int) : Poly := put zero e c
def one : Poly := mono (0,0,0) 1
def Q : Poly := mono (1,0,0) 1
def T : Poly := mono (0,1,0) 1
def Z : Poly := mono (0,0,1) 1
def add (p q : Poly) : Poly := q.fold (fun a e c => put a e c) p
def neg (p : Poly) : Poly := p.fold (fun a e c => put a e (-c)) zero
def sub (p q : Poly) : Poly := add p (neg q)
def mul (p q : Poly) : Poly :=
  p.fold (fun a (i,j,k) c => q.fold (fun b (l,m,n) d => put b (i+l,j+m,k+n) (c*d)) a) zero

def pow (p : Poly) (n : Nat) : Poly := (List.range n).foldl (fun a _ => mul a p) one
def q : Poly := add one Q
def rho : Poly := sub T one

def h (n : Nat) : Poly := ((List.range (n-1)).map (·+1)).foldl
  (fun a j => mul a (add Z (add (mul rho (pow q j)) (pow q n)))) one

def hs : Array Poly := (List.range 8).toArray.map h

def decode (m k : Nat) : List Nat := (List.range m).map (fun i => (k / m^i) % m)
def distinct (p : List Nat) : Bool := p.length == p.eraseDups.length

def invCount (p : List Nat) : Nat :=
  ((List.range p.length).map (fun i => ((List.range p.length).filter (fun j => i < j && p[i]! > p[j]!)).length)).foldl (·+·) 0

def det (s m : Nat) (unshifted : Bool) : Poly := Id.run do
  let mut out := zero
  for k in List.range (m^m) do
    let p := decode m k
    if distinct p then
      let mut term := one
      for i in List.range m do
        let j := p[i]!
        let v := hs[s+i+j]!
        term := mul term (if unshifted && i == 0 && j != 0 then mul T v else v)
      out := if invCount p % 2 == 0 then add out term else sub out term
  return out

def positive (p : Poly) : Bool := !p.isEmpty && p.fold (fun a _ c => a && c > 0) true
def plus (p : Poly) : Poly := p.fold (fun a e c => if c > 0 then put a e c else a) zero
def minus (p : Poly) : Poly := plus (neg p)
def coeff (p : Poly) (j : Nat) : Poly := p.fold (fun a (i,k,l) c => if l == j then put a (i,k,0) c else a) zero
def dz (p : Poly) : Nat := p.fold (fun a (_,_,k) _ => max a k) 0
def dT (p : Poly) : Poly := p.fold (fun a (i,j,k) c => if j > 0 then put a (i,j-1,k) (c * (Int.ofNat j)) else a) zero

def eq (p q : Poly) : Bool := (sub p q).isEmpty

def divQq (p : Poly) : Poly :=
  -- Used only for U4[Z^6]; exact division by Q^3 (1+Q)^6.
  -- First strip Q^3, then use six triangular divisions by (1+Q).
  let p := p.fold (fun a (i,j,k) c => put a (i-3,j,k) c) zero
  (List.range 6).foldl (fun p _ => Id.run do
    let mut rem := p
    let mut quot := zero
    let maxQ := p.fold (fun a (i,_,_) _ => max a i) 0
    for i in List.range maxQ do
      for ((a,b,c),d) in rem.toList do
        if a == i then
          quot := put quot (a,b,c) d
          rem := put (put rem (a,b,c) (-d)) (a+1,b,c) (-d)
    return quot) p

def substituteZ (p v : Poly) : Poly :=
  p.fold (fun a (i,j,k) c => add a (mul (mono (i,j,0) c) (pow v k))) zero

def checks : List Bool := Id.run do
  let d3 := det 1 3 false
  let d4 := det 1 4 false
  let u3 := det 0 3 true
  let u4 := det 0 4 true
  let a := (List.range 9).toArray.map (coeff d4)
  let p := plus d4
  let n := minus d4
  let g := divQq (coeff u4 6)
  let mut out := [dz d3 == 4, dz d4 == 8, dz u3 == 3, dz u4 == 7,
    eq (coeff d3 4) (neg (mul (pow q 4) (pow Q 4))),
    eq (coeff u4 7) (neg (mul (pow q 6) (pow Q 4))),
    eq (coeff u4 6) (mul (mul (pow Q 3) (pow q 6)) g), positive g]
  out := out ++ (List.range 4).map (fun j => positive (coeff d3 j))
  out := out ++ (List.range 4).map (fun j => positive (coeff u3 j))
  out := out ++ (List.range 4).map (fun j => positive a[j]!)
  out := out ++ [positive (neg a[7]!), positive (neg a[8]!)]
  out := out ++ [4,5,6].map (fun j => positive (plus a[j]!) && positive (minus a[j]!))
  out := out ++ [4,5].map (fun j => positive (sub (mul (plus a[j]!) (minus a[j+1]!)) (mul (minus a[j]!) (plus a[j+1]!))))
  out := out ++ [positive (sub (mul (dT p) n) (mul p (dT n)))]
  out := out ++ (List.range 7).map (fun j => positive (coeff u4 j))
  let v := (List.range 5).foldl (fun a j => add a (mul (mul (coeff d3 j) (pow g j)) (pow Q (4-j)))) zero
  out := out ++ [positive (neg v), positive (substituteZ d3 q), positive (substituteZ d4 q)]
  return out

def certificate : Bool := checks.all id
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exactCertificate : certificate = true := by native_decide
#print axioms exactCertificate
#eval checks.length
end FrontierTN4
