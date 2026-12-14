import Std

/-!
# Agent147: the scalar 73-factor combination

This file proves an arithmetic implication over the integers.  It does not
formalize graphs, and it does not assert or axiomatize a graph-theoretic input.

For the mixed longest-path/longest-cycle application, k and t are natural
numbers embedded in Int.  The external two-thirds inequality supplies
`twoThirds` when t < k (so all natural subtractions are exact).  Three external
fixed-path lemmas supply `largeInput` at its explicitly stated thresholds.
Those graph dependencies and their immutable source are recorded separately
in seventy_three_draft.md.  No first-publication claim is made here.

The proof uses ring normalization only for displayed polynomial identities.
All sign arguments are explicit products of nonnegative integers; omega then
checks linear combinations of those identities and inequalities.
-/

namespace SeventyThree147

/-- The small-t branch, including every integer t from 1 through 356. -/
theorem small_case
    (t r : Int)
    (ht : 1 ≤ t)
    (htop : t ≤ 356)
    (hr : 72 * t + 1 ≤ r)
    (hTwo : r * r ≤ (t + 1) * (5 * r + 4 * t * (t - 1))) : False := by
  have ht0 : 0 ≤ t := by omega
  have htm1 : 0 ≤ t - 1 := by omega
  have hgap : 0 ≤ 356 - t := by omega
  have hr0 : 0 ≤ r - (72 * t + 1) := by omega
  have hr1 : 0 ≤ r + (72 * t + 1) - 5 * (t + 1) := by omega
  have hq : 0 ≤ t * t := Int.mul_nonneg ht0 ht0
  have hfirst : 0 ≤ t * (t - 1) := Int.mul_nonneg ht0 htm1
  have hsecond : 0 ≤ (356 - t) * (t * t) := Int.mul_nonneg hgap hq
  have hthird :
      0 ≤ (r - (72 * t + 1)) * (r + (72 * t + 1) - 5 * (t + 1)) :=
    Int.mul_nonneg hr0 hr1
  have hid :
      r * r - (t + 1) * (5 * r + 4 * t * (t - 1)) =
        3179 * t + 3400 * (t * (t - 1)) +
          4 * ((356 - t) * (t * t)) + 4 * (t - 1) +
          (r - (72 * t + 1)) * (r + (72 * t + 1) - 5 * (t + 1)) := by
    grind
  omega

/-- The polynomial defect forced nonpositive by the structural inequalities. -/
def largeDefect (t k : Int) : Int :=
  k * k - (72 * t + 57) * k - 60 * t * t - 552 * t - 502

/-- The large-t branch preserves both the circuit +4 and the path-order +1. -/
theorem large_case
    (t k d p : Int)
    (ht : 357 ≤ t)
    (hk : 73 * t + 1 ≤ k)
    (hd : k + 4 ≤ 3 * d)
    (hc : (d + 4) * (k - 1) ≤ 2 * p)
    (hp : p + 1 ≤ (t + 1) * (36 * d + 10 * t + 34)) : False := by
  have ha : 0 ≤ k - 72 * t - 73 := by omega
  have hd0 : 0 ≤ 3 * d - (k + 4) := by omega
  have hmul :
      0 ≤ (k - 72 * t - 73) * (3 * d - (k + 4)) :=
    Int.mul_nonneg ha hd0
  have hbudgetId :
      (d + 4) * (k - 1) - 2 * ((t + 1) * (36 * d + 10 * t + 34)) + 2 =
        (k - 72 * t - 73) * d - (20 * t * t + 88 * t + 70 - 4 * k) := by
    grind
  have hbudget :
      (k - 72 * t - 73) * d ≤ 20 * t * t + 88 * t + 70 - 4 * k := by
    omega
  have hdefectId :
      largeDefect t k =
        3 * ((k - 72 * t - 73) * d - (20 * t * t + 88 * t + 70 - 4 * k)) -
          (k - 72 * t - 73) * (3 * d - (k + 4)) := by
    unfold largeDefect
    grind
  have hnonpos : largeDefect t k ≤ 0 := by omega
  have hu : 0 ≤ t - 357 := by omega
  have hh : 0 ≤ k - (73 * t + 1) := by omega
  have hhfactor : 0 ≤ 74 * t - 55 + (k - (73 * t + 1)) := by omega
  have husq : 0 ≤ (t - 357) * (t - 357) := Int.mul_nonneg hu hu
  have hhprod :
      0 ≤ (k - (73 * t + 1)) * (74 * t - 55 + (k - (73 * t + 1))) :=
    Int.mul_nonneg hh hhfactor
  have hpositiveId :
      largeDefect t k =
        13 * ((t - 357) * (t - 357)) + 4643 * (t - 357) + 156 +
          (k - (73 * t + 1)) * (74 * t - 55 + (k - (73 * t + 1))) := by
    unfold largeDefect
    grind
  omega

