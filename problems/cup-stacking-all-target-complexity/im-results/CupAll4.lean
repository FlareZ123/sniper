import Std
namespace CupAll4
abbrev Edge := Nat × Nat
abbrev Move := Nat × Nat

def edges (selected : Bool) : List Edge :=
  [(1,0),(0,2),(2,3),(3,4)] ++
  (if selected then [(0,19),(0,20),(4,19),(4,20),(18,19),(18,20),(3,18)]
   else [(0,5),(5,4)]) ++
  (List.range 3).flatMap (fun i =>
    let w := 6+4*i
    let p := w+1
    let u := w+2
    let v := w+3
    [(2,w),(w,p),(0,p),(p,u),(p,v),(u,v)])

def neighbors (es : List Edge) (x : Nat) : List Nat :=
  es.filterMap (fun (u,v) => if u == x then some v else if v == x then some u else none)
def reachable (es : List Edge) (s : Nat) : Nat → List Nat
  | 0 => [s]
  | n+1 => let r := reachable es s n; (r ++ r.flatMap (neighbors es)).eraseDups

def exactDist (es : List Edge) (s t k : Nat) : Bool :=
  k > 0 && (reachable es s k).contains t && !(reachable es s (k-1)).contains t

def initial (selected : Bool) : List Nat :=
  (List.range (if selected then 21 else 18)).map (fun i => if i == 5 then 0 else 1)

def step (es : List Edge) (cs : List Nat) (m : Move) : Option (List Nat) :=
  let k := cs[m.1]!
  let l := cs[m.2]!
  if l > 0 && exactDist es m.1 m.2 k then
    some ((cs.set m.1 0).set m.2 (k+l)) else none

def play (es : List Edge) (cs : List Nat) : List Move → Option (List Nat)
  | [] => some cs
  | m::ms => (step es cs m).bind (fun cs' => play es cs' ms)

def success (selected : Bool) (t : Nat) (ms : List Move) : Bool :=
  match play (edges selected) (initial selected) ms with
  | none => false
  | some cs => cs[t]! == (if selected then 20 else 17) &&
    (cs.filter (· > 0)).length == 1

def moves_s : List Move := [(3,4),(6,2),(2,4),(11,12),(12,10),(10,4),(8,7),(9,7),(7,13),(13,4),(1,0),(0,14),(14,4),(16,15),(17,15),(15,4)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_s : success false 4 moves_s = true := by decide +kernel
#print axioms cert_s

def moves_w0 : List Move := [(4,3),(3,6),(9,8),(8,6),(7,6),(2,10),(10,6),(15,14),(14,6),(1,0),(17,16),(0,16),(16,6),(12,11),(13,11),(11,6)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_w0 : success false 6 moves_w0 = true := by decide +kernel
#print axioms cert_w0

def moves_p0 : List Move := [(8,7),(9,7),(6,7),(0,1),(1,7),(4,3),(3,10),(10,7),(11,12),(13,12),(12,7),(14,2),(2,7),(15,16),(17,16),(16,7)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_p0 : success false 7 moves_p0 = true := by decide +kernel
#print axioms cert_p0

def moves_u0 : List Move := [(9,8),(2,6),(6,8),(1,0),(4,3),(0,3),(3,8),(11,10),(13,12),(10,12),(12,8),(7,8),(15,14),(17,16),(14,16),(16,8)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_u0 : success false 8 moves_u0 = true := by decide +kernel
#print axioms cert_u0

def moves_b : List Move := [(3,2),(19,4),(4,2),(18,20),(20,2),(6,2),(10,2),(14,2),(8,7),(7,2),(1,0),(0,9),(9,2),(11,12),(13,12),(12,2),(15,16),(17,16),(16,2)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_b : success true 2 moves_b = true := by decide +kernel
#print axioms cert_b

def moves_h : List Move := [(4,3),(18,3),(2,6),(6,3),(10,11),(12,11),(11,3),(15,14),(17,16),(14,16),(16,3),(0,19),(19,1),(1,13),(13,3),(9,7),(7,20),(20,8),(8,3)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cert_h : success true 3 moves_h = true := by decide +kernel
#print axioms cert_h

end CupAll4
