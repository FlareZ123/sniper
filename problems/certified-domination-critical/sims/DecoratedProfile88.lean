import Std

/-! Exact certified-domination optimization on a core with private leaves,
    after an arbitrary deletion mask. No graph library or finite search is used. -/
namespace DecoratedProfile88

universe u
variable {C : Type u}

abbrev Vertex (t : C → Nat) := Sum C (Sigma fun c => Fin (t c))

def core (t : C → Nat) (c : C) : Vertex t := Sum.inl c
def leaf (t : C → Nat) (c : C) (i : Fin (t c)) : Vertex t := Sum.inr ⟨c, i⟩

def Adj (a : C → C → Prop) (t : C → Nat) : Vertex t → Vertex t → Prop
  | .inl c, .inl d => a c d
  | .inl c, .inr l => c = l.1
  | .inr l, .inl c => l.1 = c
  | .inr _, .inr _ => False

def CertOn {V : Type u} (a : V → V → Prop) (A D : V → Prop) : Prop :=
  (∀ v, D v → A v) ∧
  (∀ v, A v → ¬ D v → ∃ w, D w ∧ a v w) ∧
  (∀ v, D v → (∀ w, A w → a v w → D w) ∨
    ∃ x y, x ≠ y ∧ A x ∧ A y ∧ a v x ∧ a v y ∧ ¬ D x ∧ ¬ D y)

variable (a : C → C → Prop) (t : C → Nat) (A : Vertex t → Prop)

def HasLeaf (c : C) : Prop := ∃ i : Fin (t c), A (leaf t c i)
def OneLeaf (c : C) : Prop := ∃ i : Fin (t c), A (leaf t c i) ∧ ∀ j : Fin (t c), A (leaf t c j) → j = i

def CoreClosed (X : C → Prop) (c : C) : Prop :=
  ∀ d, A (core t d) → a c d → X d

def CoreTwo (X : C → Prop) (c : C) : Prop :=
  ∃ x y, x ≠ y ∧ A (core t x) ∧ A (core t y) ∧ a c x ∧ a c y ∧ ¬ X x ∧ ¬ X y

def Admissible (X : C → Prop) : Prop :=
  (∀ c, X c → A (core t c)) ∧
  (∀ c, A (core t c) → HasLeaf t A c → X c) ∧
  (∀ c, A (core t c) → ¬ X c → ∃ d, X d ∧ a c d) ∧
  (∀ c, X c → ¬ HasLeaf t A c → CoreClosed a t A X c ∨ CoreTwo a t A X c)

def Restrict (D : Vertex t → Prop) : C → Prop := fun c => D (core t c)

def Normal (X : C → Prop) : Vertex t → Prop
  | .inl c => X c
  | .inr l => A (.inr l) ∧ (¬ A (core t l.1) ∨ (OneLeaf t A l.1 ∧ CoreClosed a t A X l.1))

@[simp] theorem normal_core (X : C → Prop) (c : C) : Normal a t A X (core t c) ↔ X c := Iff.rfl
@[simp] theorem normal_leaf (X : C → Prop) (c : C) (i : Fin (t c)) :
  Normal a t A X (leaf t c i) ↔ A (leaf t c i) ∧ (¬ A (core t c) ∨ (OneLeaf t A c ∧ CoreClosed a t A X c)) := Iff.rfl

-- A leaf has precisely its core vertex as its possible neighbor.
theorem leaf_adj_iff (c : C) (i : Fin (t c)) (v : Vertex t) :
  Adj a t (leaf t c i) v ↔ v = core t c := by
  cases v with
  | inl d => simp [Adj, leaf, core, eq_comm]
  | inr l => simp [Adj, leaf, core]

theorem core_leaf_adj_iff (c d : C) (i : Fin (t d)) :
  Adj a t (core t c) (leaf t d i) ↔ c = d := Iff.rfl

theorem leaf_forces_core {D : Vertex t → Prop} (h : CertOn (Adj a t) A D)
    {c : C} {i : Fin (t c)} (hl : D (leaf t c i)) (hc : A (core t c)) : D (core t c) := by
  rcases h.2.2 _ hl with hclosed | htwo
  · exact hclosed _ hc (by simp [leaf_adj_iff])
  · obtain ⟨x, y, hxy, _, _, hx, hy, _, _⟩ := htwo
    have ex := (leaf_adj_iff a t c i x).mp hx
    have ey := (leaf_adj_iff a t c i y).mp hy
    exact False.elim (hxy (ex.trans ey.symm))

