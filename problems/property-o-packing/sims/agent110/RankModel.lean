import Model

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Packing110

abbrev Ranks := Nat → Nat → Nat

def varTable (ss : List (List Nat)) : List Triple :=
  (0,0,0) :: ((List.range ss.length).flatMap fun i =>
    (pairs (support ss i)).map fun (a,b) => (i,a,b))

def tableOK (ss : List (List Nat)) : Prop :=
  ∀ i ∈ List.range ss.length, ∀ p ∈ pairs (support ss i),
    (varTable ss)[varPair ss i p]? = some (i,p.1,p.2)

def rankVal (ss : List (List Nat)) (r : Ranks) : Val := fun n =>
  match (varTable ss)[n]? with
  | some (i,a,b) => decide (r i a < r i b)
  | none => false

theorem memPairs (xs : List Nat) (a b : Nat) : (a,b) ∈ pairs xs ↔ a ∈ xs ∧ b ∈ xs ∧ a < b := by
  simp [pairs, List.mem_flatMap, List.mem_map, List.mem_filter, and_assoc, and_left_comm, and_comm]

theorem memTriples (xs : List Nat) (a b c : Nat) :
    (a,b,c) ∈ triples xs ↔ a ∈ xs ∧ b ∈ xs ∧ c ∈ xs ∧ a < b ∧ b < c := by
  simp [triples, List.mem_flatMap, List.mem_map, List.mem_filter, memPairs,
    and_assoc, and_left_comm, and_comm]

theorem rankValAt (ss : List (List Nat)) (r : Ranks) (h : tableOK ss)
    (i a b : Nat) (hi : i ∈ List.range ss.length) (hp : (a,b) ∈ pairs (support ss i)) :
    rankVal ss r (var ss i a b) = decide (r i a < r i b) := by
  have ht := h i hi (a,b) hp
  unfold varPair at ht
  simp [rankVal,ht]

/-- Ranks for each support, with pairwise reversed strict comparisons on shared
vertices. Actual oriented edges give such ranks by their positions. We need
not require injectivity, since we prove impossibility even for these relaxed ranks. -/
def literalPacking (ss : List (List Nat)) (r : Ranks) : Prop :=
  ∀ i ∈ List.range ss.length, ∀ j ∈ List.range ss.length, i < j →
    ∃ a b : Nat, a < b ∧ a ∈ support ss i ∧ b ∈ support ss i ∧
      a ∈ support ss j ∧ b ∈ support ss j ∧
      ((r i a < r i b ∧ r j b < r j a) ∨ (r i b < r i a ∧ r j a < r j b))

theorem literalValid (ss : List (List Nat)) (r : Ranks)
    (ht : tableOK ss) (h : literalPacking ss r) : valid ss (rankVal ss r) := by
  constructor
  · intro t hmem
    unfold cycVars at hmem
    obtain ⟨i,hi,ht'⟩ := List.mem_flatMap.mp hmem
    obtain ⟨⟨a,b,c⟩,hm,rfl⟩ := List.mem_map.mp ht'
    obtain ⟨ha,hb,hc,hab,hbc⟩ := (memTriples _ _ _ _).mp hm
    have hac : a < c := Nat.lt_trans hab hbc
    have h1 := rankValAt ss r ht i a b hi ((memPairs _ _ _).mpr ⟨ha,hb,hab⟩)
    have h2 := rankValAt ss r ht i b c hi ((memPairs _ _ _).mpr ⟨hb,hc,hbc⟩)
    have h3 := rankValAt ss r ht i a c hi ((memPairs _ _ _).mpr ⟨ha,hc,hac⟩)
    simp only [h1,h2,h3,decide_eq_true_eq,decide_eq_false_iff_not]
    constructor <;> omega
  · intro ps hm
    obtain ⟨⟨i,j⟩,hm',rfl⟩ := List.mem_map.mp hm
    obtain ⟨hi,hj,hij⟩ := (memPairs _ _ _).mp hm'
    obtain ⟨a,b,hab,hai,hbi,haj,hbj,hrev⟩ := h i hi j hj hij
    refine ⟨(var ss i a b,var ss j a b),?_,?_⟩
    · apply List.mem_map.mpr
      refine ⟨(a,b),?_,rfl⟩
      apply (memPairs _ _ _).mpr
      simp [hai,hbi,haj,hbj,hab]
    · skip
      rw [rankValAt ss r ht i a b hi ((memPairs _ _ _).mpr ⟨hai,hbi,hab⟩),
        rankValAt ss r ht j a b hj ((memPairs _ _ _).mpr ⟨haj,hbj,hab⟩)]
      rcases hrev with ⟨ha,hb⟩ | ⟨ha,hb⟩
      · have hb' : ¬r j a < r j b := by omega
        simp [ha,hb']
      · have ha' : ¬r i a < r i b := by omega
        simp [ha',hb]

theorem adjacentTableOK : tableOK (supports [(0,1),(0,2)]) := by
  unfold tableOK
  decide +kernel

theorem disjointTableOK : tableOK (supports [(0,1),(2,3)]) := by
  unfold tableOK
  decide +kernel

theorem adjacentRankImpossible (r : Ranks) : ¬ literalPacking (supports [(0,1),(0,2)]) r := by
  intro h; exact adjacentImpossible _ (literalValid _ _ adjacentTableOK h)

theorem disjointRankImpossible (r : Ranks) : ¬ literalPacking (supports [(0,1),(2,3)]) r := by
  intro h; exact disjointImpossible _ (literalValid _ _ disjointTableOK h)

#print axioms adjacentTableOK
#print axioms disjointTableOK
#print axioms adjacentRankImpossible
#print axioms disjointRankImpossible
end Packing110
