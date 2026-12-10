import Std
namespace FewEdges20
abbrev Edge := Nat × Nat

def adjacent (es : List Edge) (u v : Nat) : Bool := es.contains (u,v) || es.contains (v,u)
-- BFS by finite sets encoded as lists without duplicate labels.
def reach (n : Nat) (es : List Edge) (u : Nat) : Nat → List Nat
| 0 => [u]
| k+1 => let old := reach n es u k
         (List.range n).filter (fun v => old.contains v || old.any (fun w => adjacent es w v))
def exactDist (n : Nat) (es : List Edge) (u v k : Nat) : Bool :=
  (reach n es u k).contains v && (if k=0 then true else !(reach n es u (k-1)).contains v)

def play (n : Nat) (es : List Edge) (cups : List Nat) : List Edge → Option (List Nat)
| [] => some cups
| (x,y)::ms =>
  let s := cups[x]?.getD 0
  let d := cups[y]?.getD 0
  if x < cups.length && y < cups.length && x != y && s > 0 && d > 0 && exactDist n es x y s then
    play n es ((cups.set x 0).set y (s+d)) ms
  else none

def wins (n labels : Nat) (es : List Edge) (t : Nat) (moves : List Edge) : Bool :=
  moves.length == labels-1 && play n es (List.replicate labels 1) moves ==
    some ((List.range labels).map (fun i => if i=t then labels else 0))

def G : List Edge := [(0,1),(1,2),(2,3),(3,4),(4,5),(0,6),(0,7),(0,8),(5,9),(5,10),(5,11),(0,12),(12,13),(5,14),(14,15)]
def extra : List Edge := [(0,5),(0,13),(5,15),(0,2),(5,3)]
def H : List Edge := G ++ extra
def plays : List (List Edge) := [
[(6,0),(7,0),(8,0),(4,3),(13,12),(12,1),(3,1),(1,9),(9,0),(11,5),(10,5),(5,2),(2,14),(15,14),(14,0)],
[(13,12),(12,6),(6,2),(2,9),(9,1),(8,0),(7,0),(0,3),(3,15),(14,15),(15,1),(11,5),(10,5),(4,5),(5,1)],
[(0,6),(6,7),(7,2),(13,12),(12,8),(8,2),(1,2),(10,5),(9,5),(5,2),(3,4),(4,11),(11,15),(14,15),(15,2)],
[(5,9),(9,10),(10,3),(15,14),(14,11),(11,3),(4,3),(7,0),(6,0),(0,3),(2,1),(1,8),(8,13),(12,13),(13,3)],
[(15,14),(14,9),(9,3),(3,6),(6,4),(11,5),(10,5),(5,2),(2,13),(12,13),(13,4),(8,0),(7,0),(1,0),(0,4)],
[(9,5),(10,5),(11,5),(1,2),(15,14),(14,4),(2,4),(4,6),(6,5),(8,0),(7,0),(0,3),(3,12),(13,12),(12,5)],
[(13,12),(12,6),(3,2),(2,0),(8,0),(7,0),(1,0),(0,9),(9,6),(14,15),(15,5),(11,5),(10,5),(4,5),(5,6)],
[(13,12),(12,7),(3,2),(2,0),(8,0),(6,0),(1,0),(0,9),(9,7),(14,15),(15,5),(11,5),(10,5),(4,5),(5,7)],
[(13,12),(12,8),(3,2),(2,0),(7,0),(6,0),(1,0),(0,9),(9,8),(14,15),(15,5),(11,5),(10,5),(4,5),(5,8)],
[(15,14),(14,9),(2,3),(3,5),(11,5),(10,5),(4,5),(5,6),(6,9),(12,13),(13,0),(8,0),(7,0),(1,0),(0,9)],
[(15,14),(14,10),(2,3),(3,5),(11,5),(9,5),(4,5),(5,6),(6,10),(12,13),(13,0),(8,0),(7,0),(1,0),(0,10)],
[(15,14),(14,11),(2,3),(3,5),(10,5),(9,5),(4,5),(5,6),(6,11),(12,13),(13,0),(8,0),(7,0),(1,0),(0,11)],
[(13,12),(8,0),(7,0),(6,0),(0,4),(4,12),(3,2),(1,2),(2,12),(14,15),(15,5),(11,5),(10,5),(9,5),(5,12)],
[(0,6),(6,7),(7,13),(14,15),(15,5),(10,5),(9,5),(4,5),(5,8),(8,11),(11,13),(2,3),(3,1),(1,13),(12,13)],
[(15,14),(11,5),(10,5),(9,5),(5,1),(1,14),(4,3),(2,3),(3,14),(12,13),(13,0),(8,0),(7,0),(6,0),(0,14)],
[(5,9),(9,10),(10,15),(12,13),(13,0),(7,0),(6,0),(1,0),(0,11),(11,8),(8,15),(3,2),(2,4),(4,15),(14,15)]
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_good : (List.range 16).all (fun t => wins 16 16 G t (plays[t]?.getD [])) = true := by decide +kernel
-- The actual graph diameter is at most three.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem H_diameter : (List.range 16).all (fun t => (reach 16 H t 3).length == 16) = true := by decide +kernel
-- Select two leaves distinct from target, sharing an adjacent parent.
def witnesses : List (Nat × Nat × Nat) := [
 (5,9,10),(0,6,7),(0,6,7),(5,9,10),(5,9,10),(0,6,7),
 (0,7,8),(0,6,8),(0,6,7),(5,10,11),(5,9,11),(5,9,10),
 (0,6,7),(0,6,7),(5,9,10),(5,9,10)]
def siblingWitness (t : Nat) (w u v : Nat) : Bool :=
  u != v && u != t && v != t && w != t &&
  adjacent H t w && exactDist 16 H t u 2 && exactDist 16 H t v 2 &&
  (List.range 16).all (fun x => adjacent H u x == (x == w) && adjacent H v x == (x == w))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_bad_witnesses : (List.range 16).all (fun t =>
  let (w,u,v) := witnesses[t]?.getD (0,0,0)
  siblingWitness t w u v) = true := by decide +kernel
#print axioms all_good
#print axioms H_diameter
#print axioms all_bad_witnesses
end FewEdges20
