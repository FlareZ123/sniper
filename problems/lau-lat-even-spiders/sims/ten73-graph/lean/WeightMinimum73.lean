import GraphBridge73

namespace SpiderGraph73
open SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Exactly `n` distinct weights of a proper total labeling of the source graph.
The list is a finite presentation of the image of the vertex-weight function:
nodup, complete coverage, and occurrence of every listed value are required. -/
def ExactWeightCount (k h : Nat) (rs : List (List Nat)) (n : Nat) : Prop :=
  TotalLabeling k h rs ∧
  ∃ colors : List Nat, colors.length = n ∧ colors.Nodup ∧
    (∀ v, Valid k v → weight h rs v ∈ colors) ∧
    (∀ c ∈ colors, ∃ v, Valid k v ∧ weight h rs v = c) ∧
    (∀ u v, Adjacent k u v → weight h rs u ≠ weight h rs v)

def HasWeightCount (k n : Nat) : Prop := ∃ h rs, ExactWeightCount k h rs n

/-- The minimum over all proper total labelings, expressed without choosing
a minimizer nonconstructively or assuming an upper bound. -/
def IsChromaticNumber (k n : Nat) : Prop :=
  HasWeightCount k n ∧ ∀ m, HasWeightCount k m → n ≤ m

theorem graph_two_iff_exact_weight_count_two (k h : Nat) (rs : List (List Nat)) :
    GraphTwo k h rs ↔ ExactWeightCount k h rs 2 := by
  constructor
  · rintro ⟨ht, A, B, hne, hcover, hA, hB, hproper⟩
    refine ⟨ht, [A,B], rfl, ?_, ?_, ?_, hproper⟩
    · simp [hne]
    · intro v hv
      rcases hcover v hv with ha | hb
      · simp [ha]
      · simp [hb]
    · intro c hc
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
      rcases hc with rfl | rfl
      · exact hA
      · exact hB
  · rintro ⟨ht, colors, hlen, hnodup, hcover, hoccur, hproper⟩
    cases colors with
    | nil => simp at hlen
    | cons A colors =>
      cases colors with
      | nil => simp at hlen
      | cons B colors =>
        have hnil : colors = [] := List.length_eq_zero_iff.mp (by
          simp only [List.length_cons] at hlen
          omega)
        subst colors
        have hne : A ≠ B := by simpa using hnodup
        refine ⟨ht, A, B, hne, ?_, hoccur A (by simp), hoccur B (by simp), hproper⟩
        intro v hv
        simpa using hcover v hv

theorem two_le_exact_weight_count {k h n : Nat} {rs : List (List Nat)}
    (hk : 0 < k) (hc : ExactWeightCount k h rs n) : 2 ≤ n := by
  obtain ⟨_, colors, hlen, _, hcover, _, hproper⟩ := hc
  have hhub := hcover .hub True.intro
  have hroot := hcover (.leg 0 0) ⟨hk, by decide⟩
  have hne := hproper .hub (.leg 0 0) (Adjacent.root hk)
  cases colors with
  | nil => simp at hhub
  | cons A colors =>
    cases colors with
    | nil =>
      have ha : weight h rs .hub = A := by simpa using hhub
      have hb : weight h rs (.leg 0 0) = A := by simpa using hroot
      exact False.elim (hne (ha.trans hb.symm))
    | cons B colors =>
      simp only [List.length_cons] at hlen
      omega

theorem two_le_weight_count {k n : Nat} (hk : 0 < k)
    (hc : HasWeightCount k n) : 2 ≤ n := by
  obtain ⟨h, rs, hc⟩ := hc
  exact two_le_exact_weight_count hk hc

theorem has_weight_count_two_iff_graph_two (k : Nat) :
    HasWeightCount k 2 ↔ ∃ h rs, GraphTwo k h rs := by
  constructor
  · rintro ⟨h, rs, hc⟩
    exact ⟨h, rs, (graph_two_iff_exact_weight_count_two k h rs).mpr hc⟩
  · rintro ⟨h, rs, hc⟩
    exact ⟨h, rs, (graph_two_iff_exact_weight_count_two k h rs).mp hc⟩

theorem exact_source_two_weight_count (k : Nat) (hk : 3 ≤ k) :
    HasWeightCount k 2 ↔ k ≤ 69 := by
  exact (has_weight_count_two_iff_graph_two k).trans (source_graph_exact_two10 k hk)

theorem chromatic_two_small (k : Nat) (hk : 3 ≤ k) (hsmall : k ≤ 69) :
    IsChromaticNumber k 2 := by
  refine ⟨(exact_source_two_weight_count k hk).mpr hsmall, ?_⟩
  intro m hm
  exact two_le_weight_count (by omega) hm

theorem chromatic_three_large (k : Nat) (hk : 70 ≤ k)
    (hthree : HasWeightCount k 3) : IsChromaticNumber k 3 := by
  refine ⟨hthree, ?_⟩
  intro m hm
  have htwo : 2 ≤ m := two_le_weight_count (by omega) hm
  by_cases he : m = 2
  · subst m
    have hsmall := (exact_source_two_weight_count k (by omega)).mp hm
    omega
  · omega

theorem source_chromatic_classification_of_upper (k : Nat) (hk : 3 ≤ k)
    (hthree : HasWeightCount k 3) :
    IsChromaticNumber k (if k ≤ 69 then 2 else 3) := by
  by_cases hsmall : k ≤ 69
  · simp only [hsmall, ite_true]
    exact chromatic_two_small k hk hsmall
  · simp only [hsmall, ite_false]
    exact chromatic_three_large k (by omega) hthree

#print axioms graph_two_iff_exact_weight_count_two
#print axioms two_le_weight_count
#print axioms exact_source_two_weight_count
#print axioms source_chromatic_classification_of_upper
end SpiderGraph73
