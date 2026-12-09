import Std

namespace LocalMedicoCritic

-- A finite undirected graph: an explicit distance function can be certified
-- using an edge bound and a descending neighbor for every unequal pair.
inductive Walk {V : Type} (adj : V -> V -> Prop) : V -> V -> Nat -> Prop where
  | nil (u : V) : Walk adj u u 0
  | step {u v w : V} {n : Nat} : adj u v -> Walk adj v w n -> Walk adj u w (n+1)

theorem distance_lower {V : Type} {adj : V -> V -> Prop} (d : V -> V -> Nat)
    (zero : forall u, d u u = 0)
    (edge : forall u v w, adj u v -> d u w <= d v w + 1)
    {u v : V} {n : Nat} (p : Walk adj u v n) : d u v <= n := by
  induction p with
  | nil u => rw [zero]; exact Nat.le_refl 0
  | @step u v w n a p ih => have h := edge u v w a; omega

theorem distance_attained {V : Type} {adj : V -> V -> Prop} (d : V -> V -> Nat)
    (diag : forall u, d u u = 0)
    (down : forall u v, Ne u v -> exists w, adj u w /\ d w v + 1 = d u v)
    (u v : V) : Walk adj u v (d u v) := by
  classical
  by_cases h : u = v
  . subst u
    rw [diag]
    exact Walk.nil v
  . obtain ⟨w, a, hw⟩ := down u v h
    rw [← hw]
    exact Walk.step a (distance_attained d diag down w v)
termination_by d u v
decreasing_by omega

-- Concrete witness: root 0, singles 1..4, pairs 5..10 in lexicographic
-- order, stars 11..14, top 15. The masks encode the undirected graph.
abbrev V16 := Fin 16

def mask : Array Nat := #[30, 225, 801, 1345, 1665, 6150, 10250, 18450, 12300, 20500, 24600, 32992, 33568, 34112, 34432, 30720]

def Adj (u v : V16) : Prop := (mask[u.val]!).testBit v.val = true
instance (u v : V16) : Decidable (Adj u v) := by unfold Adj; infer_instance

def distanceTable : Array (Array Nat) := #[
  #[0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4],
  #[1, 0, 2, 2, 2, 1, 1, 1, 3, 3, 3, 2, 2, 2, 2, 3],
  #[1, 2, 0, 2, 2, 1, 3, 3, 1, 1, 3, 2, 2, 2, 2, 3],
  #[1, 2, 2, 0, 2, 3, 1, 3, 1, 3, 1, 2, 2, 2, 2, 3],
  #[1, 2, 2, 2, 0, 3, 3, 1, 3, 1, 1, 2, 2, 2, 2, 3],
  #[2, 1, 1, 3, 3, 0, 2, 2, 2, 2, 4, 1, 1, 3, 3, 2],
  #[2, 1, 3, 1, 3, 2, 0, 2, 2, 4, 2, 1, 3, 1, 3, 2],
  #[2, 1, 3, 3, 1, 2, 2, 0, 4, 2, 2, 1, 3, 3, 1, 2],
  #[2, 3, 1, 1, 3, 2, 2, 4, 0, 2, 2, 3, 1, 1, 3, 2],
  #[2, 3, 1, 3, 1, 2, 4, 2, 2, 0, 2, 3, 1, 3, 1, 2],
  #[2, 3, 3, 1, 1, 4, 2, 2, 2, 2, 0, 3, 3, 1, 1, 2],
  #[3, 2, 2, 2, 2, 1, 1, 1, 3, 3, 3, 0, 2, 2, 2, 1],
  #[3, 2, 2, 2, 2, 1, 3, 3, 1, 1, 3, 2, 0, 2, 2, 1],
  #[3, 2, 2, 2, 2, 3, 1, 3, 1, 3, 1, 2, 2, 0, 2, 1],
  #[3, 2, 2, 2, 2, 3, 3, 1, 3, 1, 1, 2, 2, 2, 0, 1],
  #[4, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 0]
]

def dist (u v : V16) : Nat := (distanceTable[u.val]!)[v.val]!

def root : V16 := 0

def Med (x y z : V16) : Prop :=
    dist root z + dist z x = dist root x /\
    dist root z + dist z y = dist root y /\
    dist x z + dist z y = dist x y
instance (x y z : V16) : Decidable (Med x y z) := by unfold Med; infer_instance

set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem adj_symmetric : forall u v : V16, Adj u v -> Adj v u := by decide

theorem adj_irreflexive : forall u : V16, Not (Adj u u) := by decide

theorem four_regular : forall u : V16, ((List.finRange 16).filter (fun v => decide (Adj u v))).length = 4 := by decide

theorem diag_zero : forall u : V16, dist u u = 0 := by decide

theorem dist_symmetric : forall u v : V16, dist u v = dist v u := by decide

theorem adjacent_distance_one : forall u v : V16, Adj u v <-> dist u v = 1 := by decide

theorem edge_lipschitz : forall u v w : V16, Adj u v -> dist u w <= dist v w + 1 := by decide

theorem decreasing_neighbor : forall u v : V16, Ne u v -> exists w : V16, Adj u w /\ dist w v + 1 = dist u v := by decide

-- Not merely a table of claimed distances: these two results identify
-- the displayed distances with the actual graph metric.
theorem metric_lower (u v : V16) (n : Nat) (p : Walk Adj u v n) : dist u v <= n :=
  distance_lower dist diag_zero edge_lipschitz p

theorem metric_attained (u v : V16) : Walk Adj u v (dist u v) :=
  distance_attained dist diag_zero decreasing_neighbor u v

theorem local_medico_two : forall x y : V16, dist x y <= 2 ->
    exists z : V16, Med x y z /\ forall w : V16, Med x y w -> w = z := by decide

-- Vertices 1 and 11 have three distinct common neighbors 5,6,7.
-- This is impossible in a hypercube, where common-neighbor pairs differ
-- in exactly two coordinates and then have precisely two common neighbors.
theorem common_neighbors_three :
    Ne (1 : V16) 11 /\ Ne (5 : V16) 6 /\ Ne (5 : V16) 7 /\ Ne (6 : V16) 7 /\
    Adj 1 5 /\ Adj 1 6 /\ Adj 1 7 /\ Adj 11 5 /\ Adj 11 6 /\ Adj 11 7 := by decide

-- Pair 8 = {1,2} (zero-based coordinate labels), star 11 = {0}.
theorem fails_at_three : dist 8 11 = 3 /\ Med 8 11 2 /\ Med 8 11 3 /\ Ne (2 : V16) 3 := by decide

#print axioms distance_lower
#print axioms distance_attained
#print axioms adj_symmetric
#print axioms adj_irreflexive
#print axioms four_regular
#print axioms diag_zero
#print axioms dist_symmetric
#print axioms adjacent_distance_one
#print axioms edge_lipschitz
#print axioms decreasing_neighbor
#print axioms metric_lower
#print axioms metric_attained
#print axioms local_medico_two
#print axioms common_neighbors_three
#print axioms fails_at_three

end LocalMedicoCritic
