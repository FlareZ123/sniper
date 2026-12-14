import Std

/-!
# A genuine finite rejection of an unrestricted run-alignment claim

The graph is K5 with the edge 0--1 removed.  The marked set S is {0,1}.
It has vertex connectivity and minimum degree three, larger than |S|=2.
Hamiltonian paths of maximum squared exterior-run potential have potential
nine, end at the two marked vertices, and have no largest run at an end.

This is NOT a counterexample to Zhan's conjecture.  S is an arbitrary marked
set, not an asserted intersection with a longest cycle.  The result rejects
an attempted alignment inference from connectivity and marked-set size alone.

All finite checks use ordinary `decide`, hence kernel reduction.  Connectivity
is stated with arbitrary deleted vertex sets and unbounded inductive paths;
the finite two-step table is lifted to that ordinary reachability predicate.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace Alignment147

abbrev Vertex := Fin 5

def Adj (u v : Vertex) : Prop :=
  u ≠ v ∧ ¬ (u = 0 ∧ v = 1) ∧ ¬ (u = 1 ∧ v = 0)

instance (u v : Vertex) : Decidable (Adj u v) := by
  unfold Adj
  infer_instance

theorem adjacency_symmetric : ∀ u v : Vertex, Adj u v → Adj v u := by decide
theorem adjacency_loopless : ∀ u : Vertex, ¬ Adj u u := by decide

def bit (b : Bool) : Nat := if b then 1 else 0

/-- Cardinality of an arbitrary subset of the five vertices. -/
def count (D : Vertex → Bool) : Nat :=
  bit (D 0) + bit (D 1) + bit (D 2) + bit (D 3) + bit (D 4)

def mask (b0 b1 b2 b3 b4 : Bool) (v : Vertex) : Bool :=
  match v.val with
  | 0 => b0
  | 1 => b1
  | 2 => b2
  | 3 => b3
  | _ => b4

theorem mask_eta (D : Vertex → Bool) :
    mask (D 0) (D 1) (D 2) (D 3) (D 4) = D := by
  funext v
  rcases v with ⟨v, hv⟩
  have hcases : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl <;> rfl

/-- An arbitrary finite walk avoiding all deleted vertices, with no length bound. -/
inductive ReachableAvoiding (D : Vertex → Bool) : Vertex → Vertex → Prop
  | refl (v : Vertex) (hv : D v = false) : ReachableAvoiding D v v
  | step {u v w : Vertex} (hu : D u = false) (huv : Adj u v)
      (tail : ReachableAvoiding D v w) : ReachableAvoiding D u w

theorem ReachableAvoiding.start_allowed
    {D : Vertex → Bool} {u v : Vertex} (h : ReachableAvoiding D u v) :
    D u = false := by
  cases h with
  | refl _ hv => exact hv
  | step hu _ _ => exact hu

/-- Standard vertex connectivity, with every deleted subset explicitly quantified. -/
def KConnected (k : Nat) : Prop :=
  k < 5 ∧ ∀ D : Vertex → Bool, count D < k →
    ∀ u v : Vertex, D u = false → D v = false → ReachableAvoiding D u v

def TwoStep (D : Vertex → Bool) (u v : Vertex) : Prop :=
  u = v ∨ Adj u v ∨ ∃ w : Vertex, D w = false ∧ Adj u w ∧ Adj w v

instance (D : Vertex → Bool) (u v : Vertex) : Decidable (TwoStep D u v) := by
  unfold TwoStep
  infer_instance

/-- The 32 deletion sets are checked as five Boolean coordinates. -/
private theorem finite_two_step :
    ∀ b0 b1 b2 b3 b4 : Bool,
      count (mask b0 b1 b2 b3 b4) < 3 →
      ∀ u v : Vertex,
        mask b0 b1 b2 b3 b4 u = false →
        mask b0 b1 b2 b3 b4 v = false →
        TwoStep (mask b0 b1 b2 b3 b4) u v := by
  decide

theorem connected_after_two_deletions
    (D : Vertex → Bool) (hD : count D < 3)
    (u v : Vertex) (hu : D u = false) (hv : D v = false) :
    ReachableAvoiding D u v := by
  have h := finite_two_step (D 0) (D 1) (D 2) (D 3) (D 4)
  rw [mask_eta D] at h
  rcases h hD u v hu hv with he | he | ⟨w, hw, huw, hwv⟩
  · subst v
    exact .refl u hu
  · exact .step hu he (.refl v hv)
  · exact .step hu huw (.step hw hwv (.refl v hv))

theorem three_connected : KConnected 3 := by
  refine ⟨by decide, ?_⟩
  exact connected_after_two_deletions

def coreCut : Vertex → Bool := mask false false true true true

private theorem zero_has_no_surviving_neighbor :
    ∀ v : Vertex, coreCut v = false → ¬ Adj 0 v := by decide

private theorem from_zero_after_core_cut
    {v : Vertex} (h : ReachableAvoiding coreCut 0 v) : v = 0 := by
  cases h with
  | refl => rfl
  | step _ he tail =>
    exact False.elim (zero_has_no_surviving_neighbor _ tail.start_allowed he)

