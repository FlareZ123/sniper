import Lean

namespace GridObstruction94

-- All modular quantities are canonical naturals in 0,...,10.
def q : Nat := 11
def fsub (a b : Nat) : Nat := (a + q - b) % q
def fpow (a n : Nat) : Nat := (a ^ n) % q
def finv (a : Nat) : Nat := fpow a 9
def field : List Nat := List.range q

def roots (t : Nat) : List Nat := [0,1,t]
def weight (t d x : Nat) : Nat :=
  (((roots t).foldl (fun w r => (w * fsub x r) % q) 1) *
    fsub x ((roots t)[d]!)) % q
def xs (t : Nat) : List Nat := field.filter (fun x => !(roots t).contains x)

-- Gauge z(x0)=z(x1)=0; the residual polynomial has degree <= 2.
-- Nonzero polynomials are enumerated up to nonzero scalar.
def coeffs : List (Nat × Nat × Nat) :=
  (field.flatMap fun b => field.map fun c => (1,b,c)) ++
  (field.map fun c => (0,1,c)) ++ [(0,0,1)]

def height (t d : Nat) (abc : Nat × Nat × Nat) (x : Nat) : Nat :=
  let (a,b,c) := abc
  let r := roots t
  let xx := xs t
  let f := (r.foldl (fun w u => (w * fsub x u) % q) 1)
  let g := fsub x xx[0]! * fsub x xx[1]!
  (((f*g*finv (weight t d x)) % q) * (a + b*x + c*x*x)) % q

def moment (t d : Nat) (abc : Nat × Nat × Nat) (i j : Nat) : Nat :=
  ((xs t).foldl (fun acc x => (acc + weight t d x * fpow x i * fpow (height t d abc x) j) % q) 0)

def capped (t d : Nat) (abc : Nat × Nat × Nat) : Bool :=
  field.all fun m => field.all fun b =>
    ((xs t).filter fun x => fsub (height t d abc x) ((m*x)%q) == b).length <= 7

def valid (t d : Nat) (abc : Nat × Nat × Nat) : Bool :=
  moment t d abc 0 2 == 0 && moment t d abc 1 2 == 0 &&
  moment t d abc 0 3 == 0 && capped t d abc

def counts (t : Nat) : List Nat :=
  (List.range 3).map fun d => (coeffs.filter (valid t d)).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table : (List.range 9).map (fun i => counts (i+2)) =
  [[0,2,0],[0,0,0],[0,0,0],[0,0,0],[0,0,2],
   [0,0,0],[0,0,0],[0,0,0],[2,0,0]] := by decide

-- Thus all three possible doubled roots can never be locally viable.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem obstruction : (List.range 9).all (fun i =>
  (counts (i+2)).any (fun n => n == 0)) = true := by decide

-- Incidence arithmetic: n2 = 3*n4-57, so n4 >= 19.
theorem blocking_four_secants (n1 n2 n3 n4 : Nat)
    (h0 : n1+n2+n3+n4=133)
    (h1 : n1+2*n2+3*n3+4*n4=228)
    (h2 : n2+3*n3+6*n4=171) : 19 <= n4 := by omega

theorem exterior_four_secants (n4 : Nat) (h : 8*n4 <= 114) : n4 <= 14 := by omega

theorem grid_good_arithmetic (m : Nat) (hm : m <= 3)
    (hg : 6-2*m <= 3) (ht : m=2 → 6-2*m+1 <= 3)
    (hbad : m=2 → 4 <= m) : m=3 := by omega

#print axioms table
#print axioms obstruction
#print axioms blocking_four_secants
#print axioms exterior_four_secants
#print axioms grid_good_arithmetic
end GridObstruction94
