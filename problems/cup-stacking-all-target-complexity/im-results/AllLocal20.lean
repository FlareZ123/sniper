import Std
/-! Independent finite certificate for the exact six local plays in Agent4's
all-target reduction. No use of Agent4's executable code. Natural labels:
r=0,a=1,b=2,h=3,s=4, and each branch w,p,u,v at 5+4j,...,8+4j.
Virtual V=17 for the basic 17-label metric; in the 20-label metric y,c,z=17,18,19. -/
namespace AllLocal20
abbrev Edge := Nat × Nat

def branch (j : Nat) : List Edge :=
  let w := 5+4*j; let p := w+1; let u := p+1; let v := u+1
  [(2,w),(w,p),(1,p),(p,u),(p,v),(u,v)]
def base : List Edge := [(0,1),(1,2),(2,3),(3,4)] ++ ([0,1,2].flatMap branch)
def small : List Edge := base ++ [(1,17),(17,4)]
def large : List Edge := base ++ [(1,17),(1,19),(4,17),(4,19),(18,17),(18,19),(3,18)]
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

-- Literal manuscript rows independently transcribed.
def ms : List Edge := [(3,4),(5,2),(2,4),(10,11),(11,9),(9,4),(7,6),(8,6),(6,12),(12,4),(0,1),(1,13),(13,4),(15,14),(16,14),(14,4)]
def mw : List Edge := [(4,3),(3,5),(8,7),(7,5),(6,5),(2,9),(9,5),(14,13),(13,5),(0,1),(16,15),(1,15),(15,5),(11,10),(12,10),(10,5)]
def mp : List Edge := [(7,6),(8,6),(5,6),(1,0),(0,6),(4,3),(3,9),(9,6),(10,11),(12,11),(11,6),(13,2),(2,6),(14,15),(16,15),(15,6)]
def mu : List Edge := [(8,7),(2,5),(5,7),(0,1),(4,3),(1,3),(3,7),(10,9),(12,11),(9,11),(11,7),(6,7),(14,13),(16,15),(13,15),(15,7)]
def mb : List Edge := [(3,2),(17,4),(4,2),(18,19),(19,2),(5,2),(9,2),(13,2),(7,6),(6,2),(0,1),(1,8),(8,2),(10,11),(12,11),(11,2),(14,15),(16,15),(15,2)]
def mh : List Edge := [(4,3),(18,3),(2,5),(5,3),(9,10),(11,10),(10,3),(14,13),(16,15),(13,15),(15,3),(1,17),(17,0),(0,12),(12,3),(8,6),(6,19),(19,7),(7,3)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_s : wins 18 17 small 4 ms = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_w : wins 18 17 small 5 mw = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_p : wins 18 17 small 6 mp = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_u : wins 18 17 small 7 mu = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_b : wins 20 20 large 2 mb = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_h : wins 20 20 large 3 mh = true := by decide +kernel
#print axioms local_s
#print axioms local_w
#print axioms local_p
#print axioms local_u
#print axioms local_b
#print axioms local_h
end AllLocal20