theorem core_cut_disconnects : ¬ ReachableAvoiding coreCut 0 1 := by
  intro h
  have he : (1 : Vertex) = 0 := from_zero_after_core_cut h
  have hn : (1 : Vertex) ≠ 0 := by decide
  exact hn he

theorem not_four_connected : ¬ KConnected 4 := by
  intro h
  exact core_cut_disconnects (h.2 coreCut (by decide) 0 1 (by decide) (by decide))

theorem connectivity_exactly_three : KConnected 3 ∧ ¬ KConnected 4 :=
  ⟨three_connected, not_four_connected⟩

def degree (u : Vertex) : Nat := count (fun v => decide (Adj u v))

theorem minimum_degree_exactly_three :
    (∀ v : Vertex, 3 ≤ degree v) ∧ (∃ v : Vertex, degree v = 3) := by decide

def marked (v : Vertex) : Bool := v == 0 || v == 1

theorem marked_cardinality : count marked = 2 := by decide

/-- Five distinct vertices joined consecutively, hence a Hamiltonian path. -/
def Hamiltonian (a b c d e : Vertex) : Prop :=
  ([a, b, c, d, e] : List Vertex).Nodup ∧
    Adj a b ∧ Adj b c ∧ Adj c d ∧ Adj d e

instance (a b c d e : Vertex) : Decidable (Hamiltonian a b c d e) := by
  unfold Hamiltonian
  infer_instance

def runSizesAux : List Vertex → Nat → List Nat
  | [], current => [current]
  | v :: rest, current =>
      if marked v then current :: runSizesAux rest 0
      else runSizesAux rest (current + 1)

def runSizes (P : List Vertex) : List Nat := runSizesAux P 0

def potential (P : List Vertex) : Nat :=
  (runSizes P).foldl (fun total n => total + n * n) 0

def LargestRunAtEnd (P : List Vertex) : Prop :=
  let r := runSizes P
  Nat.max (r.head?.getD 0) (r.getLast?.getD 0) = r.foldl Nat.max 0

instance (P : List Vertex) : Decidable (LargestRunAtEnd P) := by
  unfold LargestRunAtEnd
  infer_instance

/-- Ordinary kernel evaluation checks all five-vertex tuples, hence all 120 permutations. -/
private theorem finite_hamiltonian_facts :
    ∀ a b c d e : Vertex, Hamiltonian a b c d e →
      potential [a, b, c, d, e] ≤ 9 ∧
      (potential [a, b, c, d, e] = 9 →
        marked a = true ∧ marked e = true ∧ ¬ LargestRunAtEnd [a, b, c, d, e]) ∧
      (LargestRunAtEnd [a, b, c, d, e] → potential [a, b, c, d, e] ≤ 5) ∧
      (∀ v : Vertex, v ∈ ([a, b, c, d, e] : List Vertex)) := by
  decide

theorem Hamiltonian.covers_all_vertices
    {a b c d e : Vertex} (h : Hamiltonian a b c d e) :
    ∀ v : Vertex, v ∈ ([a, b, c, d, e] : List Vertex) :=
  (finite_hamiltonian_facts a b c d e h).2.2.2

theorem hamiltonian_potential_le_nine
    {a b c d e : Vertex} (h : Hamiltonian a b c d e) :
    potential [a, b, c, d, e] ≤ 9 :=
  (finite_hamiltonian_facts a b c d e h).1

theorem maximizers_end_marked_and_unaligned
    {a b c d e : Vertex} (h : Hamiltonian a b c d e)
    (hmax : potential [a, b, c, d, e] = 9) :
    marked a = true ∧ marked e = true ∧ ¬ LargestRunAtEnd [a, b, c, d, e] :=
  (finite_hamiltonian_facts a b c d e h).2.1 hmax

theorem aligned_potential_le_five
    {a b c d e : Vertex} (h : Hamiltonian a b c d e)
    (haligned : LargestRunAtEnd [a, b, c, d, e]) :
    potential [a, b, c, d, e] ≤ 5 :=
  (finite_hamiltonian_facts a b c d e h).2.2.1 haligned

theorem maximum_witness :
    Hamiltonian 0 2 3 4 1 ∧
    runSizes [0, 2, 3, 4, 1] = [0, 3, 0] ∧
    potential [0, 2, 3, 4, 1] = 9 := by decide

theorem aligned_witness :
    Hamiltonian 2 3 0 4 1 ∧
    LargestRunAtEnd [2, 3, 0, 4, 1] ∧
    potential [2, 3, 0, 4, 1] = 5 := by decide

end Alignment147

#check Alignment147.connectivity_exactly_three
#check Alignment147.minimum_degree_exactly_three
#check Alignment147.marked_cardinality
#check Alignment147.hamiltonian_potential_le_nine
#check Alignment147.maximizers_end_marked_and_unaligned
#check Alignment147.aligned_potential_le_five
#check Alignment147.maximum_witness
#print axioms Alignment147.connectivity_exactly_three
#print axioms Alignment147.minimum_degree_exactly_three
#print axioms Alignment147.maximizers_end_marked_and_unaligned
#print axioms Alignment147.maximum_witness
