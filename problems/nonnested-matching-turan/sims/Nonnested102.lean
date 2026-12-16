import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Nonnested102

def choose (k : Nat) (xs : List Nat) : List (List Nat) :=
  match k, xs with
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def patterns (k : Nat) (xs : List Nat) : List (List (Nat × Nat)) :=
  (choose (2*k) xs).flatMap fun used =>
    ((choose k used).map fun ls => ls.zip (used.filter fun r => !ls.contains r)).filter
      fun es => es.all fun e => e.1 < e.2

def familyMissing (k : Nat) (e : Nat × Nat) : Bool :=
  (e.1 == 1 && e.2 < k) ||
  (e.2 == 2*k+1 && k+3 ≤ e.1) ||
  ((e.1 == k-2 || e.1 == k-1) && (e.2 == 2*k-2 || e.2 == 2*k-1))

def missing4 (e : Nat × Nat) : Bool :=
  ([(1,2),(1,3),(1,5),(1,6),(2,3),(2,5),(2,6),(3,5)] : List (Nat × Nat)).contains e

def cross (e f : Nat × Nat) : Bool := e.1 < f.1 && f.1 < e.2 && e.2 < f.2

def strong (es : List (Nat × Nat)) : Bool :=
  es.all fun e => es.all fun f => es.all fun g => !(cross e f && cross f g) || cross e g

-- The enumeration uses increasing left and right endpoints, hence each
-- non-nested matching is included exactly once. The Boolean checks below
-- verify all patterns on the two explicit witness vertex sets.
theorem pattern_count5 : (patterns 5 (List.range' 1 11)).length = 462 := by decide

theorem family5_check : (patterns 5 (List.range' 1 11)).all (fun es => es.any (familyMissing 5)) = true := by decide

theorem strong_count4 : ((patterns 4 (List.range' 1 9)).filter strong).length = 72 := by decide

theorem strong4_check : ((patterns 4 (List.range' 1 9)).filter strong).all (fun es => es.any missing4) = true := by decide

-- Arithmetic bridge from the three endpoint-rank windows to the rectangle.
theorem rank_window (k i j : Nat) (hk : 5 ≤ k)
    (hi : k-2 ≤ i ∧ i ≤ k-1) (hj : 2*k-2 ≤ j ∧ j ≤ 2*k-1) :
    familyMissing k (i,j) = true := by
  have hi' : i = k-2 ∨ i = k-1 := by omega
  have hj' : j = 2*k-2 ∨ j = 2*k-1 := by omega
  rcases hi' with h|h <;> rcases hj' with q|q <;> simp [familyMissing,h,q]

#print axioms pattern_count5
#print axioms family5_check
#print axioms strong_count4
#print axioms strong4_check
#print axioms rank_window

end Nonnested102
