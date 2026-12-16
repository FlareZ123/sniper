import Lean

namespace OppositeHueFarPair59

/-
Vertex labels:
  0=x, 1=y, 2=a, 3=b, 4=c;
  5,6 are the two B-vertices in the a-connector;
  7,8 are its C-vertices;
  9,10 are the two B-vertices in the b-connector;
  11,12 are its C-vertices.
The undirected graph has hubs xy, marked triangle abc, and two K_{2,2}
connectors whose B-vertices each have a port to a or b, respectively.
-/

def neighbors : Nat → List Nat
  | 0 => [1,2,4]
  | 1 => [0,3]
  | 2 => [0,3,4,5,6]
  | 3 => [1,2,4,9,10]
  | 4 => [0,2,3]
  | 5 => [2,7,8]
  | 6 => [2,7,8]
  | 7 => [5,6]
  | 8 => [5,6]
  | 9 => [3,11,12]
  | 10 => [3,11,12]
  | 11 => [9,10]
  | 12 => [9,10]
  | _ => []

def adj (u v : Nat) : Bool := (neighbors u).contains v

def distinct6 (a b c d e f : Nat) : Bool :=
  (a != b) && (a != c) && (a != d) && (a != e) && (a != f) &&
  (b != c) && (b != d) && (b != e) && (b != f) &&
  (c != d) && (c != e) && (c != f) &&
  (d != e) && (d != f) && (e != f)

def hasCycleFrom (a : Nat) : Bool :=
  (neighbors a).any (fun b => (neighbors b).any (fun c =>
    (neighbors c).any (fun d => (neighbors d).any (fun e =>
      (neighbors e).any (fun f =>
        distinct6 a b c d e f && adj f a)))))

def noSix : Bool := !(List.range 13).any hasCycleFrom

def symmetricOn13 : Bool :=
  (List.range 13).all (fun u =>
    (List.range 13).all (fun v => adj u v == adj v u))

theorem neighbor_table_symmetric : symmetricOn13 = true := by decide

/-- Exhaustive DFS over all length-five walks from each vertex,
    rejecting repeated vertices and requiring the closing edge. -/
theorem no_six_cycle : noSix = true := by decide

def path5 (a b c d e f : Nat) : Bool :=
  distinct6 a b c d e f && adj a b && adj b c && adj c d && adj d e && adj e f

/-- Opposite-hue marked edge a-b is the central edge of this far-pair path. -/
theorem opposite_hue_far_pair_path : path5 7 5 2 3 9 11 = true := by decide

/-- Each of the four far C-vertices has a five-edge path to both hubs. -/
theorem all_far_to_both_hubs :
  path5 7 5 2 3 1 0 = true ∧ path5 7 5 2 4 0 1 = true ∧
  path5 8 5 2 3 1 0 = true ∧ path5 8 5 2 4 0 1 = true ∧
  path5 11 9 3 2 4 0 = true ∧ path5 11 9 3 2 0 1 = true ∧
  path5 12 9 3 2 4 0 = true ∧ path5 12 9 3 2 0 1 = true := by decide

/-- Conditional budget lemma for the E_J=3 shared-neighbor subcase.
If N active connectors contribute at most 2e+2 far vertices each,
their incidence pattern forces rho >= 2N, and the two marked groups
cost E_M >= 4, then the defect cannot be negative. This theorem only
checks the arithmetic consequence; the graph-theoretic hypotheses
still have to be established for a given branch. -/
theorem no_negative_from_shared_neighbor_budget
    (N rho f EM : Nat)
    (hrho : 2 * N <= rho)
    (hEM : 4 <= EM)
    (hfar : f <= 6 + 2 * N) :
    f + 1 <= rho + 3 + EM := by omega

/-- Local uncharged connector inequality. Here `rho` is the cycle-rank
contribution `k-1+r` when all k ports attach to one already-connected
marked component; `e` is the connector excess with p=0; and `f` is its
far-vertex count. -/
theorem connector_far_bound_paid_by_rank_and_excess
    (b k r e f rho : Nat)
    (hb : b <= k)
    (hrho : rho + 1 = k + r)
    (he : e + b + 2 = 2 * k + 2 * r)
    (hfar : f + 2 <= 2 * b + 2 * r) :
    f <= rho + e + 1 := by omega

/-- In the restricted no-inactive-link case with a base marked triangle
(rank at least one, marked cost at least three), N single-mark uncharged
connectors, and total excess three, N<=3 prevents negative defect. -/
theorem no_negative_single_mark_EJ3
    (N rho rhoActive f EM : Nat)
    (hN : N <= 3)
    (hrho : rho >= 1 + rhoActive)
    (hfar : f <= rhoActive + 3 + N)
    (hEM : 3 <= EM) :
    f + 1 <= rho + 3 + EM := by omega

end OppositeHueFarPair59

#print axioms OppositeHueFarPair59.neighbor_table_symmetric
#print axioms OppositeHueFarPair59.no_six_cycle
#print axioms OppositeHueFarPair59.opposite_hue_far_pair_path
#print axioms OppositeHueFarPair59.all_far_to_both_hubs
#print axioms OppositeHueFarPair59.no_negative_from_shared_neighbor_budget
