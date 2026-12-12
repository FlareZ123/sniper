import Std

namespace Agent15CZDFinite

-- Integer scaling removes all denominators without changing ratios or root counts.
def D : Nat := 5 * 1000^5

def params : List Nat := [D/1000,D/1000^2,D/1000^3,14*1000,5*1000,14,5]

def mulLinear (a : List Nat) (b : Nat) : List Nat :=
  (List.range (a.length+1)).map fun i => a.getD i 0 + if i=0 then 0 else b*a.getD (i-1) 0

def ordinary : List Nat := params.foldl mulLinear [1]

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def weights : List Nat := (List.range 8).map fun i => fact i * ordinary.getD i 0

def ratioOK (k : Nat) : Bool :=
  10*(weights.getD k 0)^2 > 41*(weights.getD (k-1) 0)*(weights.getD (k+1) 0)

-- Exact polynomial input (1+x/500)^500 (x^2-9x+27).
def falling (n k : Nat) : Nat := if k<=n then
  (List.range k).foldl (fun a j => a*(n-j)) 1 else 0

def scaledB (k : Nat) : Int :=
  27*(falling 500 k : Int)
  - (if 1<=k then 9*(k : Int)*500*(falling 500 (k-1) : Int) else 0)
  + (if 2<=k then (k : Int)*(k-1)*500^2*(falling 500 (k-2) : Int) else 0)

def image : List Int := (List.range 8).map fun i => (ordinary.getD i 0 : Int)*scaledB i

def deriv (p : List Int) : List Int :=
  (List.range (p.length-1)).map fun i => (i+1 : Nat)*(p.getD (i+1) 0)

def trim (p : List Int) : List Int := (p.reverse.dropWhile (· == 0)).reverse

def lc (p : List Int) : Int := p.getLastD 0

def sgn (x : Int) : Int := if x>0 then 1 else if x<0 then -1 else 0

-- Multiply by |lc b| then cancel the leading term. Positive scaling
-- preserves the sign of the eventual rational remainder.
def elim (a b : List Int) : List Int :=
  if a.length < b.length then a else
  let d := a.length-b.length
  let c : Int := (lc b).natAbs
  let q := sgn (lc b)*lc a
  trim ((List.range a.length).map fun i => c*a.getD i 0 -
       if d<=i then q*b.getD (i-d) 0 else 0)

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun g z => Nat.gcd g z.natAbs) 0
  if g==0 then p else p.map fun z => z/(g : Int)

def rem (a b : List Int) : List Int :=
  (List.range a.length).foldl (fun r _ => primitive (elim r b)) a

def next (a b : List Int) : List Int := (rem a b).map (-·)

def chain : List (List Int) := Id.run do
  let mut ps := [image, deriv image]
  for _ in List.range 6 do
    let a := ps.getD (ps.length-2) []
    let b := ps.getLastD []
    ps := ps ++ [next a b]
  return ps

def plusSigns : List Int := chain.map (fun p => sgn (lc p))

def minusSigns : List Int := chain.map fun p => if p.length % 2 == 0 then -sgn (lc p) else sgn (lc p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_ratio : ([1,2,3,4,5,6].all ratioOK) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sturm_degrees : chain.map List.length = [8,7,6,5,4,3,2,1] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sturm_plus : plusSigns = [1,1,1,-1,-1,1,1,1] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sturm_minus : minusSigns = [-1,1,-1,-1,1,1,-1,1] := by decide

#print axioms exact_ratio
#print axioms sturm_degrees
#print axioms sturm_plus
#print axioms sturm_minus
end Agent15CZDFinite
