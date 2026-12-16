import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DualObstruction55

-- A smallest vertex link of a 15-triangle 7-vertex system has 5 or 6 edges:
-- at most 10 triangles remain off the vertex, and the degree sum is 45.
theorem link_range (d : Nat) (hbase : 15 <= d+10) (hmin : 7*d <= 45) :
    d=5 \/ d=6 := by omega

-- Double-counting triples inside four-sets on a six-vertex ground set.
theorem base_bound (m : Nat) (h : 3*m <= 2*15) : m <= 10 := by omega

theorem ten_vertex_degree (d : Nat) (h : 10+2*d=20) : d=5 := by omega
theorem ten_pair_degree (c : Nat) (h : 5+5+c=12) : c=2 := by omega

-- For 9 base triples the total four-set deficit is 3. At a vertex it is
-- 20-(9+2d), hence 1 or 3. Exactly three vertices have deficit 3.
theorem nine_vertex_deficit (d delta : Nat)
    (h : 9+2*d+delta=20) (hd : delta<=3) :
    (d=4 /\ delta=3) \/ (d=5 /\ delta=1) := by omega

theorem three_low (a b : Nat) (hn : a+b=6) (hmass : 3*a+b=12) :
    a=3 /\ b=3 := by omega

-- Every deficient 4-set contains the three low vertices. Consequently
-- pair deficits are 3, 1, 0 according to whether the pair is low-low,
-- low-high or high-high. The following are the exact codegree equations.
theorem nine_pair_degrees (cAA cAB cBB : Nat)
    (hAA : 4+4+cAA+3=12) (hAB : 4+5+cAB+1=12)
    (hBB : 5+5+cBB=12) : cAA=1 /\ cAB=2 /\ cBB=2 := by omega

-- A six-edge apex link can use at most two of the three low-low pairs
-- (it is triangle-free). It would hit at least ten base-triangle/edge
-- incidences; each of the nine base triangles can be hit at most once.
theorem six_link_impossible (low other hits : Nat)
    (he : low+other=6) (ht : low<=2)
    (hi : hits=low+2*other) (hh : hits<=9) : False := by omega

-- The 5-edge link must hit every base triangle exactly once. An incident
-- link edge hits two distinct triangles, so each link vertex has degree <=2.
theorem five_link_degrees (d : Nat) (h : 2*d<=5) : d<=2 := by omega

theorem path_ends (a b : Nat) (hn : a+b=6) (hd : a+2*b=10) :
    a=2 /\ b=4 := by omega

-- Independently check the tiny endpoint obstruction in the only forest
-- case, the path 1-2-3-4-5-6. All selected triples must contain exactly
-- one path edge, and every four-set must contain exactly two triples.
def choose : Nat -> List Nat -> List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def subsetsOfSize {a : Type} : Nat -> List a -> List (List a)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (subsetsOfSize k xs).map (x::·) ++ subsetsOfSize (k+1) xs

def V : List Nat := [1,2,3,4,5,6]
def path : List (List Nat) := [[1,2],[2,3],[3,4],[4,5],[5,6]]
def contained (a b : List Nat) : Bool := a.all b.contains
def allowed : List (List Nat) := (choose 3 V).filter
    (fun t => (path.filter (fun e => contained e t)).length == 1)
def validTen (F : List (List Nat)) : Bool := (choose 4 V).all
    (fun q => (F.filter (fun t => contained t q)).length == 2)

theorem path_allowed_count : allowed.length=12 := by decide

theorem no_path_base : (subsetsOfSize 10 allowed).all
    (fun F => !(validTen F)) = true := by decide

-- Every codimension-three acyclic dual has t=(n-1)(n-2)/2 triangles.
-- The at-most-two-per-four condition gives 6 <= n after cancelling
-- the positive common factor (n-1)(n-2)(n-3) from the incidence bound.
theorem small_vertex_bound (n : Nat) (hn : 4<=n)
    (h : 6*(n-1)*(n-2)*(n-3) <= n*(n-1)*(n-2)*(n-3)) : 6<=n := by
  by_cases h6 : 6<=n
  · exact h6
  · have hh : n=4 \/ n=5 := by omega
    rcases hh with h4 | h5 <;> subst n <;> omega

#print axioms link_range
#print axioms base_bound
#print axioms ten_vertex_degree
#print axioms ten_pair_degree
#print axioms nine_vertex_deficit
#print axioms three_low
#print axioms nine_pair_degrees
#print axioms six_link_impossible
#print axioms five_link_degrees
#print axioms path_ends
#print axioms path_allowed_count
#print axioms no_path_base
#print axioms small_vertex_bound
end DualObstruction55