theorem dead_core_leaf_forced {D : Vertex t → Prop} (h : CertOn (Adj a t) A D)
    {c : C} {i : Fin (t c)} (hl : A (leaf t c i)) (hc : ¬ A (core t c)) : D (leaf t c i) := by
  classical
  apply Classical.byContradiction
  intro hn
  obtain ⟨v, hd, he⟩ := h.2.1 _ hl hn
  have ev := (leaf_adj_iff a t c i v).mp he
  subst v
  exact hc (h.1 _ hd)

theorem live_support_forced {D : Vertex t → Prop} (h : CertOn (Adj a t) A D)
    {c : C} (hc : A (core t c)) (hl : HasLeaf t A c) : D (core t c) := by
  classical
  obtain ⟨i, hi⟩ := hl
  apply Classical.byContradiction
  intro hn
  have hdl : D (leaf t c i) := by
    apply Classical.byContradiction
    intro hnl
    obtain ⟨v, hd, he⟩ := h.2.1 _ hi hnl
    have ev := (leaf_adj_iff a t c i v).mp he
    subst v
    exact hn hd
  exact hn (leaf_forces_core a t A h hdl hc)

theorem restriction_admissible {D : Vertex t → Prop} (h : CertOn (Adj a t) A D) :
    Admissible a t A (Restrict t D) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro c hx; exact h.1 _ hx
  · intro c hc hl; exact live_support_forced a t A h hc hl
  · intro c hc hx
    obtain ⟨w, hw, he⟩ := h.2.1 (core t c) hc hx
    cases w with
    | inl d => exact ⟨d, hw, he⟩
    | inr l =>
      obtain ⟨d,i⟩ := l
      have e : c = d := he
      subst d
      exact False.elim (hx (leaf_forces_core a t A h hw hc))
  · intro c hx hn
    rcases h.2.2 (core t c) hx with hclosed | htwo
    · exact Or.inl (fun d hd he => hclosed _ hd he)
    · obtain ⟨x,y,hxy,hax,hay,hcx,hcy,hnx,hny⟩ := htwo
      cases x with
      | inr l =>
        obtain ⟨d,i⟩ := l
        have e : c = d := hcx
        subst d
        exact False.elim (hn ⟨i,hax⟩)
      | inl x =>
        cases y with
        | inr l =>
          obtain ⟨d,i⟩ := l
          have e : c = d := hcy
          subst d
          exact False.elim (hn ⟨i,hay⟩)
        | inl y =>
          exact Or.inr ⟨x,y,fun e => hxy (congrArg Sum.inl e),hax,hay,hcx,hcy,hnx,hny⟩

theorem one_or_two_leaves {c : C} (h : HasLeaf t A c) :
    OneLeaf t A c ∨ ∃ i j : Fin (t c), i ≠ j ∧ A (leaf t c i) ∧ A (leaf t c j) := by
  classical
  obtain ⟨i,hi⟩ := h
  by_cases hu : ∀ j : Fin (t c), A (leaf t c j) → j = i
  · exact Or.inl ⟨i,hi,hu⟩
  · simp only [Classical.not_forall] at hu
    obtain ⟨j,hj,hji⟩ := hu
    exact Or.inr ⟨i,j,Ne.symm hji,hi,hj⟩

theorem one_leaf_not_two {c : C} (h : OneLeaf t A c) {i j : Fin (t c)}
    (hi : A (leaf t c i)) (hj : A (leaf t c j)) : i = j := by
  obtain ⟨k,_,hu⟩ := h
  exact (hu i hi).trans (hu j hj).symm

theorem leaf_injective (c : C) {i j : Fin (t c)} (h : leaf t c i = leaf t c j) : i = j := by
  have e := Sum.inr.inj h
  cases e
  rfl

