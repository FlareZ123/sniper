import Std

namespace PlanarCut47
abbrev V := Fin 10
def vertices : List V := List.finRange 10
-- Literal 24 edges, independent edge-list representation.
def edges : List (V × V) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(0,7),
   (0,2),(2,5),(2,7),(3,5),(5,7),
   (0,8),(1,8),(2,8),(3,8),(4,8),(0,9),(4,9),(5,9),(6,9),(7,9),(8,9)]
def literalAdj (u v : V) : Bool := edges.contains (u,v) || edges.contains (v,u)
def masks : Array Nat := #[902,261,427,308,808,732,672,613,543,497]
def adj (u v : V) : Bool := (masks[u.val]!).testBit v.val
-- The masks are only an optimization: kernel check against the actual edge list.
theorem adj_literal : ∀ u v : V, adj u v = literalAdj u v := by decide
theorem adj_symm : ∀ u v : V, adj u v = adj v u := by decide
theorem adj_irrefl : ∀ u : V, adj u u = false := by decide

def subs {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::l => subs l ++ (subs l).map (a::·)
theorem filter_mem_subs {α : Type} (p : α → Bool) (l : List α) :
    l.filter p ∈ subs l := by
  induction l with
  | nil => simp [subs]
  | cons a l ih =>
    simp only [subs, List.filter_cons, List.mem_append, List.mem_map]
    split
    · exact Or.inr ⟨l.filter p, ih, rfl⟩
    · exact Or.inl ih

-- A forest word is in reverse insertion order. Each vertex has a parent in
-- the tail or at the root. This is not a two-step neighborhood expansion.
def forestWord (r : V) : List V → Bool
  | [] => true
  | v::l => (r::l).any (fun u => adj u v) && forestWord r l

def grow (r : V) (t : List V) : Nat → List V → List V
  | 0, l => l
  | n+1, l =>
    match t.find? (fun v => !(r::l).contains v && (r::l).any (fun u => adj u v)) with
    | none => l
    | some v => grow r t n (v::l)

def validWord (t : List V) (r : V) (l : List V) : Bool :=
  decide (t.length - 2 ≤ (r::l).length) && decide (r::l).Nodup &&
  (r::l).all (fun v => t.contains v) && forestWord r l

def goodResidual (t : List V) : Bool :=
  decide (t.length < 6) || t.any (fun r => validWord t r (grow r t 10 []))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
-- Every one of the 386 residual subsets of size at least 6 has a certified
-- tree of at least m-2 vertices. Other subsets are explicitly ignored.
theorem all_residual_words : (subs vertices).all goodResidual = true := by decide

inductive Reach (keep : V → Prop) (r : V) : V → Prop
  | base : keep r → Reach keep r r
  | step {u v : V} : Reach keep r u → keep v → adj u v = true → Reach keep r v

theorem forestWord_sound (keep : V → Prop) (r : V) (l : List V)
    (hk : ∀ v ∈ r::l, keep v) (hw : forestWord r l = true) :
    ∀ v ∈ r::l, Reach keep r v := by
  induction l with
  | nil =>
    intro v hv
    have e : v = r := by simpa using hv
    subst v
    exact .base (hk r (by simp))
  | cons a l ih =>
    simp only [forestWord, Bool.and_eq_true] at hw
    have hk' : ∀ v ∈ r::l, keep v := by
      intro v hv
      exact hk v (by simp only [List.mem_cons] at hv ⊢; exact hv.elim Or.inl (fun h => Or.inr (Or.inr h)))
    have hp := ih hk' hw.2
    obtain ⟨u, hu, he⟩ := List.any_eq_true.mp hw.1
    have hra : Reach keep r a := .step (hp u hu) (hk a (by simp)) he
    intro v hv
    simp only [List.mem_cons] at hv
    rcases hv with e | e | hv
    · subst v; exact hp r (by simp)
    · subst v; exact hra
    · exact hp v (by simp [hv])

noncomputable def members (p : V → Prop) : List V := by
  classical
  exact vertices.filter (fun v => decide (p v))
noncomputable def card (p : V → Prop) : Nat := (members p).length

theorem mem_members (p : V → Prop) (v : V) : v ∈ members p ↔ p v := by
  classical
  simp [members, vertices]
theorem members_in_subs (p : V → Prop) : members p ∈ subs vertices := by
  classical
  exact filter_mem_subs _ vertices

theorem card_le_ten (p : V → Prop) : card p ≤ 10 := by
  classical
  exact List.length_filter_le _ vertices

theorem residual_component_lower (keep : V → Prop) (h : 6 ≤ card keep) :
    ∃ r : V, keep r ∧ card (Reach keep r) ≥ card keep - 2 := by
  classical
  let t := members keep
  have ht : t ∈ subs vertices := members_in_subs keep
  have hg := List.all_eq_true.mp all_residual_words t ht
  have hm : ¬t.length < 6 := by exact Nat.not_lt.mpr h
  simp only [goodResidual, decide_eq_false_iff_not.mpr hm, Bool.false_or] at hg
  obtain ⟨r, hr, hw⟩ := List.any_eq_true.mp hg
  let l := grow r t 10 []
  change validWord t r l = true at hw
  simp only [validWord, Bool.and_eq_true, decide_eq_true_eq] at hw
  obtain ⟨⟨⟨hlen, hnd⟩, hmem⟩, hf⟩ := hw
  have hk : ∀ v ∈ r::l, keep v := by
    intro v hv
    exact (mem_members keep v).mp (List.contains_iff_mem.mp (List.all_eq_true.mp hmem v hv))
  have hs : r::l ⊆ members (Reach keep r) := by
    intro v hv
    exact (mem_members _ _).mpr (forestWord_sound keep r l hk hf v hv)
  have hcard := List.Nodup.length_le_of_subset hnd hs
  exact ⟨r, hk r (by simp), Nat.le_trans hlen hcard⟩

theorem filter_complement_sum (l : List V) (p : V → Bool) :
    (l.filter p).length + (l.filter (fun v => !p v)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : p a <;> simp only [List.filter_cons, h, Bool.not_true, Bool.not_false,
      ite_true, Bool.false_eq_true, ite_false, List.length_cons] <;> omega

theorem card_not_sum (p : V → Prop) : card p + card (fun v => ¬p v) = 10 := by
  classical
  let b : V → Bool := fun v => @decide (p v) (Classical.propDecidable _)
  have heq : members (fun v => ¬p v) = vertices.filter (fun v => !b v) := by
    unfold members
    apply List.filter_congr
    intro v _
    by_cases h : p v
    · have h1 : b v = true := decide_eq_true h
      have h2 : @decide (¬p v) (Classical.propDecidable _) = false := (@decide_eq_false_iff_not (¬p v) (Classical.propDecidable _)).mpr (fun hn => hn h)
      simp only [h1, h2, Bool.not_true]
    · have h1 : b v = false := decide_eq_false_iff_not.mpr h
      have h2 : @decide (¬p v) (Classical.propDecidable _) = true := @decide_eq_true (¬p v) (Classical.propDecidable _) h
      simp only [h1, h2, Bool.not_false]
  unfold card
  rw [heq]
  change (vertices.filter b).length + (vertices.filter (fun v => !b v)).length = 10
  exact filter_complement_sum vertices b

-- Source-faithful convention: every surviving component at most ceil(m/2).
def WellSplit (deleted : V → Prop) : Prop :=
  ∀ r : V, ¬deleted r → card (Reach (fun v => ¬deleted v) r) ≤
    (card (fun v => ¬deleted v) + 1) / 2

theorem no_small_split (deleted : V → Prop) (h : card deleted ≤ 4) :
    ¬WellSplit deleted := by
  intro hs
  have hc := card_not_sum deleted
  have hm : 6 ≤ card (fun v => ¬deleted v) := by omega
  obtain ⟨r, hr, hl⟩ := residual_component_lower _ hm
  have hu := hs r hr
  omega

-- Exact size-five cut: two sides of sizes two and three.
abbrev cut (v : V) : Prop := v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 5 ∨ v = 9
abbrev sideA (v : V) : Prop := v = 6 ∨ v = 7
abbrev sideB (v : V) : Prop := v = 3 ∨ v = 4 ∨ v = 8

theorem split_partition : ∀ v : V, ¬cut v ↔ sideA v ∨ sideB v := by decide
theorem sides_no_edge : ∀ u v : V, sideA u → sideB v → adj u v = false := by decide
theorem sides_disjoint : ∀ v : V, ¬(sideA v ∧ sideB v) := by decide

theorem reach_confined (p q : V → Prop)
    (hpart : ∀ v, p v → q v ∨ sideB v)
    (hno : ∀ u v, q u → sideB v → adj u v = false)
    {r v : V} (hr : q r) (h : Reach p r v) : q v := by
  induction h with
  | base => exact hr
  | @step u v hu hv he ih =>
    rcases hpart v hv with hq | hb
    · exact hq
    · rw [hno u v ih hb] at he; contradiction

theorem reach_confined_B {r v : V} (hr : sideB r) (h : Reach (fun x => ¬cut x) r v) : sideB v := by
  induction h with
  | base => exact hr
  | @step u v hu hv he ih =>
    rcases (split_partition v).mp hv with ha | hb
    · have h' := sides_no_edge v u ha ih
      rw [adj_symm] at h'; rw [h'] at he; contradiction
    · exact hb

theorem card_mono {p q : V → Prop} (h : ∀ v, p v → q v) : card p ≤ card q := by
  classical
  apply List.Nodup.length_le_of_subset
  · exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange 10)
  · intro v hv
    exact (mem_members _ _).mpr (h v ((mem_members _ _).mp hv))

