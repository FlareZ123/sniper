import Lean

namespace TernaryPowerWitness

def interval (n i d : Nat) : Nat :=
  ((List.range d).map (fun j => 3^((i+j)%n))).foldl (· + ·) 0

def support (n mask : Nat) : List Nat :=
  (if mask.testBit 0 then [0] else []) ++
  (List.range (n-1)).flatMap (fun d =>
    if mask.testBit (d+1) then (List.range n).map (fun i => interval n i (d+1)) else [])

def counts (n mask : Nat) : Array Nat := Id.run do
  let es := support n mask
  let mut c := Array.replicate (3^n) 0
  for x in es do
    for y in es do
      if x <= y then
        c := c.set! (x+y) (c[x+y]! + 1)
  return c

def digit (a i : Nat) : Nat := (a / 3^i) % 3

def low (n t threshold r : Nat) : Nat :=
  ((List.range n).map (fun i =>
    ((digit t i + r + if digit t ((i+n-1)%n) >= threshold then 1 else 0)%3)*3^i)).foldl (· + ·) 0

def lowCheck (n : Nat) : Bool :=
  ((List.range (2^n)).drop 2).all (fun mask =>
    let c := counts n mask
    ((List.range (3^(n-1))).drop 1).any (fun t =>
      c[t]! == 1 && c[t+(3^n-1)/2]! == 0 &&
      [1,2].all (fun k => [0,1,2].all (fun r => c[low n t k r]! == 0))))

def primeCheck (n : Nat) : Bool :=
  ((List.range (2^n)).drop 2).all (fun mask =>
    let c := counts n mask
    let N := (3^n-1)/2
    ((List.range N).drop 1).any (fun t => c[t]! == 1 && c[t+N]! == 0))

abbrev State := Nat × Nat × Nat

def step (n t c r : Nat) : Nat × Nat := Id.run do
  let mut out := 0
  let mut nxt := 0
  for i in List.range n do
    let s := digit t i + r + (if c.testBit i then 1 else 0)
    out := out + (s%3)*3^i
    nxt := nxt + (s/3)*2^i
  return (out,nxt)

def transitions (n t : Nat) (C : Array Nat) (s : State) : List State :=
  [0,1,2].filterMap (fun r =>
    let (a,c) := step n t s.1 r
    let f := (if r != 0 then 1 else 0) + (if r != 2 then 2 else 0)
    if C[a]! != 0 then some (c,s.2.1 ||| f,min 2 (s.2.2+1)) else none)

def closure (n t : Nat) (C : Array Nat) (start : List State) : List State :=
  ((List.range (8*2^n)).foldl (fun seen _ =>
    (seen ++ seen.flatMap (transitions n t C)).eraseDups) start)

def noAlias (n A B : Nat) (C : Array Nat) : Bool :=
  (List.range (2^(n-1))).all (fun i =>
    let start := transitions n A C (2*i,0,0)
    let seen := closure n B C start
    seen.all (fun s => (transitions n B C s).all (fun r => seen.contains r)) &&
    !(seen.contains (i,3,2)))

def W5 : List (List Nat) := [
 [1,1,0,0,0],[1,0,0,0,0],[1,1,1,1,0],[1,1,0,0,0],
 [1,1,0,0,0],[1,0,0,0,0],[1,2,2,1,0],[1,1,1,0,0],
 [2,0,0,0,0],[1,1,1,0,0],[1,1,1,1,0],[1,1,1,1,0],
 [1,0,1,0,0],[1,0,1,0,0],[2,2,2,2,0],[1,1,1,1,0],
 [1,1,0,0,0],[1,1,0,0,0],[1,1,1,1,0],[1,1,0,0,0],
 [1,1,0,0,0],[1,0,1,0,0],[1,2,2,1,0],[1,1,1,1,0],
 [1,2,1,0,0],[1,2,1,0,0],[1,1,1,1,0],[1,2,1,0,0],
 [1,1,2,0,0],[1,1,2,0,0]]

def value (ds : List Nat) : Nat :=
  ds.foldr (fun d s => d + 3*s) 0

def degree5Check : Bool :=
  W5.length == 30 && (List.range 30).all (fun i =>
    let mask := i+2
    let A := value W5[i]!
    let B := if mask >= 30 then value [2,2,2,0,0] else A
    let C := counts 5 mask
    A > 0 && A < 3^4 && B > 0 && B < 3^4 &&
      C[A]! == 1 && C[B]! == 1 && noAlias 5 A B C)

theorem n5AllExp : degree5Check = true := by native_decide
theorem n5Prime : primeCheck 5 = true := by native_decide
theorem n6AllExp : lowCheck 6 = true := by native_decide
theorem n7AllExp : lowCheck 7 = true := by native_decide

#print axioms n5AllExp
#print axioms n5Prime
#print axioms n6AllExp
#print axioms n7AllExp
end TernaryPowerWitness
