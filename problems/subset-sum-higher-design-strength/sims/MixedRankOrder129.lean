import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace MixedRankOrder129

-- All natural-number calculations; no group-theoretic bridge claimed here.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1

def partAux : Nat -> Nat -> Nat -> Nat
  | 0, _, _ => 1
  | f+1, m, p => if m%p==0 then p*partAux f (m/p) p else 1

def part (m p : Nat) : Nat := partAux m m p
def primes : List Nat := [3,5,7,11,13,17]
def rad (m : Nat) : Nat := primes.foldl (fun a q => if m%q==0 then a*q else a) 1
def divs (m : Nat) : List Nat := (List.range (m+1)).filter (fun d => d>0 && m%d==0)

def H (m k d h : Nat) : Nat :=
  if h>k then 0 else if d>k then 2*(k-h+1)
  else d*(choose (2*(m/d)-2) ((k-h)/d)+choose (m/d-1) ((k-h)/(2*d)))

def HD (m k d h0 : Nat) : Nat :=
  let h := if h0%2==0 then h0+d else h0
  if h>k then 0 else if 2*d>k then k-h+1
  else d*choose (m/d-2) ((k-h)/(2*d))

def term (signed : Bool) (m k d h : Nat) : Nat :=
  if signed then HD m k d h else H m k d h

def mult (rank2 : Bool) (m p d : Nat) : Nat :=
  let pb := part d p
  let pa := part m p
  if rank2 && pb>pa/p then 0 else
    let pp := if pb==p then 1 else if rank2 then pa/p else pb/p
    primes.foldl (fun a q => if q != p && d%q==0 then a*(part m q-1) else a) pp

def tail (rank2 signed : Bool) (m p k : Nat) : Nat :=
  (divs m).foldl (fun a d => if d>p && d%p==0 then
    a+mult rank2 m p d * ((List.range (p-1)).foldl
      (fun z i => z+term signed m k d ((d/p)*(i+1))) 0) else a) 0

def maxJ (signed : Bool) (m p k : Nat) : Nat :=
  (divs m).foldl (fun a d => if d%rad m==0 && d<=m/p then
    max a ((List.range (min d (k+1))).foldl (fun z h =>
      if h>0 && Nat.gcd h d==1 then z+term signed m k d h else z) 0) else a) 0

def sgn (n : Nat) : Int := if n%2==0 then 1 else -1

def scalarMin (p g s r : Nat) : Nat :=
  let a := r*(r+1)/2-(if r==p then 1 else 0)
  let b := if r<=p-2 then (p-r-1)*(p-r-2)/2 else 0
  let c := p*(p-1)-a-b
  let O : Int := sgn s * ((Int.ofNat (a*choose (2*g-3) s)) - (Int.ofNat (c*choose (2*g-3) (s-1))) + (Int.ofNat (b*choose (2*g-3) (s-2))))
  let t := s/2
  let w := (p*s+r)/2-p*t
  let aa := min w (p-1)
  let E : Int := sgn t * ((Int.ofNat (aa*choose (g-2) t)) - (Int.ofNat ((p-1-aa)*choose (g-2) (t-1))))
  min (O+E).natAbs (O-E).natAbs

-- The high-band terminal profiles have s >= 3, so all s-2,t-1 indices here are valid.
def pass (rank2 : Bool) (g s r : Nat) : Bool :=
  let p:=3; let m:=p*g; let k:=p*s+r
  let L:=tail rank2 false m p k
  let J:=maxJ false m p k
  scalarMin p g s r > L+J && p*(choose (2*g-2) s-choose (g-1) (k/(2*p)))>2*(p-1)*L

def rank2Cells : List (Nat × Nat × Nat) :=
  [(15,3,1),(15,3,3),(15,5,1),(21,3,1),(21,3,3),(33,3,1),(33,3,3),(39,3,1),(39,3,3),(45,3,3),(51,3,3)]
def inactiveCells : List (Nat × Nat × Nat) := [(25,3,1),(25,3,3),(49,3,3)]

def weakCells : List (Nat × Nat) :=
  [(25,3),(49,3),(75,3),(121,3),(125,3),(147,3),(169,3),(175,3),
   (25,4),(25,5),(25,6),(25,7),(25,9),(25,10),(25,11)]

def nPass (g : Nat) : Bool :=
  3*choose (2*g-2) 3>12*choose (g-1) 2+8*tail false false (3*g) 3 14

def wPass (g j : Nat) : Bool :=
  let k := (2*j+1)*3-1
  3*(choose (g-2) j-choose (g-2) (j-1))>4*tail false true (3*g) 3 k+6*maxJ true (3*g) 3 k

theorem rank2_terminal : rank2Cells.all (fun c => pass true c.1 c.2.1 c.2.2) = true := by decide +kernel
theorem inactive_terminal : inactiveCells.all (fun c => pass false c.1 c.2.1 c.2.2) = true := by decide +kernel
theorem active_nonweak_terminal : ([25,49,75] : List Nat).all nPass = true := by decide +kernel
theorem active_weak_terminal : weakCells.all (fun c => wPass c.1 c.2) = true := by decide +kernel

def allGs : List Nat := rank2Cells.map Prod.fst ++ inactiveCells.map Prod.fst ++ [25,49,75] ++ weakCells.map Prod.fst
theorem primary_coverage : allGs.all (fun g => primes.foldl (fun a q => a*part (3*g) q) 1 == 3*g) = true := by decide +kernel

#print axioms rank2_terminal
#print axioms inactive_terminal
#print axioms active_nonweak_terminal
#print axioms active_weak_terminal
#print axioms primary_coverage
end MixedRankOrder129
