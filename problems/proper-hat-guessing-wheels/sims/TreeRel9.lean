import TreeMulti9

namespace TreeRel9
open TreeMulti9
abbrev Rel (q : Nat) := Fin q → Fin q → Prop

def Covers {q : Nat} (R : Rel q) (xs : List (Fin q)) : Prop :=
  ∀ c, ∃ b ∈ xs, R b c

def ViewOK {q : Nat} (rs : List (Rel q)) (b : Fin q) (ys : List (Fin q)) : Prop :=
  ZipAll (fun R c => ¬ R b c) rs ys

def Condition {q : Nat} (s : Nat) (P : Fin q → Prop) (rs : List (Rel q)) : Prop :=
  ∀ xs : List (Fin q), xs.Nodup → xs.length = s+1 → (∀ b ∈ xs, P b) →
    ∃ R ∈ rs, Covers R xs

-- If none of the relations covers the palette over X, there is one common
-- observation admissible for every hypothetical color in X.
theorem common_view {q : Nat} (xs : List (Fin q)) (rs : List (Rel q))
    (h : ∀ R ∈ rs, ¬ Covers R xs) :
    ∃ ys, ∀ b ∈ xs, ViewOK rs b ys := by
  classical
  induction rs with
  | nil => exact ⟨[], fun _ _ => ZipAll.nil⟩
  | cons R rs ih =>
    have hR := h R (by simp)
    have hc : ∃ c, ∀ b ∈ xs, ¬ R b c := by
      simpa [Covers] using hR
    obtain ⟨c,hc⟩ := hc
    obtain ⟨ys,hy⟩ := ih (fun S hS => h S (by simp [hS]))
    exact ⟨c::ys,fun b hb => ZipAll.cons (hc b hb) (hy b hb)⟩

theorem view_component {q : Nat} (rs : List (Rel q)) (R : Rel q)
    (ys : List (Fin q)) (hR : R ∈ rs) :
    (∃ b, ViewOK rs b ys) →
    ∃ c, ∀ b, ViewOK rs b ys → ¬ R b c := by
  induction rs generalizing ys with
  | nil => simp at hR
  | cons S rs ih =>
    intro hex
    obtain ⟨b,hb⟩ := hex
    cases ys with
    | nil => cases hb
    | cons c cs =>
      have ht : ViewOK rs b cs := by cases hb with | cons h ht => exact ht
      rcases List.mem_cons.mp hR with h | h
      · subst S
        exact ⟨c,fun a ha => by cases ha with | cons ha _ => exact ha⟩
      · obtain ⟨d,hd⟩ := ih cs h ⟨b,ht⟩
        exact ⟨d,fun a ha => hd a (by cases ha with | cons _ ht => exact ht)⟩

noncomputable def candidates {q : Nat} (P : Fin q → Prop) (rs : List (Rel q))
    (ys : List (Fin q)) : List (Fin q) :=
  (List.finRange q).filter (fun b => @decide (P b ∧ ViewOK rs b ys) (Classical.propDecidable _))

theorem candidates_mem {q : Nat} (P : Fin q → Prop) (rs : List (Rel q))
    (ys : List (Fin q)) (b : Fin q) :
    b ∈ candidates P rs ys ↔ P b ∧ ViewOK rs b ys := by
  classical
  simp [candidates,List.mem_finRange]

