import Std

/-! Independent finite check for the seven-vertex G2 obstruction.
The manuscript reduces an arbitrary poset to three oriented trees using
representation-theoretic trace identities and elementary graph counting.
The following definitions use row-major 7x7 integer matrices and check all
64 orientations per tree by kernel-reducible decision procedures.
-/
namespace MareG2_102
abbrev Mat := Array Int

def V : List Nat := List.range 7

def entry (A : Mat) (i j : Nat) : Int := A[i*7+j]!

def mat (f : Nat → Nat → Int) : Mat :=
  ((V.flatMap fun i => V.map fun j => f i j)).toArray

def mul (A B : Mat) : Mat := mat fun i j => (V.map (fun k => entry A i k * entry B k j)).sum

def tr (A : Mat) : Int := (V.map (fun i => entry A i i)).sum

def add (A B : Mat) : Mat := mat fun i j => entry A i j + entry B i j

def sub (A B : Mat) : Mat := mat fun i j => entry A i j - entry B i j

def tp (A : Mat) : Mat := mat fun i j => entry A j i

def comm (A B : Mat) : Mat := sub (mul A B) (mul B A)

def invariant (A : Mat) : Bool :=
  let A2 := mul A A
  let t := tr A2
  decide (4 * tr (mul A2 A2) = t*t)

abbrev Edge := Nat × Nat

def T114 : List Edge := [(0,1),(0,2),(0,3),(3,4),(4,5),(5,6)]
def T123 : List Edge := [(0,1),(0,2),(2,3),(0,4),(4,5),(5,6)]
def T222 : List Edge := [(0,1),(1,2),(0,3),(3,4),(0,5),(5,6)]

def oriented (edges : List Edge) (mask : Nat) : Mat := mat fun i j =>
  ((edges.zipIdx).map fun ((a,b),k) =>
    if mask.testBit k then (if i == b && j == a then 1 else 0)
    else (if i == a && j == b then 1 else 0)).sum

def allTests (edges : List Edge) (mask : Nat) : Bool :=
  let U := oriented edges mask
  let D := tp U
  let S := add U D
  let H := comm U D
  let K := add (comm H U) (comm D H)
  invariant H && invariant (add H S) && invariant K

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem tree114 (mask : Nat) (hm : mask < 64) : allTests T114 mask = false := by
  have hs : mask = 0 ∨ mask = 1 ∨ mask = 2 ∨ mask = 3 ∨ mask = 4 ∨ mask = 5 ∨ mask = 6 ∨ mask = 7 ∨ mask = 8 ∨ mask = 9 ∨ mask = 10 ∨ mask = 11 ∨ mask = 12 ∨ mask = 13 ∨ mask = 14 ∨ mask = 15 ∨ mask = 16 ∨ mask = 17 ∨ mask = 18 ∨ mask = 19 ∨ mask = 20 ∨ mask = 21 ∨ mask = 22 ∨ mask = 23 ∨ mask = 24 ∨ mask = 25 ∨ mask = 26 ∨ mask = 27 ∨ mask = 28 ∨ mask = 29 ∨ mask = 30 ∨ mask = 31 ∨ mask = 32 ∨ mask = 33 ∨ mask = 34 ∨ mask = 35 ∨ mask = 36 ∨ mask = 37 ∨ mask = 38 ∨ mask = 39 ∨ mask = 40 ∨ mask = 41 ∨ mask = 42 ∨ mask = 43 ∨ mask = 44 ∨ mask = 45 ∨ mask = 46 ∨ mask = 47 ∨ mask = 48 ∨ mask = 49 ∨ mask = 50 ∨ mask = 51 ∨ mask = 52 ∨ mask = 53 ∨ mask = 54 ∨ mask = 55 ∨ mask = 56 ∨ mask = 57 ∨ mask = 58 ∨ mask = 59 ∨ mask = 60 ∨ mask = 61 ∨ mask = 62 ∨ mask = 63 := by omega
  rcases hs with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26 | h27 | h28 | h29 | h30 | h31 | h32 | h33 | h34 | h35 | h36 | h37 | h38 | h39 | h40 | h41 | h42 | h43 | h44 | h45 | h46 | h47 | h48 | h49 | h50 | h51 | h52 | h53 | h54 | h55 | h56 | h57 | h58 | h59 | h60 | h61 | h62 | h63 <;> subst mask <;> decide +kernel