-- Every admissible selected core has a canonical, certified leaf completion.
theorem normal_certified {X : C → Prop} (h : Admissible a t A X) :
    CertOn (Adj a t) A (Normal a t A X) := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    cases v with
    | inl c => exact h.1 c hv
    | inr l => exact hv.1
  · intro v hv hn
    cases v with
    | inl c =>
      obtain ⟨d,hd,he⟩ := h.2.2.1 c hv hn
      exact ⟨core t d,hd,he⟩
    | inr l =>
      obtain ⟨c,i⟩ := l
      have hc : A (core t c) := by
        apply Classical.byContradiction
        intro hc
        exact hn ⟨hv,Or.inl hc⟩
      have hx := h.2.1 c hc ⟨i,hv⟩
      exact ⟨core t c,hx,by rfl⟩
  · intro v hv
    cases v with
    | inr l =>
      obtain ⟨c,i⟩ := l
      apply Or.inl
      intro w hw he
      have ew := (leaf_adj_iff a t c i w).mp he
      subst w
      exact h.2.1 c hw ⟨i,hv.1⟩
    | inl c =>
      have hc : A (core t c) := h.1 c hv
      by_cases hl : HasLeaf t A c
      · rcases one_or_two_leaves t A hl with ho | htwo
        · obtain ⟨i,hi,hu⟩ := ho
          have hone : OneLeaf t A c := ⟨i,hi,hu⟩
          by_cases hcl : CoreClosed a t A X c
          · apply Or.inl
            intro w hw he
            cases w with
            | inl d => exact hcl d hw he
            | inr l =>
              obtain ⟨d,j⟩ := l
              have e : c = d := he
              subst d
              exact ⟨hw,Or.inr ⟨hone,hcl⟩⟩
          · unfold CoreClosed at hcl
            simp only [Classical.not_forall] at hcl
            obtain ⟨d,hd,he,hnx⟩ := hcl
            apply Or.inr
            refine ⟨core t d,leaf t c i,by simp [core,leaf],hd,hi,he,?_,hnx,?_⟩
            · exact rfl
            · intro hn
              rcases hn.2 with hdead | hboth
              · exact hdead hc
              · exact hnx (hboth.2 d hd he)
        · obtain ⟨i,j,hij,hi,hj⟩ := htwo
          have hno : ¬ OneLeaf t A c := fun ho => hij (one_leaf_not_two t A ho hi hj)
          apply Or.inr
          refine ⟨leaf t c i,leaf t c j,fun e => hij (leaf_injective t c e),hi,hj,?_,?_,?_,?_⟩
          · rfl
          · rfl
          · intro hn; exact hn.2.elim (fun hdead => hdead hc) (fun hb => hno hb.1)
          · intro hn; exact hn.2.elim (fun hdead => hdead hc) (fun hb => hno hb.1)
      · rcases h.2.2.2 c hv hl with hcl | htwo
        · apply Or.inl
          intro w hw he
          cases w with
          | inl d => exact hcl d hw he
          | inr l =>
            obtain ⟨d,i⟩ := l
            have e : c = d := he
            subst d
            exact False.elim (hl ⟨i,hw⟩)
        · obtain ⟨x,y,hxy,hax,hay,hcx,hcy,hnx,hny⟩ := htwo
          exact Or.inr ⟨core t x,core t y,fun e => hxy (Sum.inl.inj e),hax,hay,hcx,hcy,hnx,hny⟩

-- The canonical completion is a subset of every certificate with the same core.
theorem normal_subset {D : Vertex t → Prop} (h : CertOn (Adj a t) A D) :
    ∀ v, Normal a t A (Restrict t D) v → D v := by
  classical
  intro v hv
  cases v with
  | inl c => exact hv
  | inr l =>
    obtain ⟨c,i⟩ := l
    rcases hv.2 with hdead | ⟨ho,hcl⟩
    · exact dead_core_leaf_forced a t A h hv.1 hdead
    · by_cases hc : A (core t c)
      · have hdc := live_support_forced a t A h hc ⟨i,hv.1⟩
        apply Classical.byContradiction
        intro hn
        rcases h.2.2 _ hdc with hclosed | htwo
        · exact hn (hclosed _ hv.1 (by rfl))
        · obtain ⟨x,y,hxy,hax,hay,hcx,hcy,hnx,hny⟩ := htwo
          have one_outside : ∀ w : Vertex t, A w → Adj a t (core t c) w → ¬ D w → w = leaf t c i := by
            intro w haw hcw hnw
            cases w with
            | inl d => exact False.elim (hnw (hcl d haw hcw))
            | inr l =>
              obtain ⟨d,j⟩ := l
              have e : c = d := hcw
              subst d
              have eji := one_leaf_not_two t A ho haw hv.1
              subst j
              rfl
          exact hxy ((one_outside x hax hcx hnx).trans (one_outside y hay hcy hny).symm)
      · exact dead_core_leaf_forced a t A h hv.1 hc


