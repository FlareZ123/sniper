import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ConductanceMultipartiteDirector
def partitions : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n == 0 then [[]] else []
  | fuel+1, n, cap =>
    if n == 0 then [[]] else
      (List.range (min n cap)).flatMap fun j =>
        let p := j+1
        (partitions fuel (n-p) p).map (p :: ·)
def cases (n : Nat) : List (List Nat) :=
  (partitions n n 12).filter fun ps =>
    let k := n - ps.headD 0
    4 ≤ k && k ≤ 18
def squares (xs : List Nat) : Nat := (xs.map (fun x => x*x)).sum
def edges (ps : List Nat) : Nat := (ps.sum*ps.sum-squares ps)/2
def stats (ps xs : List Nat) : Nat × Nat :=
  let n := ps.sum
  let s := xs.sum
  let vol := (List.zipWith (fun p x => (n-p)*x) ps xs).sum
  let twiceInternal := s*s-squares xs
  (vol-twiceInternal, min vol (2*edges ps-vol))
def halfCounts : List Nat → Bool → List Nat
  | [], _ => []
  | p::ps, sign =>
    if p%2 == 0 then (p/2)::halfCounts ps sign
    else (p/2 + if sign then 1 else 0)::halfCounts ps (!sign)
def halfTest (ps : List Nat) : Bool :=
  let (c,v) := stats ps (halfCounts ps false)
  v > 0 && 9*c ≤ 5*v
def counts : List Nat → Nat → Nat → List (List Nat)
  | [], _, _ => [[]]
  | p::ps, prevP, prevX =>
    (List.range (p+1)).flatMap fun x =>
      if p == prevP && x < prevX then [] else
        (counts ps p x).map (x :: ·)
def better (best candidate : Nat × Nat) : Nat × Nat :=
  if candidate.2 > 0 && candidate.1 * best.2 < best.1 * candidate.2
  then candidate else best
def exactRatio (ps : List Nat) : Nat × Nat :=
  let (a,b) := (counts ps 0 0).foldl (fun best xs => better best (stats ps xs)) (1,1)
  let d := a.gcd b
  (a/d,b/d)
def prog (a b : Nat) : Bool :=
  let delta := 9*a-5*b
  delta > 0 && [(1,5),(2,1),(3,6),(4,11),(5,16)].any (fun (g,D) =>
    let t := 2*g*b
    t%delta == 0 && t/delta ≥ D && (t/delta-D)%9 == 0)
def outliers : List (Nat × Nat) := [(3,4),(5,7),(11,17),(19,31),(29,49),(41,71)]
def survivors (n : Nat) : List (List Nat) := (cases n).filter (fun ps => !halfTest ps)
def high (n : Nat) : List (Nat × Nat) :=
  ((survivors n).map exactRatio).filter (fun (a,b) => 9*a > 5*b)
def allowed (n : Nat) : Bool := (high n).all fun (a,b) => prog a b || outliers.contains (a,b)
def largePartBound (k : Nat) : Bool :=
  let x := k/2
  let y := k-x
  let cap := k*(k-1)/2
  2*y*13 ≥ x*(x-1) && 2*x*13 ≥ y*(y-1) &&
  (List.range (cap+1)).all (fun M =>
    if k%2 == 0 then (k*13+M)*(k-1) ≥ 9*M+5*k*(k-1)
    else (k*13+M)*k*k ≥ 9*13*k+(9*k+18)*M+5*k*k*k)
theorem large_part_arithmetic : (List.range 15).all (fun j => largePartBound (j+4)) = true := by decide
theorem exceptional_witnesses :
  exactRatio [1,1,1,1,1] = (3,4) ∧
  exactRatio [2,1,1,1] = (5,7) ∧
  exactRatio [2,1,1,1,1,1] = (11,17) ∧
  exactRatio [2,1,1,1,1,1,1,1] = (19,31) ∧
  exactRatio [2,1,1,1,1,1,1,1,1,1] = (29,49) ∧
  exactRatio [2,1,1,1,1,1,1,1,1,1,1,1] = (41,71) := by decide
theorem small_hubs :
  (List.range 9).all (fun j =>
    let z := j+1
    ([[z,2],[z,1,1],[z,3],[z,2,1],[z,1,1,1]] : List (List Nat)).all (fun ps =>
      let (a,b) := exactRatio ps
      9*a ≤ 5*b || prog a b || outliers.contains (a,b))) = true := by decide
theorem allowed_order_2 : allowed 2 = true := by decide
theorem allowed_order_3 : allowed 3 = true := by decide
theorem allowed_order_4 : allowed 4 = true := by decide
theorem allowed_order_5 : allowed 5 = true := by decide
theorem allowed_order_6 : allowed 6 = true := by decide
theorem allowed_order_7 : allowed 7 = true := by decide
theorem allowed_order_8 : allowed 8 = true := by decide
theorem allowed_order_9 : allowed 9 = true := by decide
theorem allowed_order_10 : allowed 10 = true := by decide
theorem allowed_order_11 : allowed 11 = true := by decide
theorem allowed_order_12 : allowed 12 = true := by decide
theorem allowed_order_13 : allowed 13 = true := by decide
theorem allowed_order_14 : allowed 14 = true := by decide
theorem allowed_order_15 : allowed 15 = true := by decide
theorem allowed_order_16 : allowed 16 = true := by decide
theorem allowed_order_17 : allowed 17 = true := by decide
theorem allowed_order_18 : allowed 18 = true := by decide
theorem allowed_order_19 : allowed 19 = true := by decide
theorem allowed_order_20 : allowed 20 = true := by decide
theorem allowed_order_21 : allowed 21 = true := by decide
theorem allowed_order_22 : allowed 22 = true := by decide
#print axioms large_part_arithmetic
#print axioms exceptional_witnesses
#print axioms small_hubs
#print axioms allowed_order_2
#print axioms allowed_order_3
#print axioms allowed_order_4
#print axioms allowed_order_5
#print axioms allowed_order_6
#print axioms allowed_order_7
#print axioms allowed_order_8
#print axioms allowed_order_9
#print axioms allowed_order_10
#print axioms allowed_order_11
#print axioms allowed_order_12
#print axioms allowed_order_13
#print axioms allowed_order_14
#print axioms allowed_order_15
#print axioms allowed_order_16
#print axioms allowed_order_17
#print axioms allowed_order_18
#print axioms allowed_order_19
#print axioms allowed_order_20
#print axioms allowed_order_21
#print axioms allowed_order_22
end ConductanceMultipartiteDirector
