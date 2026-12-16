import Std
namespace TransportJensen85
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Polynomial monomials use base seven codes. All products have total degree <= 6.
abbrev Poly := Std.HashMap Nat Int
abbrev Vec := Array Int
abbrev Mat := Array Vec

def zero : Poly := {}
def coeff (p : Poly) (k : Nat) : Int := p.getD k 0
def addTerm (p : Poly) (k : Nat) (v : Int) : Poly := p.insert k (coeff p k + v)
def const (v : Int) : Poly := addTerm zero 0 v
def add (p q : Poly) : Poly := q.toList.foldl (fun r (k,v) => addTerm r k v) p
def scale (s : Int) (p : Poly) : Poly := p.toList.foldl (fun r (k,v) => addTerm r k (s*v)) zero
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def mul (p q : Poly) : Poly := Id.run do
  let mut r := zero
  for (i,u) in p.toList do
    if u != 0 then
      for (j,v) in q.toList do
        if v != 0 then r := addTerm r (i+j) (u*v)
  return r

def prod (ps : List Poly) : Poly := ps.foldl mul (const 1)
def shift (p : Poly) (n : Int) : Poly := add p (const n)
def lin (v : Vec) : Poly := Id.run do
  let mut r := zero
  for i in [:v.size] do r := addTerm r (7^i) v[i]!
  return r

def deriv (p : Poly) (i : Nat) : Poly := Id.run do
  let mut r := zero
  let t := 7^i
  for (k,v) in p.toList do
    let e := (k/t)%7
    if e>0 then r := addTerm r (k-t) ((Int.ofNat e)*v)
  return r

def atOne (p : Poly) : Int := p.toList.foldl (fun a (_,v) => a+v) 0

def B4 (u : Poly) (n : Int) : Poly := prod [shift u n, shift u (n-1), shift u (n-2), shift u (n-3)]
def B3 (u : Poly) (n : Int) : Poly := scale 4 (prod [shift u n, shift u (n-1), shift u (n-2)])
def active (h p : Poly) : Poly := if atOne h > 0 then p else zero

-- Each chamber's rows are its five primitive ray generators.
def chambers : Array Mat := #[
  #[#[0,1,1,0,1],#[0,1,2,1,1],#[0,2,2,1,1],#[0,3,3,2,2],#[1,1,1,1,1]],
  #[#[0,1,1,0,1],#[0,2,2,1,1],#[1,1,1,1,1],#[1,1,2,1,1],#[1,2,2,1,1]],
  #[#[0,1,1,0,1],#[0,1,2,1,1],#[0,2,2,1,1],#[1,1,1,1,1],#[1,1,2,1,1]],
  #[#[0,1,1,0,1],#[0,1,2,1,1],#[1,1,1,1,1],#[1,1,2,1,1],#[1,1,3,1,2]],
  #[#[0,1,2,1,1],#[1,1,1,1,1],#[1,1,2,1,1],#[1,1,3,1,2],#[1,1,4,2,2]],
  #[#[0,0,1,0,0],#[0,1,1,0,0],#[0,1,1,0,1],#[0,2,2,1,1],#[1,2,2,1,1]],
  #[#[0,0,1,0,0],#[0,1,1,0,1],#[0,2,2,1,1],#[1,1,2,1,1],#[1,2,2,1,1]],
  #[#[0,0,1,0,0],#[0,1,1,0,1],#[0,1,2,1,1],#[0,2,2,1,1],#[1,1,2,1,1]],
  #[#[0,0,1,0,0],#[0,1,1,0,1],#[0,1,2,1,1],#[1,1,2,1,1],#[1,1,3,1,2]],
  #[#[0,0,1,0,0],#[0,1,2,1,1],#[1,1,2,1,1],#[1,1,3,1,2],#[1,1,4,2,2]],
  #[#[0,0,1,0,0],#[0,0,2,0,1],#[0,1,1,0,1],#[0,1,2,1,1],#[1,1,3,1,2]],
  #[#[0,0,1,0,0],#[0,0,2,0,1],#[0,1,2,1,1],#[1,1,3,1,2],#[1,1,4,2,2]],
  #[#[0,0,1,0,0],#[0,0,2,0,1],#[0,0,3,1,1],#[0,1,2,1,1],#[1,1,4,2,2]]]

def coord (r : Mat) (i : Nat) : Poly := lin (r.map (fun v => v[i]!))

def polynomial (r : Mat) : Poly := Id.run do
  let a := coord r 0; let b := coord r 1; let c := coord r 2
  let d := coord r 3; let e := coord r 4
  let f := sub (sub (add (add a b) c) d) e
  let cols := #[d,e,f]
  let mut P := scale 6 (prod [shift a 2,shift a 1,shift b 2,shift b 1])
  for z in cols do
    let h := sub b z; let u := add a h
    P := sub P (active u (B4 u 3))
    P := add P (active h (add (B4 h 2) (mul (shift a 1) (B3 h 1))))
  for i in [:3] do
    for j in [i+1:3] do
      let h := sub (sub b cols[i]!) cols[j]!
      let H := add a h
      P := add P (active H (sub (mul (shift a 2) (B3 H 1)) (B4 H 2)))
      P := add P (active h (B4 h 0))
  return P

-- A positive pivot p reduces PSD to p*C - b*b^T. Zero diagonal and
-- nonzero off-diagonal cannot be PSD. This fraction-free test is exact.
def psd (fuel : Nat) (M : Mat) : Bool :=
  match fuel with
  | 0 => M.isEmpty
  | fuel+1 => Id.run do
    if (List.range M.size).any (fun i => M[i]![i]! < 0) then return false
    match (List.range M.size).find? (fun i => M[i]![i]! > 0) with
    | none => return M.all (fun r => r.all (· == 0))
    | some i =>
      let p := M[i]![i]!
      let ids := (List.range M.size).filter (· != i)
      let N := ids.toArray.map (fun j => ids.toArray.map (fun k => p*M[j]![k]! - M[j]![i]!*M[i]![k]!))
      return psd fuel N

def degree (k : Nat) : Nat := (List.range 5).foldl (fun a i => a + (k/(7^i))%7) 0

def coefficientMatrices (P : Poly) : Array (Nat × Mat) := Id.run do
  let g := (List.range 5).toArray.map (deriv P)
  let q := (List.range 5).toArray.map fun i => (List.range 5).toArray.map fun j => sub (mul g[i]! g[j]!) (mul P (deriv g[i]! j))
  let mut result := #[]
  for k in [:7^5] do
    if degree k <= 6 then
      let M := q.map fun r => r.map fun p => coeff p k
      if M.any (fun r => r.any (· != 0)) then result := result.push (k,M)
  return result

def check (r : Mat) (expected : Nat) : Bool := Id.run do
  let P := polynomial r
  if coeff P 0 != 24 || !(P.toList.all (fun (_,v) => v>=0)) then return false
  let M := coefficientMatrices P
  return M.size == expected && M.all (fun (_,m) => psd 5 m)

-- Certificate counts from independent SymPy exact chamber enumeration.
def expected : Array Nat := #[250,391,343,391,456,55,163,127,163,205,55,80,25]

-- The literal polynomials are independently regenerated and all nonzero
-- coefficient matrices tested by the Lean implementation.
set_option maxHeartbeats 0 in
theorem allCoefficients : ((List.range 13).all (fun i => check chambers[i]! expected[i]!)) = true := by native_decide
#print axioms allCoefficients
end TransportJensen85
