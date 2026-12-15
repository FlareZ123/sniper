import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace KemenyBlock135

def B (l q : Rat) : Rat := l - 2*l*l/q + l*(4*l*l-1)/(3*q*q)
def P (k t : Nat) : Rat :=
  let l : Rat := (k : Rat)-1
  let q : Rat := t + 2*l
  2*B l q - 2 + 3/q

def lollipop (n k : Nat) : Rat :=
  let a : Rat := k
  let b : Rat := (n : Rat)-a
  let q := a*(a-1)+2*b
  2*B b q - 2 + 3/q + 2*(a-1)^3/(q*q)

def best (n : Nat) : Rat :=
  ((List.range (n-1)).map fun k => lollipop n (k+1)).foldl max 0

def coarse (k t : Nat) : Rat :=
  let a : Rat := k
  let q := a*(a-1)+(t : Rat)
  a/2*(1-2/q)^2-1/a

def refined (k t s d : Nat) : Rat :=
  let a : Rat := k
  let q : Rat := s+t
  let z := q-(d : Rat)
  let h := max (2*(d : Rat)) ((s : Rat)-d-((k : Rat)-1-d)*((k : Rat)-2))
  let f := (a/4*z*z-(a/4-(a-1)/a)*h*z-z*(z-(a-1+t))/a)/(q*q)
  2*max f 0 - 1/a

def inclusive (a b : Nat) : List Nat := (List.range (b+1-a)).map (·+a)

def coarseChecks : Bool :=
  (inclusive 3 15).all (fun k => decide (P k 4 > coarse k 4)) &&
  (inclusive 10 15).all (fun k => decide (P k 2 > coarse k 2)) &&
  (inclusive 9 15).all (fun k => decide (best k > coarse k 0))

theorem coarse_ok : coarseChecks = true := by decide +kernel

def admissible (k s d : Nat) : Bool :=
  decide (2*(k-1) <= s-d ∧ s-d <= d*(k-1)+(k-1-d)*(k-2) ∧ s <= (k-1)*(k-2)+2*d)

def failures (k t : Nat) : List (Nat × Nat) :=
  let target := if t=0 then best k else P k t
  ((inclusive (2*k) (k*(k-1))).filter (fun s => s % 2 == 0)).flatMap fun s =>
    ((inclusive 2 (k-1)).filter fun d => admissible k s d && decide (refined k t s d >= target)).map fun d => (s,d)

theorem positive_volume_ok : (inclusive 3 9).all (fun k => (failures k 2).isEmpty) = true := by decide +kernel

theorem zero_volume_residual : (inclusive 3 8).map (fun k => failures k 0) =
  [[(6,2)],[(8,2),(10,2)],[(12,2),(14,2),(16,2)],[],[],[]] := by decide +kernel


def Rup (k d e : Nat) (adj : Bool) : Rat :=
  let c : Nat := if adj then 2+(d+e-k) else d+e+2-k
  if c=0 then (k : Rat)/4 else min ((k : Rat)/4) (2/(c : Rat))

def Rlo (d e : Nat) : Rat := ((d : Rat)+e-2)/((d : Rat)*e-1)

def profiles : List (List Nat) := (inclusive 2 4).flatMap fun a =>
  (inclusive 2 4).flatMap fun b => (inclusive 2 4).flatMap fun c =>
    (inclusive 2 4).map fun d => [a,b,c,d]

def profF (s d : Nat) (es : List Nat) : Rat :=
  let w := fun i => es.getD i 0
  let rs := ((List.range 4).map fun i => (w i : Rat)*Rup 5 d (w i) (i<d)).sum
  let pair := ((List.range 4).flatMap fun i => (List.range i).map fun j =>
    (w i : Rat)*(w j : Rat)*Rlo (w i) (w j)).sum
  (((s : Rat)-d)*rs-pair)/((s : Rat)^2)

def vmin (s : Nat) : Rat :=
  ((inclusive 2 4).flatMap fun d => ((inclusive 2 4).filter fun e => d+e+6<=s).map fun e =>
    Rlo d e / 2).foldl min 1

def profileChecks : Bool := [12,14,16].all fun s => (inclusive 2 4).all fun d =>
  profiles.all fun es =>
    if es.sum + d == s && (List.range 4).all (fun i => i<d || es.getD i 0 <= 3) then
      decide (2*profF s d es - vmin s < best 5) else true

theorem profiles_ok : profileChecks = true := by decide +kernel

abbrev Mat := List (List Rat)
def entry (A : Mat) (i j : Nat) : Rat := (A.getD i []).getD j 0

def inverseCheck (n : Nat) (L Z : Mat) : Bool :=
  (List.range n).all fun i => (List.range n).all fun j =>
    decide (((List.range n).map fun k => entry L i k * entry Z k j).sum = if i=j then 1 else 0)

def tinyScore (d : List Rat) (Z : Mat) (a b : Nat) : Rat :=
  let n := d.length
  let ix := List.range n
  let q := d.sum
  let w := fun r i => (if i=r then 1 else 0) - d.getD i 0/q
  let f := fun r => (ix.flatMap fun i => ix.map fun j => w r i*entry Z i j*w r j).sum
  let v := fun i => entry Z i a - entry Z i b
  let mu := (ix.map fun i => d.getD i 0*v i).sum
  f a+f b-(ix.map fun i => d.getD i 0*(v i)^2).sum+mu^2/q

def tinyScores (d : List Rat) (Z : Mat) : List Rat :=
  (List.range d.length).flatMap fun b => (List.range b).map fun a => tinyScore d Z a b

def L3 : Mat := [[2,-1],[-1,2]]
def Z3 : Mat := [[2/3,1/3],[1/3,2/3]]
def L4 : Mat := [[2,-1,0],[-1,2,-1],[0,-1,2]]
def Z4 : Mat := [[3/4,1/2,1/4],[1/2,1,1/2],[1/4,1/2,3/4]]
def LD : Mat := [[3,-1,-1],[-1,3,-1],[-1,-1,2]]
def ZD : Mat := [[5/8,3/8,1/2],[3/8,5/8,1/2],[1/2,1/2,1]]

theorem inverse_ok : inverseCheck 2 L3 Z3 && inverseCheck 3 L4 Z4 && inverseCheck 3 LD ZD = true := by decide +kernel

theorem tiny_ok : tinyScores [2,2,2] Z3 = [0,0,0] ∧
  tinyScores [2,2,2,2] Z4 = [0,-3/8,0,0,-3/8,0] ∧
  tinyScores [3,3,2,2] ZD = [-9/200,9/800,9/800,9/800,9/800,-8/25] := by decide +kernel

#print axioms profiles_ok
#print axioms inverse_ok
#print axioms tiny_ok

#print axioms coarse_ok
#print axioms positive_volume_ok
#print axioms zero_volume_residual
end KemenyBlock135
