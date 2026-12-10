import Std

namespace DiameterReview33
abbrev Edge := Nat × Nat

def Touch (e f : Edge) : Prop := e.1 = f.1 ∨ e.1 = f.2 ∨ e.2 = f.1 ∨ e.2 = f.2

def touches (e f : Edge) : Bool := e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2

theorem touches_spec (e f : Edge) : touches e f = true ↔ Touch e f := by
  simp [touches, Touch, Bool.or_eq_true, beq_iff_eq, or_assoc]

theorem touches_false_spec (e f : Edge) : touches e f = false ↔ ¬Touch e f := by
  rw [← touches_spec]
  cases touches e f <;> simp

/-- The selected list is written in the fixed ambient edge order. -/
def Matching (es m : List Edge) : Prop := m.Sublist es ∧ m.Pairwise (fun e f => ¬Touch e f)

def EdgeDominating (es m : List Edge) : Prop := ∀ e, e ∈ es → ∃ f, f ∈ m ∧ Touch e f

def pairwiseDisjoint : List Edge → Bool
  | [] => true
  | e :: m => m.all (fun f => !(touches e f)) && pairwiseDisjoint m

theorem pairwiseDisjoint_spec (m : List Edge) : pairwiseDisjoint m = true ↔ m.Pairwise (fun e f => ¬Touch e f) := by
  induction m with
  | nil => simp [pairwiseDisjoint]
  | cons e m ih => simp [pairwiseDisjoint, List.pairwise_cons, List.all_eq_true, touches_false_spec, ih]

def dominates (es m : List Edge) : Bool := es.all (fun e => m.any (touches e))

theorem dominates_spec (es m : List Edge) : dominates es m = true ↔ EdgeDominating es m := by
  simp [dominates, EdgeDominating, List.all_eq_true, List.any_eq_true, touches_spec]

/-- The order-respecting powerset; no matching-dependent pruning is used. -/
def subsets : List Edge → List (List Edge)
  | [] => [[]]
  | e :: es => let ss := subsets es; ss ++ ss.map (e :: ·)

theorem mem_subsets (es m : List Edge) : m ∈ subsets es ↔ m.Sublist es := by
  induction es generalizing m with
  | nil => simp [subsets]
  | cons e es ih =>
    rw [subsets, List.mem_append, List.mem_map, List.sublist_cons_iff]
    simp only [ih]
    constructor
    · intro h
      rcases h with h | ⟨r, hr, hmr⟩
      · exact Or.inl h
      · exact Or.inr ⟨r, hmr.symm, hr⟩
    · intro h
      rcases h with h | ⟨r, hmr, hr⟩
      · exact Or.inl h
      · exact Or.inr ⟨r, hr, hmr.symm⟩

theorem nodup_map_cons (a : Edge) (ls : List (List Edge)) (h : ls.Nodup) : (ls.map (a :: ·)).Nodup := by
  induction ls with
  | nil => simp
  | cons m ls ih =>
    simp only [List.map_cons, List.nodup_cons] at h ⊢
    refine ⟨?_, ih h.2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨l, hl, heq⟩
    have he : l = m := (List.cons.inj heq).2
    exact h.1 (he ▸ hl)

theorem subsets_nodup (es : List Edge) (h : es.Nodup) : (subsets es).Nodup := by
  induction es with
  | nil => simp [subsets]
  | cons e es ih =>
    rw [List.nodup_cons] at h
    rw [subsets, List.nodup_append]
    refine ⟨ih h.2, nodup_map_cons e _ (ih h.2), ?_⟩
    intro a ha b hb eq
    rcases List.mem_map.mp hb with ⟨r, _, hb⟩
    have hem : e ∈ a := by rw [eq, ← hb]; simp
    exact h.1 ((mem_subsets es a).mp ha |>.subset hem)

/-- Prune nonmatchings at each include/exclude step, with a proof of exact coverage. -/
def matchingLists : List Edge → List (List Edge)
  | [] => [[]]
  | e :: es =>
    let ss := matchingLists es
    ss ++ (ss.filter (fun m => m.all (fun f => !(touches e f)))).map (e :: ·)