-- Exact local equivalence; no bound on child relation sizes is assumed.
theorem condition_iff_cap {q s : Nat} (P : Fin q → Prop) (rs : List (Rel q)) :
    Condition s P rs ↔ ∀ ys, (candidates P rs ys).length ≤ s := by
  classical
  constructor
  · intro h ys
    apply Classical.byContradiction
    intro hn
    let L := candidates P rs ys
    have hl : s+1 ≤ L.length := by dsimp [L]; omega
    let xs := L.take (s+1)
    have hnd : xs.Nodup := List.Pairwise.take (List.filter_sublist.nodup (List.nodup_finRange _))
    have hlen : xs.length = s+1 := by simp [xs,List.length_take,Nat.min_eq_left hl]
    have hmem : ∀ b ∈ xs, P b ∧ ViewOK rs b ys := by
      intro b hb
      exact (candidates_mem P rs ys b).mp (List.take_subset _ L hb)
    obtain ⟨R,hR,hcover⟩ := h xs hnd hlen (fun b hb => (hmem b hb).1)
    have hex : ∃ b, ViewOK rs b ys := by
      have hnon : xs ≠ [] := by intro he; simp [he] at hlen
      cases hxs : xs with
      | nil => contradiction
      | cons b bs => exact ⟨b,(hmem b (by simp [hxs])).2⟩
    obtain ⟨c,hc⟩ := view_component rs R ys hR hex
    obtain ⟨b,hb,hbc⟩ := hcover c
    exact hc b (hmem b hb).2 hbc
  · intro hc xs hn hl hp
    apply Classical.byContradiction
    intro hno
    have h : ∀ R ∈ rs, ¬ Covers R xs := fun R hR hC => hno ⟨R,hR,hC⟩
    obtain ⟨ys,hy⟩ := common_view xs rs h
    have sub : xs ⊆ candidates P rs ys := fun b hb => (candidates_mem P rs ys b).mpr ⟨hp b hb,hy b hb⟩
    have hle := hn.length_le_of_subset sub
    have hcap := hc ys
    omega

-- The exact losing-color relations of arbitrary subtree strategies.
def actual {q : Nat} (t : Tree q) : Rel q := fun a b => ¬ Loss t a b

theorem actual_forest {q : Nat} (ts : List (Tree q)) (b : Fin q) (ys : List (Fin q)) :
    LossForest ts b ys ↔ ViewOK (ts.map actual) b ys := by
  classical
  induction ts generalizing ys with
  | nil =>
    simp [LossForest,ViewOK]
    constructor
    · intro h; subst ys; exact ZipAll.nil
    · intro h; cases h; rfl
  | cons t ts ih =>
    rw [LossForest,List.map_cons]
    unfold ViewOK
    rw [zip_cons]
    simp [actual,← show ∀ zs, ZipAll (fun R c => ¬ R b c) (ts.map actual) zs ↔ LossForest ts b zs from fun zs => (ih zs).symm]

-- Necessity at an arbitrary internal vertex. This proves that exact bad
-- relations of actual rules satisfy the union-cover constraints.
theorem actual_node_condition {q : Nat} (r : Rule q) (ts : List (Tree q)) (a : Fin q) :
    Condition r.budget (fun b => b ≠ a ∧ actual (.node r ts) a b) (ts.map actual) := by
  classical
  apply (condition_iff_cap _ _).mpr
  intro ys
  have sub : candidates (fun b => b ≠ a ∧ actual (.node r ts) a b) (ts.map actual) ys ⊆ r.guess a ys := by
    intro b hb
    obtain ⟨⟨hne,hbad⟩,hv⟩ := (candidates_mem _ _ _ _).mp hb
    apply Classical.byContradiction
    intro hmiss
    apply hbad
    exact ⟨hne,ys,(actual_forest ts b ys).mpr hv,hmiss⟩
  have hn : (candidates (fun b => b ≠ a ∧ actual (.node r ts) a b) (ts.map actual) ys).Nodup :=
    List.filter_sublist.nodup (List.nodup_finRange _)
  exact Nat.le_trans (hn.length_le_of_subset sub) (r.cap a ys)

theorem actual_diagonal {q : Nat} (t : Tree q) (a : Fin q) : actual t a a := by
  cases t with
  | node r ts => intro h; exact h.1 rfl

theorem actual_root_condition {q s : Nat} (ts : List (Tree q)) (guess : List (Fin q) → List (Fin q))
    (cap : ∀ ys, (guess ys).length ≤ s)
    (win : ∀ b ys, LossForest ts b ys → b ∈ guess ys) :
    Condition s (fun _ => True) (ts.map actual) := by
  apply (condition_iff_cap _ _).mpr
  intro ys
  have sub : candidates (fun _ : Fin q => True) (ts.map actual) ys ⊆ guess ys := by
    intro b hb
    exact win b ys ((actual_forest ts b ys).mpr ((candidates_mem _ _ _ _).mp hb).2)
  have hn : (candidates (fun _ : Fin q => True) (ts.map actual) ys).Nodup := List.filter_sublist.nodup (List.nodup_finRange _)
  exact Nat.le_trans (hn.length_le_of_subset sub) (cap ys)