theorem tree123 (mask : Nat) (hm : mask < 64) : allTests T123 mask = false := by
  have hs : mask = 0 ∨ mask = 1 ∨ mask = 2 ∨ mask = 3 ∨ mask = 4 ∨ mask = 5 ∨ mask = 6 ∨ mask = 7 ∨ mask = 8 ∨ mask = 9 ∨ mask = 10 ∨ mask = 11 ∨ mask = 12 ∨ mask = 13 ∨ mask = 14 ∨ mask = 15 ∨ mask = 16 ∨ mask = 17 ∨ mask = 18 ∨ mask = 19 ∨ mask = 20 ∨ mask = 21 ∨ mask = 22 ∨ mask = 23 ∨ mask = 24 ∨ mask = 25 ∨ mask = 26 ∨ mask = 27 ∨ mask = 28 ∨ mask = 29 ∨ mask = 30 ∨ mask = 31 ∨ mask = 32 ∨ mask = 33 ∨ mask = 34 ∨ mask = 35 ∨ mask = 36 ∨ mask = 37 ∨ mask = 38 ∨ mask = 39 ∨ mask = 40 ∨ mask = 41 ∨ mask = 42 ∨ mask = 43 ∨ mask = 44 ∨ mask = 45 ∨ mask = 46 ∨ mask = 47 ∨ mask = 48 ∨ mask = 49 ∨ mask = 50 ∨ mask = 51 ∨ mask = 52 ∨ mask = 53 ∨ mask = 54 ∨ mask = 55 ∨ mask = 56 ∨ mask = 57 ∨ mask = 58 ∨ mask = 59 ∨ mask = 60 ∨ mask = 61 ∨ mask = 62 ∨ mask = 63 := by omega
  rcases hs with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26 | h27 | h28 | h29 | h30 | h31 | h32 | h33 | h34 | h35 | h36 | h37 | h38 | h39 | h40 | h41 | h42 | h43 | h44 | h45 | h46 | h47 | h48 | h49 | h50 | h51 | h52 | h53 | h54 | h55 | h56 | h57 | h58 | h59 | h60 | h61 | h62 | h63 <;> subst mask <;> decide +kernel

theorem tree222 (mask : Nat) (hm : mask < 64) : allTests T222 mask = false := by
  have hs : mask = 0 ∨ mask = 1 ∨ mask = 2 ∨ mask = 3 ∨ mask = 4 ∨ mask = 5 ∨ mask = 6 ∨ mask = 7 ∨ mask = 8 ∨ mask = 9 ∨ mask = 10 ∨ mask = 11 ∨ mask = 12 ∨ mask = 13 ∨ mask = 14 ∨ mask = 15 ∨ mask = 16 ∨ mask = 17 ∨ mask = 18 ∨ mask = 19 ∨ mask = 20 ∨ mask = 21 ∨ mask = 22 ∨ mask = 23 ∨ mask = 24 ∨ mask = 25 ∨ mask = 26 ∨ mask = 27 ∨ mask = 28 ∨ mask = 29 ∨ mask = 30 ∨ mask = 31 ∨ mask = 32 ∨ mask = 33 ∨ mask = 34 ∨ mask = 35 ∨ mask = 36 ∨ mask = 37 ∨ mask = 38 ∨ mask = 39 ∨ mask = 40 ∨ mask = 41 ∨ mask = 42 ∨ mask = 43 ∨ mask = 44 ∨ mask = 45 ∨ mask = 46 ∨ mask = 47 ∨ mask = 48 ∨ mask = 49 ∨ mask = 50 ∨ mask = 51 ∨ mask = 52 ∨ mask = 53 ∨ mask = 54 ∨ mask = 55 ∨ mask = 56 ∨ mask = 57 ∨ mask = 58 ∨ mask = 59 ∨ mask = 60 ∨ mask = 61 ∨ mask = 62 ∨ mask = 63 := by omega
  rcases hs with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26 | h27 | h28 | h29 | h30 | h31 | h32 | h33 | h34 | h35 | h36 | h37 | h38 | h39 | h40 | h41 | h42 | h43 | h44 | h45 | h46 | h47 | h48 | h49 | h50 | h51 | h52 | h53 | h54 | h55 | h56 | h57 | h58 | h59 | h60 | h61 | h62 | h63 <;> subst mask <;> decide +kernel

-- The seventh-dimensional weight identity reduces to this polynomial identity
-- for the six weights ±a, ±b, ±(a+b) and one zero weight.
theorem shortRootTrace (a b : Rat) :
  4 * (2*(a^4+b^4+(a+b)^4)) = (2*(a^2+b^2+(a+b)^2))^2 := by grind

-- The analytic graph and representation-theoretic arguments remain in
-- the manuscript. These arithmetic checks are not a formalization of G2.
#print axioms tree114
#print axioms tree123
#print axioms tree222
#print axioms shortRootTrace
end MareG2_102
