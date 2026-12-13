import MatchingCounterexample141

namespace CaroTuza32
open CaroTuza141

/-- Independent literal specification of sorted distinct part sizes. -/
def Valid (k n lo : Nat) (p : List Nat) : Prop :=
  p.length = k ∧ p.sum = n ∧ p.Pairwise (· < ·) ∧ ∀ a ∈ p, lo ≤ a

/-- The author's enumerator is complete for all k, n and lower bounds. -/
theorem parts_complete (p : List Nat) (k n lo : Nat)
    (h : Valid k n lo p) : p ∈ parts k n lo := by
  induction p generalizing k n lo with
  | nil =>
    rcases h with ⟨hl, hs, _, _⟩
    have hk : k = 0 := by simpa using hl.symm
    have hn : n = 0 := by simpa using hs.symm
    subst k; subst n
    simp [parts]
  | cons a p ih =>
    rcases h with ⟨hl, hs, hp, ha⟩
    cases k with
    | zero => simp at hl
    | succ k =>
      have hl' : p.length = k := by simpa using hl
      have hs' : p.sum = n - a := by simp at hs; omega
      have han : a ≤ n := by simp at hs; omega
      have halo : lo ≤ a := ha a (by simp)
      rw [List.pairwise_cons] at hp
      have hnext : ∀ b ∈ p, a + 1 ≤ b := by
        intro b hb
        have hab := hp.1 b hb
        omega
      have hmem := ih k (n-a) (a+1) ⟨hl',hs',hp.2,hnext⟩
      simp only [parts,List.mem_flatMap]
      refine ⟨a, List.mem_range.mpr (by omega), ?_⟩
      simp only [halo, ite_true, List.mem_map]
      exact ⟨p,hmem,rfl⟩

/-- Soundness of the author's enumerator, independent of min? evaluation. -/
theorem parts_sound (k n lo : Nat) (p : List Nat)
    (h : p ∈ parts k n lo) : Valid k n lo p := by
  induction k generalizing n lo p with
  | zero =>
    by_cases hn : n = 0
    · subst n
      simp [parts] at h
      subst p
      simp [Valid]
    · simp [parts,hn] at h
  | succ k ih =>
    simp only [parts,List.mem_flatMap] at h
    rcases h with ⟨a,ha,hm⟩
    have han := List.mem_range.mp ha
    by_cases hlo : lo ≤ a
    · simp only [hlo,ite_true,List.mem_map] at hm
      rcases hm with ⟨q,hq,rfl⟩
      rcases ih (n-a) (a+1) q hq with ⟨hl,hs,hpair,hlo'⟩
      refine ⟨by simp [hl], ?_, ?_, ?_⟩
      · simp only [List.sum_cons,hs]; omega
      · rw [List.pairwise_cons]
        exact ⟨fun b hb => by have h := hlo' b hb; omega,hpair⟩
      · intro b hb
        rcases List.mem_cons.mp hb with rfl | hb
        · exact hlo
        · have h := hlo' b hb; omega
    · simp [hlo] at hm

theorem parts_exact (p : List Nat) (k n lo : Nat) :
    p ∈ parts k n lo ↔ Valid k n lo p :=
  ⟨parts_sound k n lo p, parts_complete p k n lo⟩

/-- Universal benchmark; not just a claim about a computational list. -/
theorem all_distinct_six_parts (p : List Nat) (h : Valid 6 24 1 p) :
    50 ≤ missing p := by
  have hm := parts_complete p 6 24 1 h
  exact (List.min?_eq_some_iff.mp finite_partition_min).2 _
    (List.mem_map.mpr ⟨p,hm,rfl⟩)

theorem benchmark_attained :
    ∃ p : List Nat, Valid 6 24 1 p ∧ missing p = 50 := by
  refine ⟨[1,2,3,5,6,7], ?_, by decide⟩
  apply parts_sound
  decide

/-- Exact source-level finite inequality against every sorted six-part benchmark.
    Paths are covered by the stronger unrestricted weakly monotone walk bound. -/
theorem literal_counterexample :
    (∀ v : V, edge v v = false) ∧
    (∀ v w : V, edge v w = edge w v) ∧
    (∀ up xs, Mono up xs → xs.length ≤ 6) ∧
    edgeCount = 227 ∧
    (∀ p : List Nat, Valid 6 24 1 p → 24*23/2 - missing p < edgeCount) := by
  refine ⟨simple_symmetric.1,simple_symmetric.2,monotone_walk_le_six,edgeCount_eq,?_⟩
  intro p hp
  have h := all_distinct_six_parts p hp
  rw [edgeCount_eq]
  omega

#print axioms parts_complete
#print axioms parts_sound
#print axioms parts_exact
#print axioms all_distinct_six_parts
#print axioms benchmark_attained
#print axioms literal_counterexample
end CaroTuza32