/--
Exact scalar composition theorem.  Its hypotheses are numerical implications,
not an unproved assertion about graphs.  The guard t < k in `twoThirds` is
intentional: it is the range where the external natural subtraction k-t agrees
with the integer subtraction used here.  The hypothesis 1 <= t similarly makes
the external subtraction t-1 exact.
-/
theorem seventyThree_from_numerical_inputs
    (k t : Int)
    (ht : 1 ≤ t)
    (twoThirds : t < k →
      (k - t) * (k - t) ≤ (t + 1) * (5 * (k - t) + 4 * t * (t - 1)))
    (largeInput :
      64 * (t + 1) ≤ k → 2 * t + 5 < k →
      ∃ d p : Int,
        k + 4 ≤ 3 * d ∧
        (d + 4) * (k - 1) ≤ 2 * p ∧
        p + 1 ≤ (t + 1) * (36 * d + 10 * t + 34)) :
    k ≤ 73 * t := by
  by_cases hbound : k ≤ 73 * t
  · exact hbound
  · have hk : 73 * t + 1 ≤ k := by omega
    have htk : t < k := by omega
    by_cases hsmall : t ≤ 356
    · have hr : 72 * t + 1 ≤ k - t := by omega
      exact False.elim (small_case t (k - t) ht hsmall hr (twoThirds htk))
    · have htlarge : 357 ≤ t := by omega
      have h64 : 64 * (t + 1) ≤ k := by omega
      have h2 : 2 * t + 5 < k := by omega
      obtain ⟨d, p, hd, hc, hp⟩ := largeInput h64 h2
      exact False.elim (large_case t k d p htlarge hk hd hc hp)

end SeventyThree147

#check SeventyThree147.small_case
#check SeventyThree147.large_case
#check SeventyThree147.seventyThree_from_numerical_inputs
#print axioms SeventyThree147.small_case
#print axioms SeventyThree147.large_case
#print axioms SeventyThree147.seventyThree_from_numerical_inputs

/-!
# A concrete finite-graph statement, with explicit external hypotheses

This section does not claim that the external graph lemmas have been ported
or replayed.  `ExternalGraphInputs` is a hypothesis, never an axiom declaration.
The definitions below express the original graph problem independently of
Mathlib, with globally maximal paths and cycles, and with an exact vertex
intersection.  The last theorem derives the conditional graph bound from the
already proved scalar implication.
-/

namespace GraphModel147

/-- A finite undirected graph without loops; vertices are exactly Fin n. -/
structure FiniteSimpleGraph (n : Nat) where
  edge : Fin n → Fin n → Prop
  symmetric : ∀ u v, edge u v → edge v u
  loopless : ∀ u, ¬ edge u u

/-- Consecutive entries are joined by graph edges. -/
def follows {n : Nat} (G : FiniteSimpleGraph n) : List (Fin n) → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => G.edge a b ∧ follows G (b :: rest)

/-- A simple path is represented by its nonempty list of distinct vertices. -/
def IsPath {n : Nat} (G : FiniteSimpleGraph n) (P : List (Fin n)) : Prop :=
  P ≠ [] ∧ P.Nodup ∧ follows G P

/-- The closing edge is included here, without repeating a vertex in C. -/
def closes {n : Nat} (G : FiniteSimpleGraph n) : List (Fin n) → Prop
  | [] => False
  | a :: rest => follows G ((a :: rest) ++ [a])

/-- A simple cycle has at least three distinct vertices, including its closing edge. -/
def IsCycle {n : Nat} (G : FiniteSimpleGraph n) (C : List (Fin n)) : Prop :=
  3 ≤ C.length ∧ C.Nodup ∧ closes G C

/-- Maximality ranges over all simple paths, with no fixed endpoint restriction. -/
def GloballyLongestPath {n : Nat} (G : FiniteSimpleGraph n)
    (P : List (Fin n)) : Prop :=
  IsPath G P ∧ ∀ Q : List (Fin n), IsPath G Q → Q.length ≤ P.length

/-- Maximality ranges over all simple cycles and all choices of their first vertex. -/
def GloballyLongestCycle {n : Nat} (G : FiniteSimpleGraph n)
    (C : List (Fin n)) : Prop :=
  IsCycle G C ∧ ∀ D : List (Fin n), IsCycle G D → D.length ≤ C.length

/-- Connectivity after deleting the distinct vertices in removed. -/
def ConnectedAfterDeleting {n : Nat} (G : FiniteSimpleGraph n)
    (removed : List (Fin n)) : Prop :=
  ∀ u v : Fin n, u ∉ removed → v ∉ removed →
    ∃ Q : List (Fin n),
      IsPath G Q ∧ Q.head? = some u ∧ Q.getLast? = some v ∧
        ∀ x ∈ Q, x ∉ removed

/-- The usual vertex-connectivity convention: k<n and every smaller deletion is connected. -/
def KConnected {n : Nat} (G : FiniteSimpleGraph n) (k : Nat) : Prop :=
  k < n ∧ ∀ removed : List (Fin n),
    removed.Nodup → removed.length < k → ConnectedAfterDeleting G removed

/-- Because P is a path, filtering its vertex list counts each common vertex once. -/
def intersectionSize {n : Nat} (P C : List (Fin n)) : Nat :=
  (P.filter (fun v => decide (v ∈ C))).length

