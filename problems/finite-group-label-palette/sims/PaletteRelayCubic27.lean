import Std

namespace RelayCubic27
abbrev Triple := Nat × Nat × Nat
abbrev Neighbor := Nat × Nat

def triples (xs : List Nat) : List Triple :=
  xs.flatMap fun x => xs.flatMap fun y => xs.map fun z => (x,y,z)

def neighbors : List Neighbor :=
  (List.range 4).flatMap fun a => (List.range 2).map fun p => (a,p)

def nbrTriples : List (Neighbor × Neighbor × Neighbor) :=
  neighbors.flatMap fun x => neighbors.flatMap fun y => neighbors.map fun z => (x,y,z)

def inPairA (r : Nat) : Bool := r == 1 || r == 2

def safe (kind b r : Nat) : Bool :=
  kind == 0 || (r != (kind + 2*b)%4 && r != (kind+1+2*b)%4)

def opposite (r p : Nat) : Nat :=
  if inPairA r then (if (r+p+1)%2 == 0 then 0 else 3)
  else (if (r+p+1)%2 == 0 then 2 else 1)

def canMark (r b : Nat) (nb : Neighbor) : Bool :=
  (opposite r nb.2 + 8 - nb.1 - b)%4 <= 2

def succeeds (a : Nat) (ts : Triple) (ns : Neighbor × Neighbor × Neighbor) : Bool :=
  (triples [0,1]).any fun bs =>
    let r := (a+bs.1+bs.2.1+bs.2.2)%4
    let bad := [(ts.1,bs.1,ns.1),(ts.2.1,bs.2.1,ns.2.1),(ts.2.2,bs.2.2,ns.2.2)].filter
      (fun x => !safe x.1 x.2.1 r)
    match bad with
    | [] => true
    | [x] => canMark r x.2.1 x.2.2
    | _ => false

def predictedFailure (a : Nat) (ts : Triple) (ns : Neighbor × Neighbor × Neighbor) : Bool :=
  let ports := [(ts.1,ns.1),(ts.2.1,ns.2.1),(ts.2.2,ns.2.2)]
  let majors := ports.filter (fun x => x.1 == a)
  (a == 1 || a == 3) && (majors.length == 3 ||
    (majors.length == 2 && majors.all (fun x => x.2.1 == a && x.2.2 == 1)))

def tableAt (a t1 t2 t3 : Nat) : Bool :=
  nbrTriples.all fun ns => !succeeds a (t1,t2,t3) ns == predictedFailure a (t1,t2,t3) ns

def fullTable : Bool :=
  (List.range 4).all fun a => (triples [0,1,3]).all fun ts => tableAt a ts.1 ts.2.1 ts.2.2

-- Full literal finite profile table, independently replayed in Python.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem one_mark_table : fullTable = true := by native_decide

-- A smaller ordinary-kernel example of the exact profile check.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mixed_type_one_mark_kernel : tableAt 1 1 1 3 = true := by decide

-- Exact residual counts for a uniform cubic hub, two nominated marks,
-- both bits zero (the third incident bit is one).
def residual (a aw p : Nat) : Nat :=
  (opposite ((a+1)%4) p + 8-aw)%4

def residualTable : Bool :=
  [1,3].all fun a => [1,3].all fun aw => [0,1].all fun p =>
    residual a aw p == (if p == 1 then (if a == aw then 3 else 1)
                         else (if a == aw then 2 else 0))
theorem two_mark_residual : residualTable = true := by decide

-- If the two marked vertices share one edge, the residual counts are
-- feasible exactly except for opposite extremes.
def sharedTable : Bool :=
  (List.range 3).all fun t => (List.range 3).all fun u =>
    ([0,1].any fun z => z <= t && t <= z+1 && z <= u && u <= z+1) ==
      (!(t == 0 && u == 2) && !(t == 2 && u == 0))
theorem adjacent_mark_counts : sharedTable = true := by decide

-- A type-a constant path is safe precisely when its incident bit is
-- the unique minority bit of a cubic local assignment. Opposite type
-- reverses the condition.
def minority (b x y : Nat) : Bool := b != x && b != y

def safeTable : Bool :=
  [1,3].all fun a => [1,3].all fun t => (triples [0,1]).all fun bs =>
    safe t bs.1 ((a+bs.1+bs.2.1+bs.2.2)%4) ==
      (if a == t then minority bs.1 bs.2.1 bs.2.2 else !minority bs.1 bs.2.1 bs.2.2)
theorem cubic_unique_minority : safeTable = true := by decide

-- At a marked opposite-type port, complement only that port in the
-- even z-vector. Degree one is exactly the port's safety condition.
def markedTable : Bool :=
  [0,1].all fun y => (triples [0,1]).all fun bs =>
    if (bs.1+bs.2.1+bs.2.2)%2 == y then
      let z0 := (bs.1+y)%2
      let z1 := (bs.2.1+y)%2
      let z2 := (bs.2.2+y)%2
      ((1-z0)+z1+z2 == 1) == !minority bs.1 bs.2.1 bs.2.2
    else true
theorem minority_mark_factor : markedTable = true := by decide

-- Three consecutive mixed vertices: the two internal path bits are
-- 1-y, both endpoint majority boundary bits are y, and all three
-- minority/free boundary bits are 1-y. The center has parity 1-y.
def tripleTable : Bool :=
  [1,3].all fun a => [0,1].all fun y =>
    let b := 1-y
    let opp := (a+2)%4
    let rEnd := (a+y+2*b)%4
    let rMid := (a+3*b)%4
    (y+2*b)%2 == y && (3*b)%2 == b &&
      safe a y rEnd && safe opp b rEnd && safe opp b rMid
      && rEnd%2 != rMid%2
theorem three_mixed_path : tripleTable = true := by decide

-- The numerical Lovasz deficit thresholds (eta is an even integer).
theorem even_round (eta : Int) (hEven : eta % 2 = 0) (hBound : -4 < 2*eta) : 0 <= eta := by omega

theorem small_cut_bound (eta delta tau p f k : Int)
    (hEven : eta % 2 = 0) (hDef : 2*eta >= delta-2*tau+f-p)
    (hConn : 3*tau <= delta) (hMatch : p-f <= delta)
    (hPins : p <= k) (hFree : 0 <= f) (hK : k <= 5) : 0 <= eta := by omega

theorem small_pin_edges_bound (eta delta tau p f m : Int)
    (hEven : eta % 2 = 0) (hDef : 2*eta >= delta-2*tau+f-p)
    (hConn : 3*tau <= delta) (hDegree : 3*(p-f)-2*m <= delta)
    (hM : m <= 5) : 0 <= eta := by omega

theorem matching_pin_bound (eta delta tau p f m k : Int)
    (hEven : eta % 2 = 0) (hDef : 2*eta >= delta-2*tau+f-p)
    (hConn : 3*tau <= delta) (hDegree : 3*(p-f)-2*m <= delta)
    (hMatching : 2*m <= p) (hPins : p <= k) (hK : k <= 11) : 0 <= eta := by omega

#print axioms one_mark_table
#print axioms mixed_type_one_mark_kernel
#print axioms two_mark_residual
#print axioms adjacent_mark_counts
#print axioms cubic_unique_minority
#print axioms minority_mark_factor
#print axioms three_mixed_path
#print axioms even_round
#print axioms small_cut_bound
#print axioms small_pin_edges_bound
#print axioms matching_pin_bound
end RelayCubic27