theorem mem_matchingLists (es m : List Edge) : m ∈ matchingLists es ↔ Matching es m := by
  induction es generalizing m with
  | nil =>
    simp [matchingLists, Matching]
    intro hm
    subst m
    exact List.Pairwise.nil
  | cons e es ih =>
    rw [matchingLists, List.mem_append, List.mem_map]
    constructor
    · intro h
      rcases h with h | ⟨r, hr, hmr⟩
      · exact ⟨List.Sublist.cons e ((ih m).mp h).1, ((ih m).mp h).2⟩
      · subst m
        rw [List.mem_filter] at hr
        have hs := (ih r).mp hr.1
        have hd : ∀ f, f ∈ r → ¬ Touch e f := by
          intro f hf
          have hh := List.all_eq_true.mp hr.2 f hf
          exact (touches_false_spec e f).mp (by simpa using hh)
        exact ⟨List.Sublist.cons_cons e hs.1, List.Pairwise.cons hd hs.2⟩
    · intro h
      rcases List.sublist_cons_iff.mp h.1 with hsub | ⟨r, hmr, hr⟩
      · exact Or.inl ((ih m).mpr ⟨hsub,h.2⟩)
      · subst m
        have hp := List.pairwise_cons.mp h.2
        right
        refine ⟨r, List.mem_filter.mpr ⟨(ih r).mpr ⟨hr,hp.2⟩, ?_⟩, rfl⟩
        apply List.all_eq_true.mpr
        intro f hf
        have hfalse := (touches_false_spec e f).mpr (hp.1 f hf)
        simp [hfalse]

theorem matchingLists_nodup (es : List Edge) (h : es.Nodup) : (matchingLists es).Nodup := by
  induction es with
  | nil => simp [matchingLists]
  | cons e es ih =>
    rw [List.nodup_cons] at h
    rw [matchingLists, List.nodup_append]
    refine ⟨ih h.2, nodup_map_cons e _ ((ih h.2).sublist List.filter_sublist), ?_⟩
    intro a ha b hb eq
    rcases List.mem_map.mp hb with ⟨r, _, hb⟩
    have hem : e ∈ a := by rw [eq, ← hb]; simp
    exact h.1 ((mem_matchingLists es a).mp ha |>.1.subset hem)

def maximalMatchings (es : List Edge) : List (List Edge) :=
  (matchingLists es).filter (dominates es)

theorem mem_maximalMatchings (es m : List Edge) :
    m ∈ maximalMatchings es ↔ Matching es m ∧ EdgeDominating es m := by
  simp [maximalMatchings, List.mem_filter, mem_matchingLists, dominates_spec]

theorem maximalMatchings_nodup (es : List Edge) (h : es.Nodup) :
    (maximalMatchings es).Nodup :=
  (matchingLists_nodup es h).sublist (List.filter_sublist)

/-- The domination predicate is exactly absence of a strictly larger matching,
    not a maximum-cardinality condition. -/
