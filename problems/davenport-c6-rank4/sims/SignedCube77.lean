import Std
open Nat

namespace SignedCube77

def countBits (n : Nat) (size : Nat := 8) : Nat :=
  (List.range size).countP (fun i => n.testBit i)

def disjoint (a b : Nat) : Bool := (a &&& b) == 0

def subset (a b : Nat) : Bool := (a &&& b) == a

-- The marked coordinate is 1 on all eight inside points.
-- For p=5 or 7 a signed moment of absolute value p requires
-- either p points of one sign, or seven with one minority point (p=5).
def inside (p : Nat) : List (Nat × Nat) :=
  (List.range 256).flatMap fun s =>
    let n := countBits s
    if n < p || (n-p) % 2 != 0 then []
    else
      let small := if n == p then [0] else
        (List.range 8).filterMap fun j =>
          if s.testBit j then some (2^j) else none
      small.flatMap fun t =>
        let a := s - t
        [(a,t),(t,a)]

def expandOutside (a : Nat) : Nat :=
  (List.range 4).foldl (fun acc j =>
    if a.testBit j then acc + 2^([3,5,6,7][j]!) else acc) 0

def outside : List (Nat × Nat) :=
  (List.range 16).flatMap fun a =>
    (List.range 16).filterMap fun b =>
      if disjoint a b && a+b != 0
      then some (expandOutside a, expandOutside b)
      else none

def crossFree (inside outside : Nat) : Bool :=
  (List.range 8).all fun x =>
    (List.range 8).all fun y =>
      !(inside.testBit x && outside.testBit y &&
        (x &&& y == 0) && inside.testBit (x ||| y))

def incid (s i : Nat) : Nat :=
  (List.range 8).countP (fun x => s.testBit x && x.testBit i)

def necessary (p : Nat) (a b c d : Nat) : Bool :=
  ((countBits a + countBits c + 1) % p == (countBits b + countBits d) % p) &&
  ((List.range 3).all fun i =>
    (incid a i + incid c i) % p == (incid b i + incid d i) % p) &&
  crossFree (a ||| b) (c ||| d)

def badInside (p : Nat) : Bool :=
  (inside p).any fun (a,b) =>
    outside.any fun (c,d) => necessary p a b c d

-- Exact finite checks of the special-coordinate case in dimension four.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_nonzero_moment_five : badInside 5 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_nonzero_moment_seven : badInside 7 = false := by decide

-- For zero integer moments, W is even and |W|<=5.
theorem zero_moment_seven (w : Int) (lo : -5 ≤ w) (hi : w ≤ 5)
    (even : w % 2 = 0) (res : (w+1) % 7 = 0) : False := by omega

theorem zero_moment_five (w : Int) (lo : -5 ≤ w) (hi : w ≤ 5)
    (even : w % 2 = 0) (res : (w+1) % 5 = 0) : w = 4 := by omega

-- W=4, at most ten states, and a nonempty negative class force
-- exactly the three sign-size cases used by the analytic proof.
theorem positive_excess_cases (a b : Nat) (hb : 0 < b)
    (hn : a+b ≤ 10) (hw : a = b+4) :
    (a=5 ∧ b=1) ∨ (a=6 ∧ b=2) ∨ (a=7 ∧ b=3) := by omega

-- Sum of absolute residual weights after subtracting half each incidence,
-- doubled to avoid fractions, is 10 on the nonempty four-cube.
theorem hamming_bound_four :
  ((List.range 15).map (fun i =>
    let w := countBits (i+1) 4
    if w ≤ 2 then 2-w else w-2)).sum = 10 := by decide

#print axioms no_nonzero_moment_five
#print axioms no_nonzero_moment_seven
#print axioms zero_moment_seven
#print axioms zero_moment_five
#print axioms positive_excess_cases
#print axioms hamming_bound_four

end SignedCube77
