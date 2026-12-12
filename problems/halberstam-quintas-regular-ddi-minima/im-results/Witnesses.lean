import Std

namespace RegularDDI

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

def E0 : List (Nat × Nat) :=
  [(0, 11), (0, 12), (0, 15), (1, 3), (1, 7), (1, 15),
   (2, 4), (2, 6), (2, 8), (3, 5), (3, 13), (4, 14),
   (4, 17), (5, 7), (5, 19), (6, 8), (6, 10), (7, 16),
   (8, 12), (9, 13), (9, 18), (9, 19), (10, 14), (10, 16),
   (11, 14), (11, 15), (12, 16), (13, 18), (17, 18), (17, 19)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness0 : valid 20 3 5 E0 = true := by decide

#print axioms witness0

def E1 : List (Nat × Nat) :=
  [(0, 4), (0, 6), (0, 10), (0, 13), (1, 2), (1, 3),
   (1, 5), (1, 15), (2, 5), (2, 8), (2, 9), (3, 11),
   (3, 14), (3, 15), (4, 6), (4, 9), (4, 10), (5, 7),
   (5, 15), (6, 9), (6, 13), (7, 8), (7, 11), (7, 15),
   (8, 10), (8, 12), (9, 13), (10, 16), (11, 12), (11, 14),
   (12, 14), (12, 16), (13, 16), (14, 16)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness1 : valid 17 4 4 E1 = true := by decide

#print axioms witness1

def E2 : List (Nat × Nat) :=
  [(0, 5), (0, 11), (0, 12), (0, 15), (0, 18), (1, 4),
   (1, 7), (1, 9), (1, 10), (1, 16), (2, 3), (2, 6),
   (2, 13), (2, 14), (2, 16), (3, 7), (3, 9), (3, 13),
   (3, 16), (4, 5), (4, 14), (4, 17), (4, 19), (5, 10),
   (5, 11), (5, 15), (6, 9), (6, 13), (6, 16), (6, 19),
   (7, 9), (7, 16), (7, 19), (8, 11), (8, 12), (8, 14),
   (8, 15), (8, 18), (9, 17), (10, 14), (10, 15), (10, 18),
   (11, 12), (11, 18), (12, 15), (12, 18), (13, 17), (13, 19),
   (14, 17), (17, 19)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness2 : valid 20 5 5 E2 = true := by decide

#print axioms witness2

end RegularDDI

