import Std

namespace LinearForest37
abbrev Edge := Nat × Nat
abbrev State := List (List Nat)

def edge (u v : Nat) : Edge := (min u v, max u v)
def pathEdges : List Nat → List Edge
  | u :: v :: rest => edge u v :: pathEdges (v :: rest)
  | _ => []
def edges (P : State) : List Edge := P.flatMap pathEdges

-- A path-cover witness: all vertices across its paths are distinct. Isolates
-- may be omitted. Edges are canonical unordered pairs.
def Valid (H : List Edge) (k : Nat) (P : State) : Prop :=
  P.flatten.Nodup ∧ (edges P).length = k ∧
  (edges P).all (fun e => H.contains e) = true
instance (H : List Edge) (k : Nat) (P : State) : Decidable (Valid H k P) := by
  unfold Valid; infer_instance

def Adj (P Q : State) : Prop :=
  ((edges P).filter (fun e => !(edges Q).contains e)).length = 1 ∧
  ((edges Q).filter (fun e => !(edges P).contains e)).length = 1
instance (P Q : State) : Decidable (Adj P Q) := by
  unfold Adj; infer_instance

def score (P T : State) : Nat := ((edges P).filter (fun e => (edges T).contains e)).length

inductive Reachable (H : List Edge) (k : Nat) (P : State) : State → Prop where
  | refl : Valid H k P → Reachable H k P P
  | tail {Q R : State} : Reachable H k P Q → Valid H k R → Adj Q R → Reachable H k P R

def F : State := [[0,1,2,3,4,5],[6,7,8,9,10,11,12]]
def T : State := [[0,1,4,3,2,5],[6,7,8,9,10,11,12]]
def U : List Edge := edges F ++ (edges T).filter (fun e => !(edges F).contains e)

def Improvement (extra : List Edge) : Prop :=
  ∃ X, Reachable (U ++ extra) 11 F X ∧ score X T > score F T

theorem base_score : score F T = 9 := by decide

theorem trace_0_2 : Improvement [(0, 2)] := by
  refine ⟨[[3, 4, 1, 0, 2, 5], [6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 0, 2, 3, 4, 5], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_2

theorem trace_0_3 : Improvement [(0, 3)] := by
  refine ⟨[[4, 1, 0, 3, 2, 5], [6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 3, 2, 5, 4], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 0, 3, 4, 5, 2], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_3

theorem trace_0_4 : Improvement [(0, 4)] := by
  refine ⟨[[1, 0, 4, 3, 2, 5], [6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[3, 4, 0, 1, 2, 5], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_4

theorem trace_0_5 : Improvement [(0, 5)] := by
  refine ⟨[[2, 3, 4, 1, 0, 5], [6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 5, 4, 3, 2], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_5

theorem trace_0_6 : Improvement [(0, 6)] := by
  refine ⟨[[2, 3, 4, 1, 0, 6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 6, 7, 8, 9, 10, 11, 12], [2, 3, 4, 5]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_6

theorem trace_0_12 : Improvement [(0, 12)] := by
  refine ⟨[[2, 3, 4, 1, 0, 12, 11, 10, 9, 8, 7, 6]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 12, 11, 10, 9, 8, 7, 6], [2, 3, 4, 5]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_12

theorem trace_0_13 : Improvement [(0, 13)] := by
  refine ⟨[[2, 3, 4, 1, 0, 13], [6, 7, 8, 9, 10, 11, 12]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 0, 13], [2, 3, 4, 5], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_13

theorem trace_0_7_0_8 : Improvement [(0, 7), (0, 8)] := by
  refine ⟨[[5, 2, 3, 4, 1, 0, 8, 9, 10, 11, 12], [6, 7]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 4, 3, 2, 5], [6, 7, 0, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 1, 2, 5], [6, 7, 0, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 2, 5, 4, 3], [6, 7, 0, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 5, 2, 1, 0, 7, 6], [8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_7_0_8

theorem trace_0_8_0_9 : Improvement [(0, 8), (0, 9)] := by
  refine ⟨[[5, 2, 3, 4, 1, 0, 9, 10, 11, 12], [6, 7, 8]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 4, 3, 2, 5], [6, 7, 8, 0, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 1, 2, 5], [6, 7, 8, 0, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 2, 5, 4, 3], [6, 7, 8, 0, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 5, 2, 1, 0, 8, 7, 6], [9, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_8_0_9

theorem trace_0_9_0_10 : Improvement [(0, 9), (0, 10)] := by
  refine ⟨[[5, 2, 3, 4, 1, 0, 10, 11, 12], [6, 7, 8, 9]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 4, 3, 2, 5], [6, 7, 8, 9, 0, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 1, 2, 5], [6, 7, 8, 9, 0, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 2, 5, 4, 3], [6, 7, 8, 9, 0, 10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 5, 2, 1, 0, 9, 8, 7, 6], [10, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_9_0_10

theorem trace_0_10_0_11 : Improvement [(0, 10), (0, 11)] := by
  refine ⟨[[5, 2, 3, 4, 1, 0, 11, 12], [6, 7, 8, 9, 10]], ?_, by decide⟩
  refine Reachable.tail (Q := [[1, 4, 3, 2, 5], [6, 7, 8, 9, 10, 0, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 1, 2, 5], [6, 7, 8, 9, 10, 0, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 0, 11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[3, 4, 5, 2, 1, 0, 10, 9, 8, 7, 6], [11, 12]]) ?_ (by decide) (by decide)
  refine Reachable.tail (Q := [[0, 1, 2, 5, 4, 3], [6, 7, 8, 9, 10, 11, 12]]) ?_ (by decide) (by decide)
  exact Reachable.tail (Q := F) (Reachable.refl (by decide)) (by decide) (by decide)
#print axioms trace_0_10_0_11

-- At most one element of each of the pairs (0,1), (2,3), and at most one
-- unpaired last element can be selected. The extra adjacency (1,2), (3,4)
-- is not needed for this upper bound.
theorem five_path_cap (a b c d e : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1) (hd : d ≤ 1) (he : e ≤ 1)
    (hab : a+b ≤ 1) (hcd : c+d ≤ 1) : a+b+c+d+e ≤ 3 := by omega
#print axioms five_path_cap
end LinearForest37