-- Concrete card counts are transported through membership equivalence;
-- no attempt to reduce Classical.decEq in the noncomputable definition.
theorem card_list (p : V → Prop) (l : List V) (hn : l.Nodup)
    (h : ∀ v, p v ↔ v ∈ l) : card p = l.length := by
  classical
  apply Nat.le_antisymm
  · apply List.Nodup.length_le_of_subset
    · exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange 10)
    · intro v hv; exact (h v).mp ((mem_members _ _).mp hv)
  · apply List.Nodup.length_le_of_subset hn
    intro v hv; exact (mem_members _ _).mpr ((h v).mpr hv)

theorem cut_card : card cut = 5 := card_list cut [0,1,2,5,9] (by decide) (by decide)
theorem sideA_card : card sideA = 2 := card_list sideA [6,7] (by decide) (by decide)
theorem sideB_card : card sideB = 3 := card_list sideB [3,4,8] (by decide) (by decide)

theorem five_split : WellSplit cut := by
  intro r hr
  have hc := card_not_sum cut
  rw [cut_card] at hc
  rcases (split_partition r).mp hr with ha | hb
  · have hl := card_mono (p := Reach (fun v => ¬cut v) r) (q := sideA) (fun v hv => reach_confined _ _ (fun v hv => (split_partition v).mp hv) sides_no_edge ha hv)
    rw [sideA_card] at hl
    omega
  · have hl := card_mono (p := Reach (fun v => ¬cut v) r) (q := sideB) (fun v hv => reach_confined_B hb hv)
    rw [sideB_card] at hl
    omega