-- Concrete finite cardinalities: one duplicate-free exhaustive core list gives
-- a duplicate-free exhaustive vertex list, counting actual vertices.
def leafList (t : C → Nat) (c : C) : List (Vertex t) := List.ofFn (leaf t c)
def vertices (t : C → Nat) (cs : List C) : List (Vertex t) :=
  cs.map (core t) ++ cs.flatMap (leafList t)

noncomputable def card {T : Type u} (vs : List T) (P : T → Prop) : Nat := by
  classical
  exact vs.countP (fun v => decide (P v))

theorem card_mono {T : Type u} (vs : List T) {P Q : T → Prop} (h : ∀ v, P v → Q v) :
    card vs P ≤ card vs Q := by
  classical
  unfold card
  apply List.countP_mono_left
  intro v _ hv
  exact decide_eq_true (h v (of_decide_eq_true hv))

theorem card_congr {T : Type u} (vs : List T) {P Q : T → Prop} (h : ∀ v ∈ vs, P v ↔ Q v) :
    card vs P = card vs Q := by
  classical
  unfold card
  apply List.countP_congr
  intro v hv
  simpa only [decide_eq_true_eq] using h v hv

theorem card_zero {T : Type u} (vs : List T) {P : T → Prop} (h : ∀ v ∈ vs, ¬ P v) : card vs P = 0 := by
  classical
  unfold card
  apply List.countP_eq_zero.mpr
  intro v hv hp
  exact h v hv (of_decide_eq_true hp)

theorem card_unique {T : Type u} (vs : List T) {P : T → Prop} {v : T}
    (nd : vs.Nodup) (hm : v ∈ vs) (hp : P v) (hu : ∀ w ∈ vs, P w → w = v) : card vs P = 1 := by
  classical
  induction vs with
  | nil => simp at hm
  | cons w ws ih =>
    rw [List.nodup_cons] at nd
    by_cases hwv : w = v
    · subst w
      have hz : card ws P = 0 := card_zero ws (fun z hz hzp => nd.1 ((hu z (List.mem_cons_of_mem _ hz) hzp) ▸ hz))
      unfold card at hz ⊢
      rw [List.countP_cons, hz]
      simp [hp]
    · have hnot : ¬ P w := fun hw => hwv (hu w (by simp) hw)
      have hm' : v ∈ ws := by simpa [Ne.symm hwv] using hm
      have he := ih nd.2 hm' (fun z hz => hu z (List.mem_cons_of_mem _ hz))
      unfold card at he ⊢
      rw [List.countP_cons, he]
      simp [hnot]

theorem leafList_nodup (c : C) : (leafList t c).Nodup := by
  unfold leafList
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  rw [List.getElem_ofFn, List.getElem_ofFn] at he
  exact congrArg Fin.val (leaf_injective t c he)

theorem vertices_complete (cs : List C) (h : ∀ c, c ∈ cs) : ∀ v : Vertex t, v ∈ vertices t cs := by
  intro v
  cases v with
  | inl c => exact List.mem_append_left _ (List.mem_map.mpr ⟨c,h c,rfl⟩)
  | inr l =>
    obtain ⟨c,i⟩ := l
    apply List.mem_append_right
    exact List.mem_flatMap.mpr ⟨c,h c,List.mem_ofFn.mpr ⟨i,rfl⟩⟩

theorem vertices_nodup (cs : List C) (h : cs.Nodup) : (vertices t cs).Nodup := by
  unfold vertices
  apply List.nodup_append.mpr
  refine ⟨?_,?_,?_⟩
  · apply List.pairwise_map.mpr
    exact h.imp (fun hneq eq => hneq (Sum.inl.inj eq))
  · apply List.pairwise_flatMap.mpr
    refine ⟨fun c _ => leafList_nodup t c,?_⟩
    apply h.imp
    intro c d hcd x hx y hy he
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp hx
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hy
    have e : leaf t c i = leaf t d j := hi.trans (he.trans hj.symm)
    exact hcd (congrArg Sigma.fst (Sum.inr.inj e))
  · intro x hx y hy he
    obtain ⟨c,_,hc⟩ := List.mem_map.mp hx
    obtain ⟨d,_,hd⟩ := List.mem_flatMap.mp hy
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp hd
    have e := hc.trans (he.trans hi.symm)
    change (Sum.inl c : Vertex t) = Sum.inr ⟨d,i⟩ at e
    cases e

