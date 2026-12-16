import Std

/-! Exact coefficient extraction in the centered nine-position grids.
Only these finite evaluations are formalized; the analytic transport bridge is in the manuscript. -/
namespace GridTransport31

abbrev Vec := Nat × Nat × Nat
abbrev Count := Nat × Nat × Nat × Nat

def multiplicities (s : Nat) : Count :=
  if s == 0 then (4,3,2,0) else if s == 1 then (3,3,3,0) else (3,3,2,1)

def extra (s : Nat) : Vec := if s == 2 then (1,4,1) else (0,0,0)

def point (s : Nat) (r : Count) : Vec :=
  let (a,b,c,d) := r
  let (u,v,w) := extra s
  ((a+d*u)%5,(b+d*v)%5,(c+d*w)%5)

def center (s : Nat) : Vec :=
  let (a,b,c) := point s (multiplicities s)
  (3*a%5,3*b%5,3*c%5)

def feasible (s : Nat) (r : Count) : Bool :=
  let (a,b,c,d) := r
  let (u,v,w,t) := multiplicities s
  a ≤ u && b ≤ v && c ≤ w && d ≤ t && (a+b+c+d)%2 == 0

def monomials (d : Nat) : List Vec := (List.range 5).flatMap fun a =>
  (List.range 5).flatMap fun b => (List.range 5).filterMap fun c =>
    let t := a+b+c
    if (if d == 4 then t ≤ 4 else [0,1,2,3,5].contains t) then some (a,b,c) else none

def value (s : Nat) (m : Vec) (r : Count) : Nat :=
  let (a,b,c) := point s r
  let (u,v,w) := center s
  let (i,j,k) := m
  (((a+5-u)%5)^i * ((b+5-v)%5)^j * ((c+5-w)%5)^k)%5

def g0 : List Count := [(0,0,0,0),(0,0,2,0),(0,1,1,0),(0,2,0,0),(0,2,2,0),(0,3,1,0),(1,0,1,0),(1,1,0,0),(1,1,2,0),(1,2,1,0),(1,3,0,0),(1,3,2,0),(2,0,0,0),(2,0,2,0),(2,1,1,0),(2,2,0,0),(2,2,2,0),(2,3,1,0),(3,0,1,0),(3,1,0,0),(3,1,2,0),(3,2,1,0),(3,3,0,0),(3,3,2,0),(4,0,0,0),(4,0,2,0),(4,1,1,0),(4,2,0,0),(4,2,2,0),(4,3,1,0)]
def g1 : List Count := [(0,0,0,0),(0,0,2,0),(0,1,1,0),(0,1,3,0),(0,2,0,0),(0,2,2,0),(0,3,1,0),(0,3,3,0),(1,0,1,0),(1,0,3,0),(1,1,0,0),(1,1,2,0),(1,2,1,0),(1,2,3,0),(1,3,0,0),(1,3,2,0),(2,0,0,0),(2,0,2,0),(2,1,1,0),(2,1,3,0),(2,2,0,0),(2,2,2,0),(2,3,1,0),(2,3,3,0),(3,0,1,0),(3,0,3,0),(3,1,0,0),(3,1,2,0),(3,2,1,0),(3,2,3,0),(3,3,0,0),(3,3,2,0)]
def g2 : List Count := [(0,0,0,0),(0,0,2,0),(0,1,1,0),(0,2,0,0),(0,2,2,0),(0,3,1,0),(0,1,0,1),(0,1,2,1),(1,1,0,0),(0,2,1,1),(0,3,0,1),(0,3,2,1),(1,3,0,0),(1,3,2,0),(0,0,1,1),(2,0,0,0),(1,1,1,1),(1,2,0,1),(1,2,2,1),(2,2,0,0),(1,3,1,1),(2,3,1,0),(1,0,0,1),(1,0,2,1),(2,1,0,1),(2,1,2,1),(3,1,0,0),(2,2,1,1),(2,3,0,1),(2,3,2,1),(3,3,0,0),(3,3,2,0),(2,0,1,1),(3,1,1,1),(3,2,0,1),(3,2,2,1),(3,3,1,1),(3,0,0,1),(3,0,2,1)]

def g (s : Nat) : List Count := if s == 0 then g0 else if s == 1 then g1 else g2

def checks (s d : Nat) (a : Vec) (c : Nat) (ws : List Nat) : Bool :=
  let rs := g s
  let pairs := rs.zip ws
  rs.length == ws.length && rs.all (feasible s) && ws.all (· < 5) &&
  ((pairs.map fun (r,w) => if point s r == (0,0,0) then w else 0).sum % 5 == c) &&
  (monomials d).all (fun b => ((pairs.map fun (r,w) => w * value s b r).sum % 5 == if a == b then 1 else 0))

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def w0 : List Nat := [4,4,4,2,2,3,3,2,2,4,4,4,4,4,4,2,2,3,3,2,2,4,4,4,4,4,4,2,2,3]
theorem c0 : checks 0 4 (4,0,0) 4 w0 = true := by decide
#print axioms c0

def w1 : List Nat := [1,1,2,4,4,3,1,3,3,4,2,2,0,0,0,0,0,0,4,2,2,1,3,3,4,4,3,1,1,2]
theorem c1 : checks 0 4 (3,1,0) 1 w1 = true := by decide
#print axioms c1