-- Total domination, using the open neighborhood.
abbrev TotalDom (d : V → Prop) : Prop := ∀ v : V, ∃ u : V, d u ∧ adj v u = true
abbrev hubPair (v : V) : Prop := v = 8 ∨ v = 9
theorem hubPair_total : TotalDom hubPair := by decide
theorem hubPair_card : card hubPair = 2 := card_list hubPair [8,9] (by decide) (by decide)
theorem no_small_total (p : V → Prop) (h : card p ≤ 1) : ¬TotalDom p := by
  intro ht
  obtain ⟨u, hu, _⟩ := ht 0
  obtain ⟨v, hv, he⟩ := ht u
  have hne : u ≠ v := by
    intro heq; subst v; rw [adj_irrefl] at he; contradiction
  have hl : ([u,v] : List V).Nodup := by simp [hne]
  have hs : ([u,v] : List V) ⊆ members p := by
    intro w hw
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with e | e <;> subst w
    · exact (mem_members _ _).mpr hu
    · exact (mem_members _ _).mpr hv
  have hh := List.Nodup.length_le_of_subset hl hs
  change 2 ≤ card p at hh
  omega

-- The graph is connected by the explicit dominating adjacent pair.
theorem full_connected : ∀ v : V, Reach (fun _ => True) 8 v := by
  intro v
  have hbase : Reach (fun _ => True) 8 8 := .base trivial
  have h9 : Reach (fun _ => True) 8 9 := .step hbase trivial (by decide)
  obtain ⟨u, hu, he⟩ := hubPair_total v
  rcases hu with e | e <;> subst u
  · exact .step hbase trivial ((adj_symm v 8) ▸ he)
  · exact .step h9 trivial ((adj_symm v 9) ▸ he)

-- Combined exact extremal statement, including arbitrary predicates.
theorem exact_invariants :
    (∃ s : V → Prop, card s = 5 ∧ WellSplit s) ∧
    (∀ s : V → Prop, WellSplit s → 5 ≤ card s) ∧
    (∃ d : V → Prop, card d = 2 ∧ TotalDom d) ∧
    (∀ d : V → Prop, TotalDom d → 2 ≤ card d) := by
  refine ⟨⟨cut, cut_card, five_split⟩, ?_, ⟨hubPair, hubPair_card, hubPair_total⟩, ?_⟩
  · intro s hs
    by_cases h : 5 ≤ card s
    · exact h
    · exact False.elim (no_small_split s (by omega) hs)
  · intro d hd
    by_cases h : 2 ≤ card d
    · exact h
    · exact False.elim (no_small_total d (by omega) hd)

#print axioms adj_literal
#print axioms all_residual_words
#print axioms residual_component_lower
#print axioms no_small_split
#print axioms five_split
#print axioms cut_card
#print axioms hubPair_total
#print axioms hubPair_card
#print axioms no_small_total
#print axioms full_connected
#print axioms exact_invariants
end PlanarCut47
