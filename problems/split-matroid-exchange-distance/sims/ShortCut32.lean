import Std
namespace ShortCut32
def rows : List (List Nat) :=
  [[0,1,2],[0,1,3],[0,2,2],[0,2,3],[0,3,3],
   [1,2,2],[1,2,3],[1,3,3],[2,2,2],[2,2,3],[2,3,3],[3,3,3]]
def valid (r : List Nat) : Bool := r.count 0 <= 1 && r.count 1 <= 1
def score (side : Bool) (r : List Nat) : Int :=
  let a := r.count (if side then 1 else 0)
  let b := r.count (if side then 0 else 1)
  let c := r.count (if side then 3 else 2)
  if a == 1 && b == 1 then (if c == 1 then 0 else 1)
  else if a == 1 then (if c == 2 then 0 else 1)
  else if b == 1 then (if c == 1 then 0 else 1)
  else if c == 3 then -1 else 0
def replace (r : List Nat) (a b : Nat) : List Nat := b :: r.erase a
def legal (r s : List Nat) (a b : Nat) : Bool :=
  r.contains a && s.contains b && valid (replace r a b) && valid (replace s b a)
def stepOK (u v : Bool) (r s : List Nat) (a b : Nat) : Bool :=
  !legal r s a b || decide (score u (replace r a b) + score v (replace s b a) <=
    score u r + score v s + 2)
def sides : List Bool := [false,true]
def cats : List Nat := [0,1,2,3]
def allSteps : Bool :=
  sides.all fun u => sides.all fun v => rows.all fun r => rows.all fun s =>
  cats.all fun a => cats.all fun b => stepOK u v r s a b
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem all_steps : allSteps = true := by decide
 theorem exchange_bound (u v : Bool) (r s : List Nat) (a b : Nat)
    (hu : u ∈ sides) (hv : v ∈ sides) (hr : r ∈ rows) (hs : s ∈ rows)
    (ha : a ∈ cats) (hb : b ∈ cats) (h : legal r s a b = true) :
    score u (replace r a b) + score v (replace s b a) <= score u r + score v s + 2 := by
  have p := List.all_eq_true.mp all_steps u hu
  have p := List.all_eq_true.mp p v hv
  have p := List.all_eq_true.mp p r hr
  have p := List.all_eq_true.mp p s hs
  have p := List.all_eq_true.mp p a ha
  have p := List.all_eq_true.mp p b hb
  simpa [stepOK,h] using p
 theorem intermediate_capacity (n q j x y z : Nat)
    (hxy : x + y <= 3*n) (hq : q <= n) (hj : j <= q)
    (hx : z <= x+j) (hy : z <= y+(q-j)) : z <= 2*n := by omega
 theorem no_short_pairlock (n q j x y z : Nat)
    (hq : q <= 3) (hj : j < q) (hxy : x+y <= 2*n)
    (hz : z >= n+1) (hx : z <= x+j) (hy : z+1 <= y+(q-j-1)) : False := by omega
 theorem lower_bound_budget (q d : Nat) (h : 6*q <= 2*d) : 3*q <= d := by omega
 theorem source_score (q : Nat) :
    (q : Int) * score false [0,1,2] + (2*q : Nat) * score false [2,2,2] +
    (q : Int) * score true [0,1,3] + (2*q : Nat) * score true [3,3,3] = -(4*q : Nat) := by
  simp [score]
  omega
 theorem target_score (q : Nat) :
    (2*q : Nat) * score false [1,2,2] + (q : Int) * score false [2,2,2] +
    (2*q : Nat) * score true [0,3,3] + (q : Int) * score true [3,3,3] = (2*q : Nat) := by
  simp [score]
  omega
#print axioms all_steps
#print axioms exchange_bound
#print axioms intermediate_capacity
#print axioms no_short_pairlock
#print axioms lower_bound_budget
#print axioms source_score
#print axioms target_score
end ShortCut32