def w2 : List Nat := [2,2,4,3,3,1,4,2,2,1,3,3,2,2,4,3,3,1,4,2,2,1,3,3,2,2,4,3,3,1]
theorem c2 : checks 0 5 (4,1,0) 2 w2 = true := by decide
#print axioms c2

def w3 : List Nat := [2,3,0,1,4,0,0,1,4,0,2,3,2,3,0,1,4,0,0,1,4,0,2,3,2,3,0,1,4,0]
theorem c3 : checks 0 5 (4,0,1) 2 w3 = true := by decide
#print axioms c3

def w4 : List Nat := [4,4,2,1,1,3,4,3,3,1,2,2,0,0,0,0,0,0,1,2,2,4,3,3,1,1,3,4,4,2]
theorem c4 : checks 0 5 (3,2,0) 4 w4 = true := by decide
#print axioms c4

def w5 : List Nat := [3,2,0,2,3,0,0,4,1,0,1,4,0,0,0,0,0,0,0,1,4,0,4,1,2,3,0,3,2,0]
theorem c5 : checks 0 5 (3,1,1) 3 w5 = true := by decide
#print axioms c5

def w6 : List Nat := [4,2,3,1,1,3,2,4,3,1,4,2,2,4,1,3,1,3,2,4,4,2,3,1,2,4,1,3,3,1,4,2]
theorem c6 : checks 1 4 (2,2,0) 4 w6 = true := by decide
#print axioms c6

def w7 : List Nat := [4,2,3,1,1,3,2,4,4,3,2,1,1,2,3,4,2,1,4,3,3,4,1,2,3,1,4,2,2,4,1,3]
theorem c7 : checks 1 5 (3,2,0) 4 w7 = true := by decide
#print axioms c7

def w8 : List Nat := [4,2,4,3,2,1,3,1,3,1,2,1,4,3,4,2,1,3,1,2,3,4,2,4,2,4,3,4,1,2,1,3]
theorem c8 : checks 1 5 (2,3,0) 4 w8 = true := by decide
#print axioms c8

def w9 : List Nat := [2,3,3,2,3,2,2,3,3,2,2,3,2,3,3,2,3,2,2,3,2,3,3,2,2,3,3,2,3,2,2,3]
theorem c9 : checks 1 5 (2,2,1) 2 w9 = true := by decide
#print axioms c9

def w10 : List Nat := [4,3,2,0,1,4,1,3,0,1,1,0,0,4,4,1,1,3,0,2,4,1,3,4,1,1,4,0,0,2,4,2,0,0,0,0,0,4,0]
theorem c10 : checks 2 4 (4,0,0) 4 w10 = true := by decide
#print axioms c10

def w11 : List Nat := [4,2,0,1,2,1,1,2,1,0,3,2,2,4,0,4,1,2,0,0,2,1,0,0,3,4,4,4,0,4,4,2,0,3,0,3,0,4,0]
theorem c11 : checks 2 4 (0,4,0) 4 w11 = true := by decide
#print axioms c11

def w12 : List Nat := [1,1,4,2,1,1,3,1,4,1,1,2,1,0,2,3,0,0,0,3,1,4,2,2,1,2,0,3,0,0,1,3,0,3,0,3,0,4,0]
theorem c12 : checks 2 4 (3,1,0) 1 w12 = true := by decide
#print axioms c12

def w13 : List Nat := [2,2,0,2,0,4,2,2,0,4,3,1,2,2,4,3,1,0,1,3,3,0,4,0,1,3,0,1,4,4,3,4,0,4,0,4,0,2,0]
theorem c13 : checks 2 5 (4,1,0) 2 w13 = true := by decide
#print axioms c13

def w14 : List Nat := [2,3,4,2,2,2,3,4,3,0,4,0,3,3,0,3,4,2,1,3,4,4,4,0,3,1,2,1,2,0,2,3,1,4,0,4,0,2,0]
theorem c14 : checks 2 5 (4,0,1) 2 w14 = true := by decide
#print axioms c14

def w15 : List Nat := [2,0,0,4,3,1,0,2,2,2,2,4,2,0,1,4,0,0,4,0,1,0,1,0,4,2,3,3,4,2,3,4,0,1,0,1,0,3,0]
theorem c15 : checks 2 5 (1,4,0) 2 w15 = true := by decide
#print axioms c15

def w16 : List Nat := [2,1,1,3,1,4,2,2,1,0,3,2,0,0,2,4,0,2,3,1,1,1,3,2,2,2,2,1,0,4,2,3,1,0,0,0,0,2,0]
theorem c16 : checks 2 5 (0,4,1) 2 w16 = true := by decide
#print axioms c16

def w17 : List Nat := [4,3,2,2,3,1,3,2,0,4,4,2,1,0,4,3,2,0,2,1,4,4,2,2,4,1,3,3,4,0,1,3,1,3,0,1,0,1,0]
theorem c17 : checks 2 5 (3,2,0) 4 w17 = true := by decide
#print axioms c17

def w18 : List Nat := [3,4,1,4,3,0,2,0,4,2,2,3,3,1,3,4,0,0,2,4,2,1,1,1,3,3,0,4,3,4,3,2,3,1,0,2,0,2,0]
theorem c18 : checks 2 5 (3,1,1) 3 w18 = true := by decide
#print axioms c18

end GridTransport31
