import Std

namespace DDI5Agent32

def adj (es : List (Nat × Nat)) (u v : Nat) : Bool := es.contains (min u v, max u v)

def ball (n : Nat) (es : List (Nat × Nat)) (u : Nat) : Nat → List Nat
  | 0 => [u]
  | k+1 =>
    let prev := ball n es u k
    (List.range n).filter (fun v => prev.contains v || prev.any (fun w => adj es v w))

def profile (n : Nat) (es : List (Nat × Nat)) (u D : Nat) : List Nat :=
  (List.range D).map (fun k => (ball n es u (k+1)).length - (ball n es u k).length)

def valid (n d D : Nat) (es : List (Nat × Nat)) : Bool :=
  es.all (fun e => e.1 < e.2 && e.2 < n) && es.Nodup &&
    (List.range n).all (fun u => (ball n es u 1).length == d+1) &&
    (List.range n).all (fun u => (ball n es u D).length == n) &&
    (List.range n).any (fun u => (ball n es u (D-1)).length < n) &&
    ((List.range n).map (fun u => profile n es u D)).Nodup

def E : List (Nat × Nat) :=
  [(0,5),(0,7),(0,9),(0,15),(0,16),(1,2),(1,4),(1,11),(1,12),(1,17),(2,3),(2,8),(2,16),(2,19),(3,9),(3,14),(3,16),(3,18),(4,6),(4,12),(4,13),(4,18),(5,7),(5,9),(5,14),(5,15),(6,11),(6,13),(6,17),(6,19),(7,8),(7,14),(7,16),(8,10),(8,11),(8,19),(9,14),(9,15),(10,11),(10,12),(10,13),(10,17),(11,12),(12,13),(13,18),(14,15),(15,16),(17,18),(17,19),(18,19)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness : valid 20 5 4 E = true := by decide

#print axioms witness

-- Arithmetic obstruction for n=14 in the distant-pair partition.
-- Each of the two cross-edge totals is positive, even, and at least five.
theorem fourteen_impossible (a b e : Nat) (ha : 5 ≤ a) (hb : 5 ≤ b)
    (pa : a % 2 = 0) (pb : b % 2 = 0) (h : a + b + 2*e = 10) : False := by omega

#print axioms fourteen_impossible

end DDI5Agent32
