import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace SmallRanks145

abbrev Profile := List (Nat × Nat × Nat)
-- A record (b,A,g) has deficiency label b, group size A, and consumes g slots.
def slots (b a : Nat) : Nat := max 1 (a+1-b)
def tri (r : Nat) : Nat := r*(r+1)/2
def benchmark (r n : Nat) : Nat :=
  let q := (n-tri r)/r
  let t := (n-tri r)%r
  ((List.range r).map fun i => (q+i+1+(if r-t <= i then 1 else 0))^2).sum

-- Direct recursive search with two sound lower bounds:
-- remaining cost >= b*n, and remaining cost*s >= n*n.
-- Fuel bounds the number of positive groups (each uses at least one slot).
def search : Nat → Nat → Nat → Nat → Nat → List Profile
  | 0, _, _, n, _ => if n==0 then [[]] else []
  | fuel+1, b, s, n, c =>
    if n==0 then [[]]
    else if s==0 || c*s<n*n || c<b*n || b>56 then []
    else
      (List.range (min 56 (c/n)+1-b)).flatMap fun j =>
        let l := b+j
        (List.range (min (l+s-1) n)).flatMap fun i =>
          let a := i+1
          let g := slots l a
          (search fuel (l+1) (s-g) (n-a) (c-l*a)).map (fun p => (l,a,g)::p)

def allCandidates (r : Nat) : List (Nat × Profile) :=
  (List.range (57-tri r)).flatMap fun i =>
    let n := i+tri r
    (search r 1 r n (benchmark r n-2)).map (fun p => (n,p))

-- Checking the precise candidate profiles, not just their number.
def expected4 : List (Nat × Profile) := [
 (12,[(2,2,1),(3,3,1),(4,4,1),(5,3,1)]),
 (13,[(2,2,1),(3,3,1),(4,4,1),(5,4,1)])]
def expected5 : List (Nat × Profile) := [
 (17,[(2,2,1),(3,3,1),(4,4,1),(5,5,1),(6,3,1)]),
 (17,[(2,2,1),(3,3,1),(4,4,1),(5,4,1),(6,4,1)]),
 (18,[(2,2,1),(3,3,1),(4,4,1),(5,5,1),(6,4,1)]),
 (18,[(2,2,1),(3,3,1),(4,4,1),(5,4,1),(6,5,1)]),
 (18,[(2,2,1),(3,3,1),(4,3,1),(5,5,1),(6,5,1)]),
 (18,[(2,2,1),(3,3,1),(4,4,1),(5,3,1),(6,6,1)]),
 (19,[(2,2,1),(3,3,1),(4,4,1),(5,5,1),(6,5,1)]),
 (19,[(2,2,1),(3,3,1),(4,4,1),(5,4,1),(6,6,1)]),
 (23,[(3,3,1),(4,4,1),(5,5,1),(6,6,1),(7,5,1)]),
 (24,[(3,3,1),(4,4,1),(5,5,1),(6,6,1),(7,6,1)])]

-- List membership equality, independent of order.
def sameMembers [BEq α] (xs ys : List α) : Bool :=
  xs.length == ys.length && xs.all (fun x => ys.contains x) && ys.all (fun y => xs.contains y)

theorem no_small2 : allCandidates 2 = [] := by decide +kernel
theorem no_small3 : allCandidates 3 = [] := by decide +kernel
theorem exact_small4 : sameMembers (allCandidates 4) expected4 = true := by decide +kernel
theorem exact_small5 : sameMembers (allCandidates 5) expected5 = true := by decide +kernel

-- For actual r parts, min loss d=b-a. The total loss must be even
-- and a single part cannot contribute more than half of all incidences.
def cost (p : Profile) : Nat := (p.map fun (b,a,_) => b*a).sum
def requiredLoss (p : Profile) : Nat := (p.map fun (b,a,_) => a*(b-a)).sum
def largestLoss (p : Profile) : Nat := (p.map fun (b,a,_) => a*(b-a)).foldl max 0
def feasibleBalance (r : Nat) (entry : Nat × Profile) : Bool :=
  let (n,p) := entry
  p.length==r && p.all (fun (_,_,g) => g==1) &&
  2*largestLoss p <= requiredLoss p + (benchmark r n-2-cost p)

def sole : Nat × Profile := (18,[(2,2,1),(3,3,1),(4,4,1),(5,4,1),(6,5,1)])
theorem exact_balance4 : expected4.filter (feasibleBalance 4) = [] := by decide
theorem exact_balance5 : expected5.filter (feasibleBalance 5) = [sole] := by decide
theorem sole_data : cost sole.2 = 79 ∧ requiredLoss sole.2 = 9 ∧ benchmark 5 18 = 82 := by decide

-- Independent exact evaluations for the r>=6 proof's finite tails.
def canonical (r n : Nat) : List Nat :=
  let q := (n-tri r)/r
  let t := (n-tri r)%r
  (List.range r).map fun i => q+i+1+(if r-t <= i then 1 else 0)
def cmax (r n : Nat) : Nat := ((canonical r n).getLast?).getD 0
def cmin (r n : Nat) : Nat := ((canonical r n).head?).getD 0

def tailBound (p n j a : Nat) : Nat :=
  let k := p-j
  let m := n-k-a
  let B := max a (cmax (j-1) m+1)
  benchmark (j-1) m+(a+k)*B+k*(k+1)/2

def allTails (p low high : Nat) : Bool :=
  (List.range (high+1-low)).all fun i =>
    let n := low+i
    (List.range (p-1)).all fun u =>
      let j := u+1
      let k := p-j
      if j==1 then benchmark p n <= tailBound p n j (n-k)
      else (List.range (n-k-tri (j-1))).all fun x =>
        benchmark p n <= tailBound p n j (x+1)

theorem tail_six : allTails 6 26 37 = true := by decide +kernel
theorem tail_seven : allTails 7 41 52 = true := by decide +kernel
theorem large_slack_six :
  (List.range 4).all (fun i => (List.range 2).all fun j =>
    let n := i+26
    let d := j+7
    benchmark 6 n + d*cmax 6 (n+d) <= benchmark 6 (n+d)) = true := by decide

def capFiveBound (n j a : Nat) : Nat :=
  let k := 5-j
  let m := n-k-a-1
  let B := max a (cmax (j-1) m+1)
  benchmark (j-1) m+cmin (j-1) m+(a+k)*B+k*(k+1)/2

theorem five_capacity_tail :
  (List.range 10).all (fun i =>
    let n := i+26
    benchmark 6 n <= n*(n-5)+10 &&
    (List.range 4).all fun u =>
      let j := u+2
      let k := 5-j
      (List.range (n-k-1-tri (j-1))).all fun x =>
        benchmark 6 n <= capFiveBound n j (x+1)) = true := by decide +kernel

theorem six_into_seven :
  (List.range 5).all (fun i =>
    benchmark 7 (i+41)+4 <= benchmark 6 (i+40)) = true := by decide

#print axioms tail_six
#print axioms tail_seven
#print axioms large_slack_six
#print axioms five_capacity_tail
#print axioms six_into_seven
#print axioms no_small2
#print axioms no_small3
#print axioms exact_small4
#print axioms exact_small5
#print axioms exact_balance4
#print axioms exact_balance5
#print axioms sole_data
end SmallRanks145