-- A certificate tree has arbitrary claimed forbidden relations at its nodes.
inductive RTree (q : Nat) where
  | node (s : Nat) (F : Rel q) (cs : List (RTree q))

def relation {q : Nat} : RTree q → Rel q
  | .node _ F _ => F

def rbudget {q : Nat} : RTree q → Nat
  | .node s _ _ => s

inductive Valid {q : Nat} : RTree q → Prop where
  | node (s : Nat) (F : Rel q) (cs : List (RTree q)) :
      (∀ a, F a a) →
      (∀ a, Condition s (fun b => b ≠ a ∧ F a b) (cs.map relation)) →
      (∀ t ∈ cs, Valid t) → Valid (.node s F cs)

-- Realizes preserves all node budgets and ordered child incidences and ensures
-- that a losing coloring must avoid the claimed forbidden relation.
inductive Realizes {q : Nat} : RTree q → Tree q → Prop where
  | node (s : Nat) (F : Rel q) (cs : List (RTree q)) (r : Rule q) (ts : List (Tree q)) :
      r.budget = s → ZipAll Realizes cs ts →
      (∀ a b, Loss (.node r ts) a b → ¬ F a b) →
      Realizes (.node s F cs) (.node r ts)

theorem realizes_sound {q : Nat} (c : RTree q) (t : Tree q) (h : Realizes c t) :
    ∀ a b, Loss t a b → ¬ relation c a b := by
  cases h with | node s F cs r ts he hs hsound => exact hsound

theorem forest_sound {q : Nat} (cs : List (RTree q)) (ts : List (Tree q))
    (h : ZipAll Realizes cs ts) (b : Fin q) (ys : List (Fin q)) :
    LossForest ts b ys → ViewOK (cs.map relation) b ys := by
  induction h generalizing ys with
  | nil => intro hl; simp [LossForest] at hl; subst ys; exact ZipAll.nil
  | @cons c t cs ts hct htail ih =>
    intro hl
    obtain ⟨a,zs,rfl,ha,hzs⟩ := hl
    exact ZipAll.cons (realizes_sound c t hct b a ha) (ih zs hzs)

theorem choose_forest {q : Nat} (cs : List (RTree q)) (h : ∀ c ∈ cs, ∃ t, Realizes c t) :
    ∃ ts, ZipAll Realizes cs ts := by
  induction cs with
  | nil => exact ⟨[],ZipAll.nil⟩
  | cons c cs ih =>
    obtain ⟨t,ht⟩ := h c (by simp)
    obtain ⟨ts,hs⟩ := ih (fun c hc => h c (by simp [hc]))
    exact ⟨t::ts,ZipAll.cons ht hs⟩

-- Sufficiency at every internal vertex; the compiled guess list is exactly the
-- candidate list, hence depends on the actual parent and child colors alone.
theorem compile_tree {q : Nat} (c : RTree q) (h : Valid c) : ∃ t, Realizes c t := by
  classical
  induction h with
  | node s F cs hdiag hcond hvalid ih =>
    obtain ⟨ts,hts⟩ := choose_forest cs ih
    let r : Rule q := ⟨s,fun a ys => candidates (fun b => b ≠ a ∧ F a b) (cs.map relation) ys,
      fun a => (condition_iff_cap _ _).mp (hcond a)⟩
    refine ⟨.node r ts,Realizes.node s F cs r ts rfl hts ?_⟩
    intro a b hl hF
    obtain ⟨hne,ys,hdesc,hmiss⟩ := hl
    have hv := forest_sound cs ts hts b ys hdesc
    exact hmiss ((candidates_mem _ _ _ _).mpr ⟨⟨hne,hF⟩,hv⟩)

