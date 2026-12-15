import Std

/-! Finite algebraic checks for the five-outside, rank-two Davenport subbranch.
    Codes are base-three vectors (least significant digit first).  `subsetSums`
    uses indexed subsets, preserving multiplicity.  These checks do not claim
    to formalize the binary reduction or the full lift-search certificate. -/
namespace DavenportRankTwo

def add3 : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (a % 3 + b % 3) % 3 + 3 * add3 n (a / 3) (b / 3)

def neg3 : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, a => (3 - a % 3) % 3 + 3 * neg3 n (a / 3)

def mul3 (n k a : Nat) : Nat :=
  if k % 3 = 0 then 0 else if k % 3 = 1 then a else neg3 n a

def subsetSums (n : Nat) : List Nat → List Nat
  | [] => [0]
  | a :: as => let s := subsetSums n as; s ++ s.map (add3 n a)

def signedSums (n : Nat) : List Nat → List (Nat × Nat)
  | [] => [(0,1)]
  | a :: as =>
    let s := signedSums n as
    s ++ s.map (fun (t,c) => (add3 n a t, (3-c)%3))

def zeroFree (n : Nat) (as : List Nat) : Bool :=
  ((subsetSums n as).count 0 == 1)

def q (n : Nat) (as : List Nat) (t : Nat) : Nat :=
  ((signedSums n as).foldl (fun s (u,c) => if u=t then s+c else s) 0) % 3

def extras (m : Nat) : List (Nat × Nat) :=
  (List.range m).flatMap (fun x => (List.range m).filterMap fun y =>
    if 0 < x && x ≤ y then some (x,y) else none)

def eCandidate (p : Nat × Nat) : Bool :=
  let as := [1,3,9,p.1,p.2]
  zeroFree 3 as && as.all (fun a => q 3 as a != 1)

def bCandidate (p : Nat × Nat) : Bool := zeroFree 2 [1,3,p.1,p.2]

def maps3 (a b c : Nat) : List Nat :=
  (List.range 27).map fun x =>
    add3 3 (add3 3 (mul3 3 (x%3) a) (mul3 3 (x/3%3) b)) (mul3 3 (x/9) c)

def maps2 (a b : Nat) : List Nat :=
  (List.range 9).map fun x => add3 2 (mul3 2 (x%3) a) (mul3 2 (x/3) b)

def orderedPair (x y : Nat) : Nat × Nat := (min x y,max x y)

def normalize3 (as : List Nat) : List (Nat × Nat) :=
  let idx := List.range 5
  idx.flatMap fun i => idx.flatMap fun j => idx.filterMap fun k => do
    if i=j || j=k || i=k then none else
    let m := maps3 as[i]! as[j]! as[k]!
    if m.eraseDups.length != 27 then none else
    let rs := idx.filter (fun h => h != i && h != j && h != k)
    some (orderedPair (m.idxOf as[rs[0]!]!) (m.idxOf as[rs[1]!]!))

def normalize2 (as : List Nat) : List (Nat × Nat) :=
  let idx := List.range 4
  idx.flatMap fun i => idx.filterMap fun j => do
    if i=j then none else
    let m := maps2 as[i]! as[j]!
    if m.eraseDups.length != 9 then none else
    let rs := idx.filter (fun h => h != i && h != j)
    some (orderedPair (m.idxOf as[rs[0]!]!) (m.idxOf as[rs[1]!]!))

def eClasses := [[1,3,4,9,10],[1,3,4,9,13]]
def bClasses := [[1,3,1,3],[1,3,1,4]]

def eOrbit := (eClasses.flatMap normalize3).eraseDups
def bOrbit := (bClasses.flatMap normalize2).eraseDups

set_option maxHeartbeats 0
set_option maxRecDepth 20000

-- All normalized candidates are reached by normalizing the displayed classes.
theorem e_normalized_coverage : ((extras 27).filter eCandidate).all (fun p => eOrbit.contains p) = true := by decide

theorem e_normalized_count : ((extras 27).filter eCandidate).length = 48 := by decide

theorem b_normalized_coverage : ((extras 9).filter bCandidate).all (fun p => bOrbit.contains p) = true := by decide

-- B covers the complete two-dimensional kernel; E has exactly four negative holes.
theorem b_full_subset_coverage : bClasses.all (fun bs => (List.range 9).all (fun x => (subsetSums 2 bs).contains x)) = true := by decide

def holes (n : Nat) (as : List Nat) := (List.range (3^n)).filter fun x => !(subsetSums n as).contains (neg3 n x)

theorem e_hole_sets : eClasses.map (holes 3) = [[1,3,9,14],[1,3,11,15]] := by decide

-- In evaluation coordinates, the two distinct affine coefficient functionals
-- are the two coordinate projections, and each occurs twice.
def bEvalClasses := [[1,3,1,3],[1,4,1,5]]

def omitIndex (xs : List Nat) (i : Nat) : List Nat := (xs.zipIdx.filter (fun p => p.2 != i)).map Prod.fst

theorem b_deleted_coefficients : bEvalClasses.all (fun bs =>
  (List.range 4).all fun i => (List.range 9).all fun t =>
    q 2 (omitIndex bs i) t == (1 + (if i%2=0 then t%3 else t/3)) % 3) = true := by decide

theorem b_total_eval : bEvalClasses.all (fun bs => bs.foldl (add3 2) 0 == 8) = true := by decide

#print axioms e_normalized_coverage
#print axioms e_normalized_count
#print axioms b_normalized_coverage
#print axioms b_full_subset_coverage
#print axioms e_hole_sets
#print axioms b_deleted_coefficients
#print axioms b_total_eval
end DavenportRankTwo