noncomputable def leafCost (X : C → Prop) (c : C) : Nat := by
  classical
  exact if A (core t c) then
    (if OneLeaf t A c ∧ CoreClosed a t A X c then 1 else 0)
    else card (leafList t c) A

noncomputable def cost (cs : List C) (X : C → Prop) : Nat :=
  card cs X + (cs.map (leafCost a t A X)).sum

theorem normal_leaf_card (X : C → Prop) (c : C) :
    card (leafList t c) (Normal a t A X) = leafCost a t A X c := by
  classical
  unfold leafCost
  by_cases hc : A (core t c)
  · rw [ite_eq_left hc]
    by_cases h : OneLeaf t A c ∧ CoreClosed a t A X c
    · rw [ite_eq_left h]
      obtain ⟨i,hi,hu⟩ := h.1
      apply card_unique (v := leaf t c i) _ (leafList_nodup t c)
      · exact List.mem_ofFn.mpr ⟨i,rfl⟩
      · exact ⟨hi,Or.inr h⟩
      · intro w hw hn
        obtain ⟨j,hj⟩ := List.mem_ofFn.mp hw
        subst w
        rw [hu j hn.1]
    · rw [ite_eq_right h]
      apply card_zero
      intro v hv hn
      obtain ⟨i,hi⟩ := List.mem_ofFn.mp hv
      subst v
      exact hn.2.elim (fun hdead => hdead hc) h
  · rw [ite_eq_right hc]
    apply card_congr
    intro v hv
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp hv
    subst v
    exact ⟨fun h => h.1,fun h => ⟨h,Or.inl hc⟩⟩

theorem normal_card (cs : List C) (X : C → Prop) :
    card (vertices t cs) (Normal a t A X) = cost a t A cs X := by
  classical
  unfold card vertices cost
  rw [List.countP_append,List.countP_map,List.countP_flatMap]
  change card cs X + (cs.map (fun c => card (leafList t c) (Normal a t A X))).sum = _
  rw [List.map_congr_left (fun c _ => normal_leaf_card a t A X c)]

-- Exact bounded-feasibility equivalence, not merely a bound on the optimum.
theorem threshold_iff_core (cs : List C) (k : Nat) :
    (∃ D : Vertex t → Prop, CertOn (Adj a t) A D ∧ card (vertices t cs) D ≤ k) ↔
    (∃ X : C → Prop, Admissible a t A X ∧ cost a t A cs X ≤ k) := by
  constructor
  · rintro ⟨D,hD,hk⟩
    refine ⟨Restrict t D,restriction_admissible a t A hD,?_⟩
    rw [← normal_card]
    exact Nat.le_trans (card_mono _ (normal_subset a t A hD)) hk
  · rintro ⟨X,hX,hk⟩
    exact ⟨Normal a t A X,normal_certified a t A hX,by rwa [normal_card]⟩

def Minimum (cs : List C) (k : Nat) : Prop :=
  (∃ D : Vertex t → Prop, CertOn (Adj a t) A D ∧ card (vertices t cs) D = k) ∧
  ∀ D : Vertex t → Prop, CertOn (Adj a t) A D → k ≤ card (vertices t cs) D

def CoreMinimum (cs : List C) (k : Nat) : Prop :=
  (∃ X : C → Prop, Admissible a t A X ∧ cost a t A cs X = k) ∧
  ∀ X : C → Prop, Admissible a t A X → k ≤ cost a t A cs X

theorem minimum_iff_core (cs : List C) (k : Nat) :
    Minimum a t A cs k ↔ CoreMinimum a t A cs k := by
  constructor
  · rintro ⟨⟨D,hD,he⟩,hm⟩
    constructor
    · refine ⟨Restrict t D,restriction_admissible a t A hD,?_⟩
      rw [← normal_card]
      apply Nat.le_antisymm
      · exact he ▸ card_mono _ (normal_subset a t A hD)
      · exact hm _ (normal_certified a t A (restriction_admissible a t A hD))
    · intro X hX
      rw [← normal_card]
      exact hm _ (normal_certified a t A hX)
  · rintro ⟨⟨X,hX,he⟩,hm⟩
    constructor
    · exact ⟨Normal a t A X,normal_certified a t A hX,by rwa [normal_card]⟩
    · intro D hD
      have h := hm (Restrict t D) (restriction_admissible a t A hD)
      rw [← normal_card] at h
      exact Nat.le_trans h (card_mono _ (normal_subset a t A hD))