theorem compile_root {q s : Nat} (cs : List (RTree q))
    (hvalid : ∀ c ∈ cs, Valid c) (hcond : Condition s (fun _ => True) (cs.map relation)) :
    ∃ (ts : List (Tree q)) (guess : List (Fin q) → List (Fin q)),
      ZipAll Realizes cs ts ∧ (∀ ys, (guess ys).length ≤ s) ∧
      (∀ b ys, LossForest ts b ys → b ∈ guess ys) := by
  obtain ⟨ts,hts⟩ := choose_forest cs (fun c hc => compile_tree c (hvalid c hc))
  refine ⟨ts,candidates (fun _ => True) (cs.map relation),hts,(condition_iff_cap _ _).mp hcond,?_⟩
  intro b ys hl
  exact (candidates_mem _ _ _ _).mpr ⟨True.intro,forest_sound cs ts hts b ys hl⟩

-- Conversely, exact relations of an arbitrary strategy produce a certificate
-- on the same ordered rooted tree with unchanged budgets.
def Reflect {q : Nat} (t : Tree q) : Prop :=
  ∃ c : RTree q, Valid c ∧ Realizes c t ∧ relation c = actual t

def ReflectForest {q : Nat} (ts : List (Tree q)) : Prop :=
  ∃ cs : List (RTree q), (∀ c ∈ cs, Valid c) ∧
    ZipAll Realizes cs ts ∧ cs.map relation = ts.map actual

theorem reflect_tree {q : Nat} (t : Tree q) : Reflect t := by
  apply Tree.rec (motive_1 := Reflect) (motive_2 := ReflectForest) _ _ _ t
  · intro r ts ih
    obtain ⟨cs,hvalid,hs,he⟩ := ih
    let F := actual (.node r ts)
    refine ⟨.node r.budget F cs,Valid.node _ _ _ (actual_diagonal _) ?_ hvalid,
      Realizes.node _ _ _ _ _ rfl hs ?_,rfl⟩
    · intro a; rw [he]; exact actual_node_condition r ts a
    · intro a b hl hn; exact hn hl
  · exact ⟨[],by simp,ZipAll.nil,rfl⟩
  · intro t ts ih1 ih2
    obtain ⟨c,hvalid,hreal,he⟩ := ih1
    obtain ⟨cs,hvs,hrs,hes⟩ := ih2
    refine ⟨c::cs,?_,ZipAll.cons hreal hrs,?_⟩
    · intro d hd
      rcases List.mem_cons.mp hd with h | h
      · subst d; exact hvalid
      · exact hvs d h
    · simp [he,hes]

theorem reflect_forest {q : Nat} (ts : List (Tree q)) : ReflectForest ts := by
  induction ts with
  | nil => exact ⟨[],by simp,ZipAll.nil,rfl⟩
  | cons t ts ih =>
    obtain ⟨c,hvalid,hreal,he⟩ := reflect_tree t
    obtain ⟨cs,hvs,hrs,hes⟩ := ih
    refine ⟨c::cs,?_,ZipAll.cons hreal hrs,?_⟩
    · intro d hd
      rcases List.mem_cons.mp hd with h | h
      · subst d; exact hvalid
      · exact hvs d h
    · simp [he,hes]

theorem reflect_root {q s : Nat} (ts : List (Tree q)) (guess : List (Fin q) → List (Fin q))
    (cap : ∀ ys, (guess ys).length ≤ s)
    (win : ∀ b ys, LossForest ts b ys → b ∈ guess ys) :
    ∃ cs : List (RTree q), (∀ c ∈ cs, Valid c) ∧ ZipAll Realizes cs ts ∧
      Condition s (fun _ => True) (cs.map relation) := by
  obtain ⟨cs,hv,hr,he⟩ := reflect_forest ts
  exact ⟨cs,hv,hr,by rw [he]; exact actual_root_condition ts guess cap win⟩

#print axioms reflect_tree
#print axioms reflect_root
#print axioms common_view
#print axioms condition_iff_cap
#print axioms actual_forest
#print axioms actual_node_condition
#print axioms actual_diagonal
#print axioms actual_root_condition
#print axioms compile_tree
#print axioms compile_root
end TreeRel9
