import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Edge := Nat × Nat

def adj (es : List Edge) (u v : Nat) : Bool :=
  es.contains (u,v) || es.contains (v,u)

def paths (es : List Edge) (v t : Nat) (unused : List Nat) (fuel : Nat) : Nat :=
  if v == t then 1 else
  match fuel with
  | 0 => 0
  | f+1 => (unused.filter (adj es v)).foldl
      (fun s u => s + paths es u t (unused.filter (· != u)) f) 0

def pcount (n : Nat) (es : List Edge) (u v : Nat) : Nat :=
  paths es u v ((List.range n).filter (· != u)) n

def cycleOriented (es : List Edge) (s v : Nat) (unused : List Nat)
    (len fuel : Nat) : Nat :=
  let close := if len >= 3 && adj es v s then 1 else 0
  match fuel with
  | 0 => close
  | f+1 => close + (unused.filter (adj es v)).foldl
      (fun z u => z + cycleOriented es s u (unused.filter (· != u)) (len+1) f) 0

def ccount (n : Nat) (es : List Edge) : Nat :=
  ((List.range n).foldl (fun z s => z + cycleOriented es s s
    ((List.range n).filter (· > s)) 1 n) 0) / 2

def diamond : List Edge := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def prism : List Edge := [(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),(0,3),(1,4),(2,5)]
def cube : List Edge := [(0,1),(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7)]
def prismTriangle := prism.filter (fun e => e != (0,1))
def prismMatch := prism.filter (fun e => e != (0,3))
def cubeCut := cube.filter (fun e => e != (0,1))
theorem diamond_cert : pcount 4 diamond 0 1 = 4 ∧ ccount 4 diamond = 3 := by decide +kernel
theorem prism_triangle_cert : pcount 6 prismTriangle 0 1 = 7 ∧ ccount 6 prismTriangle = 7 := by decide +kernel
theorem prism_match_cert : pcount 6 prismMatch 0 3 = 8 ∧ ccount 6 prismMatch = 6 := by decide +kernel
theorem cube_cert : pcount 8 cubeCut 0 1 = 14 ∧ ccount 8 cubeCut = 14 := by decide +kernel
def reps : List (Nat × Nat × Nat) := [(0,0,0), (0,4,1), (3,5,0), (1,0,0), (1,4,1), (4,5,0), (2,0,0), (0,6,0), (5,5,0), (3,0,0), (1,6,0), (0,0,4), (4,0,0), (2,6,0), (0,1,0), (5,0,0), (3,6,0), (1,1,0), (6,0,0), (4,6,0), (2,1,0), (7,0,0), (0,0,1), (3,1,0), (8,0,0), (1,0,1), (4,1,0), (9,0,0), (0,2,0), (5,1,0), (10,0,0), (1,2,0), (6,1,0), (0,0,5), (2,2,0), (7,1,0), (0,1,1), (3,2,0), (8,1,0), (1,1,1), (4,2,0), (9,1,0), (0,3,0), (5,2,0), (0,0,2), (1,3,0), (6,2,0), (1,0,2), (2,3,0), (7,2,0), (0,2,1), (3,3,0), (8,2,0), (1,2,1), (4,3,0), (0,0,6), (0,4,0), (5,3,0), (0,1,2), (1,4,0), (6,3,0), (1,1,2), (2,4,0), (7,3,0), (0,3,1), (3,4,0), (0,0,3), (1,3,1), (4,4,0), (1,0,3), (0,5,0), (5,4,0), (0,2,2), (1,5,0), (6,4,0), (1,2,2), (2,5,0)]
def good (r : Nat) (t : Nat × Nat × Nat) : Bool :=
  let (a,b,c) := t
  let w := 3*a+14*b+22*c
  let cost := 4*a+7*b+8*c
  w % 77 == r && w <= 132 && 77*cost <= 14*w+3122

theorem residue_certificate : (List.range 77).all (fun r => reps.any (good r)) = true := by decide +kernel
#print axioms diamond_cert
#print axioms prism_triangle_cert
#print axioms prism_match_cert
#print axioms cube_cert
#print axioms residue_certificate
