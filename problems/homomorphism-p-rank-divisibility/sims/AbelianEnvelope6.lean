import Std

namespace AbelianEnvelope6

def tri (n : Nat) := n * (n + 1) / 2
def tetra (n : Nat) := n * (n + 1) * (n + 2) / 6
def four (n : Nat) := n * (n + 1) * (n + 2) * (n + 3) / 24

def idx (f : Nat → Nat) (n : Nat) : Nat :=
  (List.range (n+1)).foldl (fun k i => if f i ≤ n then i else k) 0

def m2 (n : Nat) : Nat :=
  let t := idx tri n
  tetra t + tri (n-tri t)

def m3 (n : Nat) : Nat :=
  let t := idx tetra n
  four t + m2 (n-tetra t)

def g (n : Nat) : Nat :=
  if n = 0 then 0 else max (m2 n - idx tri n + 1) (m2 (n-1))

-- Exact initial comparisons in the unbounded colex-block argument.
theorem initial_blocks : m2 18 = 41 ∧ m3 20 = 35 := by decide

theorem small_q : (List.range 20).all (fun q =>
    q == 0 || q == 4 || q == 5 || decide (m3 q ≤ g (q-1)+1)) = true := by decide

theorem exceptions : m3 4 = 5 ∧ m3 5 = 6 ∧
    (List.range 6).map g = [0,1,2,3,4,6] := by decide

theorem critical_gaps : g 14 = 27 ∧ g 15 = 31 ∧ g 16 = 35 := by decide

def rows : List (Nat × Nat) :=
  [(21,12),(22,13),(23,13),(24,14),(25,14),(26,14),
   (27,14),(28,15),(29,16),(30,15),(31,15),(32,16),
   (33,17),(34,17),(35,16),(36,17),(37,18),(38,18)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem budgets : rows.all (fun (a,c) =>
    let K := (a+1)/2
    (List.range K).all (fun q => q == 0 ||
      decide (m2 (2*q+c-1) < 2*K*q-q*q+a))) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem same_base : rows.all (fun (a,c) =>
    decide (g (c-1) < a) ||
    ((a == 29 || a == 33 || a == 34) && decide (g (c-2)+1 < a))) = true := by decide

#print axioms initial_blocks
#print axioms small_q
#print axioms exceptions
#print axioms critical_gaps
#print axioms budgets
#print axioms same_base

end AbelianEnvelope6