/-- One instance of Zhan's original mixed longest-path/longest-cycle setting. -/
structure MixedInstance where
  n : Nat
  graph : FiniteSimpleGraph n
  k : Nat
  k_ge_two : 2 ≤ k
  connected : KConnected graph k
  path : List (Fin n)
  cycle : List (Fin n)
  path_longest : GloballyLongestPath graph path
  cycle_longest : GloballyLongestCycle graph cycle

def MixedInstance.intersection (I : MixedInstance) : Nat :=
  intersectionSize I.path I.cycle

/-- The original coefficient-one conjecture, stated but not asserted or proved. -/
def OriginalConjecture : Prop :=
  ∀ I : MixedInstance, I.k ≤ I.intersection

/--
The precise remaining graph-to-arithmetic inputs.  Each field quantifies over
the concrete graph instances above.  There is no global inhabitant of this
structure in this file: a user of the conditional theorem must supply one.

`nonempty` corresponds to OP3440.not_empty after the support-size lemmas.
`twoThirds` corresponds to op3440_fixed_path_cycle_two_thirds after coercion.
`largeInput` corresponds to fixed_circuit, large_round, and length_budget after
opening the cycle and retaining the exact +4 in the circuit-floor estimate.
-/
structure ExternalGraphInputs : Prop where
  nonempty : ∀ I : MixedInstance, 1 ≤ I.intersection
  twoThirds : ∀ I : MixedInstance,
    let k : Int := I.k
    let t : Int := I.intersection
    t < k →
      (k - t) * (k - t) ≤ (t + 1) * (5 * (k - t) + 4 * t * (t - 1))
  largeInput : ∀ I : MixedInstance,
    let k : Int := I.k
    let t : Int := I.intersection
    64 * (t + 1) ≤ k → 2 * t + 5 < k →
      ∃ d p : Int,
        k + 4 ≤ 3 * d ∧
        (d + 4) * (k - 1) ≤ 2 * p ∧
        p + 1 ≤ (t + 1) * (36 * d + 10 * t + 34)

/--
A conditional graph-level wrapper.  It proves the scalar implication for the
faithfully stated graph problem, with ExternalGraphInputs as an explicit
unproved hypothesis.  It does not prove OriginalConjecture.
-/
theorem conditional_mixed_bound
    (external : ExternalGraphInputs) (I : MixedInstance) :
    I.k ≤ 73 * I.intersection := by
  have htNat : 1 ≤ I.intersection := external.nonempty I
  have htInt : (1 : Int) ≤ (I.intersection : Int) := by omega
  have h := SeventyThree147.seventyThree_from_numerical_inputs
    (I.k : Int) (I.intersection : Int) htInt
    (external.twoThirds I) (external.largeInput I)
  omega

/-- A prefix of a consecutive-edge list is still a consecutive-edge list. -/
theorem follows_prefix {n : Nat} (G : FiniteSimpleGraph n)
    (P Q : List (Fin n)) (h : follows G (P ++ Q)) : follows G P := by
  induction P with
  | nil => trivial
  | cons a rest ih =>
      cases rest with
      | nil => trivial
      | cons b tail =>
          exact ⟨h.1, ih h.2⟩

/-- Opening a literal simple cycle retains exactly its vertex list. -/
theorem cycle_is_path {n : Nat} (G : FiniteSimpleGraph n)
    (C : List (Fin n)) (h : IsCycle G C) : IsPath G C := by
  rcases h with ⟨hlen, hnodup, hclose⟩
  cases C with
  | nil => simp at hlen
  | cons a rest =>
      exact ⟨List.cons_ne_nil a rest, hnodup,
        follows_prefix G (a :: rest) [a] hclose⟩

/-- Cycle edge count is at most detour edge count plus one, in vertex-list form. -/
theorem cycle_order_le_longest_path_order {n : Nat} (G : FiniteSimpleGraph n)
    (P C : List (Fin n)) (hP : GloballyLongestPath G P)
    (hC : IsCycle G C) : C.length ≤ P.length :=
  hP.2 C (cycle_is_path G C hC)

/-- Any neighbor of the first vertex of a globally longest path lies on that path. -/
theorem endpoint_neighbor_mem {n : Nat} (G : FiniteSimpleGraph n)
    (a x : Fin n) (rest : List (Fin n))
    (hP : GloballyLongestPath G (a :: rest))
    (hax : G.edge a x) : x ∈ a :: rest := by
  classical
  by_cases hx : x ∈ a :: rest
  · exact hx
  · have hnew : IsPath G (x :: a :: rest) := by
      refine ⟨List.cons_ne_nil x (a :: rest), ?_, ?_⟩
      · exact List.nodup_cons.mpr ⟨hx, hP.1.2.1⟩
      · exact ⟨G.symmetric a x hax, hP.1.2.2⟩
    have hlen := hP.2 (x :: a :: rest) hnew
    simp only [List.length_cons] at hlen
    omega

end GraphModel147

#check GraphModel147.OriginalConjecture
#check GraphModel147.ExternalGraphInputs
#check GraphModel147.conditional_mixed_bound
#print axioms GraphModel147.conditional_mixed_bound