def InclusionMaximal (es m : List Edge) : Prop :=
  ∀ m' : List Edge, Matching es m' → (∀ e, e ∈ m → e ∈ m') → ∀ e, e ∈ m' → e ∈ m

theorem touch_symm {e f : Edge} : Touch e f → Touch f e := by
  unfold Touch
  intro h
  rcases h with h | h | h | h
  · exact Or.inl h.symm
  · exact Or.inr (Or.inr (Or.inl h.symm))
  · exact Or.inr (Or.inl h.symm)
  · exact Or.inr (Or.inr (Or.inr h.symm))

theorem touch_self (e : Edge) : Touch e e := Or.inl rfl

theorem disjoint_mem {m : List Edge} (hp : m.Pairwise (fun e f => ¬Touch e f))
    {e f : Edge} (he : e ∈ m) (hf : f ∈ m) (hne : e ≠ f) : ¬Touch e f := by
  induction m with
  | nil => simp at he
  | cons a m ih =>
    have hp' := List.pairwise_cons.mp hp
    rcases List.mem_cons.mp he with hea | he'
    · rcases List.mem_cons.mp hf with hfa | hf'
      · exact False.elim (hne (hea.trans hfa.symm))
      · subst e
        exact hp'.1 f hf'
    · rcases List.mem_cons.mp hf with hfa | hf'
      · subst f
        exact fun h => hp'.1 e he' (touch_symm h)
      · exact ih hp'.2 he' hf'

theorem pairwise_of_nodup {m : List Edge} (hn : m.Nodup)
    (h : ∀ e, e ∈ m → ∀ f, f ∈ m → e ≠ f → ¬ Touch e f) :
    m.Pairwise (fun e f => ¬Touch e f) := by
  induction m with
  | nil => exact List.Pairwise.nil
  | cons a m ih =>
    have hn' := List.nodup_cons.mp hn
    apply List.Pairwise.cons
    · intro f hf
      exact h a (by simp) f (List.mem_cons_of_mem _ hf) (fun heq => hn'.1 (heq ▸ hf))
    · apply ih hn'.2
      intro e he f hf hne
      exact h e (List.mem_cons_of_mem _ he) f (List.mem_cons_of_mem _ hf) hne

theorem inclusionMaximal_iff_dominating {es m : List Edge} (hn : es.Nodup) (hm : Matching es m) :
    InclusionMaximal es m ↔ EdgeDominating es m := by
  constructor
  · intro h e he
    apply Classical.byContradiction
    intro hno
    let m' := es.filter (fun f => f == e || m.contains f)
    have hmem (f : Edge) : f ∈ m' ↔ f ∈ es ∧ (f = e ∨ f ∈ m) := by
      simp [m', List.mem_filter, Bool.or_eq_true, beq_iff_eq]
    have hsub : m'.Sublist es := List.filter_sublist
    have hmatch : Matching es m' := by
      refine ⟨hsub, pairwise_of_nodup (hn.sublist hsub) ?_⟩
      intro a ha b hb hne htouch
      rcases (hmem a).mp ha |>.2 with hae | ham
      · subst a
        rcases (hmem b).mp hb |>.2 with hbe | hbm
        · exact hne hbe.symm
        · exact hno ⟨b,hbm,htouch⟩
      · rcases (hmem b).mp hb |>.2 with hbe | hbm
        · subst b
          exact hno ⟨a,ham,touch_symm htouch⟩
        · exact disjoint_mem hm.2 ham hbm hne htouch
    have hinc (f : Edge) (hf : f ∈ m) : f ∈ m' := (hmem f).mpr ⟨hm.1.subset hf, Or.inr hf⟩
    have he' : e ∈ m' := (hmem e).mpr ⟨he, Or.inl rfl⟩
    have hem := h m' hmatch hinc e he'
    exact hno ⟨e,hem,touch_self e⟩
  · intro hd m' hm' hi e he
    apply Classical.byContradiction
    intro hnot
    obtain ⟨f,hf,ht⟩ := hd e (hm'.1.subset he)
    have hne : e ≠ f := fun h => hnot (h ▸ hf)
    exact disjoint_mem hm'.2 he (hi f hf) hne ht

/-- The enumeration consists exactly of source inclusion-maximal matchings. -/
theorem mem_source_maximal (es m : List Edge) (hn : es.Nodup) :
    m ∈ maximalMatchings es ↔ Matching es m ∧ InclusionMaximal es m := by
  rw [mem_maximalMatchings]
  constructor
  · intro h
    exact ⟨h.1, (inclusionMaximal_iff_dominating hn h.1).mpr h.2⟩
  · intro h
    exact ⟨h.1, (inclusionMaximal_iff_dominating hn h.1).mp h.2⟩

/-- There is exactly one ambient-order representative of a given edge subset. -/
theorem sublist_ext {es a b : List Edge} (hn : es.Nodup) (ha : a.Sublist es) (hb : b.Sublist es)
    (h : ∀ e, e ∈ a ↔ e ∈ b) : a = b := by
  induction es generalizing a b with
  | nil =>
    have ha' : a = [] := by simpa using ha
    have hb' : b = [] := by simpa using hb
    rw [ha',hb']
  | cons e es ih =>
    have hn' := List.nodup_cons.mp hn
    rcases List.sublist_cons_iff.mp ha with ha' | ⟨ar, har, hara⟩
    · rcases List.sublist_cons_iff.mp hb with hb' | ⟨br,hbr,hbrb⟩
      · exact ih hn'.2 ha' hb' h
      · have he : e ∈ b := by rw [hbr]; simp
        exact False.elim (hn'.1 (ha'.subset ((h e).mpr he)))
    · rcases List.sublist_cons_iff.mp hb with hb' | ⟨br,hbr,hbrb⟩
      · have he : e ∈ a := by rw [har]; simp
        exact False.elim (hn'.1 (hb'.subset ((h e).mp he)))
      · rw [har,hbr]
        congr 1
        apply ih hn'.2 hara hbrb
        intro f
        constructor
        · intro hf
          have hfa : f ∈ a := by rw [har]; exact List.mem_cons_of_mem _ hf
          have hfb := (h f).mp hfa
          rw [hbr] at hfb
          rcases List.mem_cons.mp hfb with hfe | hfr
          · subst f
            exact False.elim (hn'.1 (hara.subset hf))
          · exact hfr
        · intro hf
          have hfb : f ∈ b := by rw [hbr]; exact List.mem_cons_of_mem _ hf
          have hfa := (h f).mpr hfb
          rw [har] at hfa
          rcases List.mem_cons.mp hfa with hfe | hfr
          · subst f
            exact False.elim (hn'.1 (hbrb.subset hf))
          · exact hfr

/-- A semantic bounded walk: staying put is allowed, so the bound is 'at most'. -/
def Adj (es : List Edge) (u v : Nat) : Prop := (u,v) ∈ es ∨ (v,u) ∈ es

def adjb (es : List Edge) (u v : Nat) : Bool := es.contains (u,v) || es.contains (v,u)

theorem adjb_spec (es : List Edge) (u v : Nat) : adjb es u v = true ↔ Adj es u v := by
  simp [adjb, Adj, Bool.or_eq_true]

def WalkLe (n : Nat) (es : List Edge) (s : Nat) : Nat → Nat → Prop
  | 0, t => t = s ∧ t < n
  | k+1, t => t < n ∧ (WalkLe n es s k t ∨ ∃ u, WalkLe n es s k u ∧ Adj es u t)

def reach (n : Nat) (es : List Edge) (s : Nat) : Nat → List Nat
  | 0 => if s < n then [s] else []
  | k+1 => let prev := reach n es s k
           (List.range n).filter (fun v => prev.contains v || prev.any (fun u => adjb es u v))

theorem reach_spec (n : Nat) (es : List Edge) (s k t : Nat) :
    t ∈ reach n es s k ↔ WalkLe n es s k t := by
  induction k generalizing t with
  | zero =>
    simp only [reach, WalkLe]
    split <;> simp_all
  | succ k ih =>
    simp [reach, WalkLe, List.mem_filter, List.mem_range,
      List.any_eq_true, Bool.or_eq_true, adjb_spec, ih]

def allPairsReach (n : Nat) (es : List Edge) (k : Nat) : Bool :=
  (List.range n).all (fun u => let r := reach n es u k; (List.range n).all (fun v => r.contains v))

theorem allPairsReach_spec (n : Nat) (es : List Edge) (k : Nat) :
    allPairsReach n es k = true ↔ ∀ u, u < n → ∀ v, v < n → WalkLe n es u k v := by
  simp [allPairsReach, List.all_eq_true, List.mem_range, reach_spec]

/-- A simple n-vertex graph, with edges stored once in increasing endpoint order. -/
def Simple (n : Nat) (es : List Edge) : Prop := es.Nodup ∧ ∀ e, e ∈ es → e.1 < e.2 ∧ e.2 < n

/-- Connected n-vertex simple graphs with n-1 edges are precisely trees (n>0).
    Connectivity uses actual bounded walks. -/
def Tree (n : Nat) (es : List Edge) : Prop :=
  0 < n ∧ Simple n es ∧ es.length + 1 = n ∧ ∀ u, u < n → ∀ v, v < n → WalkLe n es u (n-1) v

def Diameter (n : Nat) (es : List Edge) (d : Nat) : Prop :=
  (∀ u, u < n → ∀ v, v < n → WalkLe n es u d v) ∧
  ∃ u v, u < n ∧ v < n ∧ ¬WalkLe n es u (d-1) v

/-- Literal graphs for source candidate and the diameter-11 counterexample. -/
def a11 : List Edge := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(7,10),(0,11),(11,12),(0,13),(13,14)]
def b11 : List Edge := [(0,1),(1,2),(1,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(0,11),(11,12),(0,13),(13,14)]

/-- Separate diameter-9 witness.  Candidate: k=3 length-two arms at 0,
    path 0--5, length-two arm and leaf at 5. Challenger: adjacent centers,
    length-six arm and leaf at 1. -/
def a9 : List Edge := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(5,8),(0,9),(9,10),(0,11),(11,12),(0,13),(13,14)]
def b9 : List Edge := [(0,1),(1,2),(1,3),(3,4),(4,5),(5,6),(6,7),(7,8),(0,9),(9,10),(0,11),(11,12),(0,13),(13,14)]

def stats (es : List Edge) : Nat × Nat :=
  let ms := maximalMatchings es
  (ms.length, (ms.map List.length).sum)

def BiggerAverage (a b : List Edge) : Prop :=
  0 < (stats a).1 ∧ 0 < (stats b).1 ∧ (stats a).2 * (stats b).1 < (stats b).2 * (stats a).1

/- Exact source statistic; verified matching-list enumeration, ordinary kernel reduction. -/
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts11 : stats a11 = (36,216) ∧ stats b11 = (43,259) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts9 : stats a9 = (26,160) ∧ stats b9 = (32,197) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph11 : Tree 15 a11 ∧ Tree 15 b11 ∧ Diameter 15 a11 11 ∧ Diameter 15 b11 11 := by
  have hA : allPairsReach 15 a11 11 = true := by decide
  have hB : allPairsReach 15 b11 11 = true := by decide
  have ha : 9 ∉ reach 15 a11 12 10 := by decide
  have hb : 10 ∉ reach 15 b11 12 10 := by decide
  have ta : allPairsReach 15 a11 14 = true := by decide
  have tb : allPairsReach 15 b11 14 = true := by decide
  refine ⟨⟨by decide, ?_, by decide, (allPairsReach_spec _ _ _).mp ta⟩,
          ⟨by decide, ?_, by decide, (allPairsReach_spec _ _ _).mp tb⟩,
          ⟨(allPairsReach_spec _ _ _).mp hA, 12, 9, by decide, by decide, fun h => ha ((reach_spec _ _ _ _ _).mpr h)⟩,
          ⟨(allPairsReach_spec _ _ _).mp hB, 12, 10, by decide, by decide, fun h => hb ((reach_spec _ _ _ _ _).mpr h)⟩⟩
  all_goals
    constructor
    · decide
    · intro e he
      simp [a11,b11] at he
      rcases he with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst e <;> decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph9 : Tree 15 a9 ∧ Tree 15 b9 ∧ Diameter 15 a9 9 ∧ Diameter 15 b9 9 := by
  have hA : allPairsReach 15 a9 9 = true := by decide
  have hB : allPairsReach 15 b9 9 = true := by decide
  have ha : 7 ∉ reach 15 a9 10 8 := by decide
  have hb : 8 ∉ reach 15 b9 10 8 := by decide
  have ta : allPairsReach 15 a9 14 = true := by decide
  have tb : allPairsReach 15 b9 14 = true := by decide
  refine ⟨⟨by decide, ?_, by decide, (allPairsReach_spec _ _ _).mp ta⟩,
          ⟨by decide, ?_, by decide, (allPairsReach_spec _ _ _).mp tb⟩,
          ⟨(allPairsReach_spec _ _ _).mp hA, 10, 7, by decide, by decide, fun h => ha ((reach_spec _ _ _ _ _).mpr h)⟩,
          ⟨(allPairsReach_spec _ _ _).mp hB, 10, 8, by decide, by decide, fun h => hb ((reach_spec _ _ _ _ _).mpr h)⟩⟩
  all_goals
    constructor
    · decide
    · intro e he
      simp [a9,b9] at he
      rcases he with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst e <;> decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem strict11 : Tree 15 a11 ∧ Tree 15 b11 ∧ Diameter 15 a11 11 ∧ Diameter 15 b11 11 ∧ BiggerAverage a11 b11 := by
  refine ⟨graph11.1, graph11.2.1, graph11.2.2.1, graph11.2.2.2, ?_⟩
  unfold BiggerAverage
  rw [counts11.1, counts11.2]
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem strict9 : Tree 15 a9 ∧ Tree 15 b9 ∧ Diameter 15 a9 9 ∧ Diameter 15 b9 9 ∧ BiggerAverage a9 b9 := by
  refine ⟨graph9.1, graph9.2.1, graph9.2.2.1, graph9.2.2.2, ?_⟩
  unfold BiggerAverage
  rw [counts9.1, counts9.2]
  decide

#print axioms pairwiseDisjoint_spec
#print axioms dominates_spec
#print axioms mem_subsets
#print axioms subsets_nodup
#print axioms mem_matchingLists
#print axioms matchingLists_nodup
#print axioms mem_maximalMatchings
#print axioms maximalMatchings_nodup
#print axioms inclusionMaximal_iff_dominating
#print axioms mem_source_maximal
#print axioms sublist_ext
#print axioms reach_spec
#print axioms allPairsReach_spec
#print axioms counts11
#print axioms counts9
#print axioms graph11
#print axioms graph9
#print axioms strict11
#print axioms strict9
end DiameterReview33