-- P5.8 uses the weak inequality of minima, including every possible deletion.
def StableAt (cs : List C) (v : Vertex t) : Prop :=
  ∃ k l, Minimum a t (fun _ => True) cs k ∧ Minimum a t (fun w => w ≠ v) cs l ∧ k ≤ l

theorem stable_iff_core (cs : List C) (v : Vertex t) :
    StableAt a t cs v ↔
    ∃ k l, CoreMinimum a t (fun _ => True) cs k ∧ CoreMinimum a t (fun w => w ≠ v) cs l ∧ k ≤ l := by
  unfold StableAt
  simp only [minimum_iff_core]

#print axioms normal_certified
#print axioms normal_subset
#print axioms vertices_complete
#print axioms vertices_nodup
#print axioms normal_card
#print axioms threshold_iff_core
#print axioms minimum_iff_core
#print axioms stable_iff_core


-- Minima exist because selecting every surviving vertex is certified.
theorem all_alive_cert : CertOn (Adj a t) A A := by
  refine ⟨fun _ h => h, ?_, ?_⟩
  · intro v hv hn; exact False.elim (hn hv)
  · intro v _; exact Or.inl (fun _ hw _ => hw)

theorem least_nat (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ k, P k ∧ ∀ j, P j → k ≤ j := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ j, j < n ∧ P j
    · obtain ⟨j,hj,hp⟩ := h
      exact ih j hj hp
    · refine ⟨n,hn,?_⟩
      intro j hp
      exact Nat.le_of_not_gt (fun hj => h ⟨j,hj,hp⟩)

theorem minimum_exists (cs : List C) : ∃ k, Minimum a t A cs k := by
  let P := fun k => ∃ D : Vertex t → Prop, CertOn (Adj a t) A D ∧ card (vertices t cs) D = k
  obtain ⟨k,hp,hm⟩ := least_nat P (card (vertices t cs) A) ⟨A,all_alive_cert a t A,rfl⟩
  exact ⟨k,hp,fun D hD => hm _ ⟨D,hD,rfl⟩⟩

theorem card_strict_extra {T : Type u} (vs : List T) {P Q : T → Prop} {v : T}
    (hsub : ∀ w, P w → Q w) (hm : v ∈ vs) (hQ : Q v) (hnP : ¬ P v) : card vs P < card vs Q := by
  classical
  induction vs with
  | nil => simp at hm
  | cons w ws ih =>
    rw [List.mem_cons] at hm
    rcases hm with he | hm
    · subst w
      have hm := card_mono ws hsub
      unfold card at hm ⊢
      rw [List.countP_cons,List.countP_cons]
      simp only [decide_eq_true_eq,hnP,hQ,ite_false,ite_true,Nat.add_zero]
      omega
    · have hlt := ih hm
      unfold card at hlt ⊢
      rw [List.countP_cons,List.countP_cons]
      by_cases hw : P w
      · have hqw := hsub w hw
        simp [hw,hqw]; omega
      · by_cases hqw : Q w
        · simp [hw,hqw]; omega
        · simp [hw,hqw]; omega

theorem optimum_normalized (cs : List C) (complete : ∀ c, c ∈ cs) {D : Vertex t → Prop}
    (hD : CertOn (Adj a t) A D) (hmin : ∀ E, CertOn (Adj a t) A E → card (vertices t cs) D ≤ card (vertices t cs) E) :
    ∀ v, D v ↔ Normal a t A (Restrict t D) v := by
  classical
  intro v
  have sub := normal_subset a t A hD
  refine ⟨?_,sub v⟩
  intro hv
  apply Classical.byContradiction
  intro hn
  have hlt := card_strict_extra (vertices t cs) sub (vertices_complete t cs complete v) hv hn
  have hle := hmin _ (normal_certified a t A (restriction_admissible a t A hD))
  omega

def StableGraph (cs : List C) : Prop := ∀ v : Vertex t, StableAt a t cs v

theorem stable_graph_iff_core (cs : List C) :
    StableGraph a t cs ↔ ∀ v : Vertex t, ∃ k l,
      CoreMinimum a t (fun _ => True) cs k ∧ CoreMinimum a t (fun w => w ≠ v) cs l ∧ k ≤ l := by
  unfold StableGraph
  simp only [stable_iff_core]

#print axioms minimum_exists
#print axioms optimum_normalized
#print axioms stable_graph_iff_core

end DecoratedProfile88
