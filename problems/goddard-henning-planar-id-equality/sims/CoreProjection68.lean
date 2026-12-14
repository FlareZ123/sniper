import Std

namespace CoreProjection68
universe u v
variable {V : Type u} {G : Type v}

-- A finite bipartite core, and groups of low-degree vertices. Each group g
-- has weight g distinct copies, with the same two distinct core neighbours.
-- The formal graph includes each copy separately (not a weighted vertex).
structure Model (V : Type u) (G : Type v) where
  edge : V → V → Prop
  side : V → Bool
  left : G → V
  right : G → V
  weight : G → Nat

structure Valid (M : Model V G) : Prop where
  sym : ∀ x y, M.edge x y → M.edge y x
  loop : ∀ x, ¬ M.edge x x
  bip : ∀ x y, M.edge x y → M.side x ≠ M.side y
  distinct : ∀ g, M.left g ≠ M.right g
  same : ∀ g, M.side (M.left g) = M.side (M.right g)
  two : ∀ g, 2 ≤ M.weight g

def Indep {W : Type _} (E : W → W → Prop) (S : W → Prop) : Prop :=
  ∀ x y, S x → S y → ¬ E x y

def Dom {W : Type _} (E : W → W → Prop) (S : W → Prop) (x : W) : Prop :=
  S x ∨ ∃ y, S y ∧ E x y

def ID {W : Type _} (E : W → W → Prop) (S : W → Prop) : Prop :=
  Indep E S ∧ ∀ x, Dom E S x

def Sub {W : Type _} (S T : W → Prop) : Prop := ∀ x, S x → T x

def Inc (M : Model V G) (g : G) (x : V) : Prop := M.left g = x ∨ M.right g = x

def Active (M : Model V G) (S : V → Prop) (g : G) : Prop :=
  ¬ S (M.left g) ∧ ¬ S (M.right g)

def ADom (M : Model V G) (S : V → Prop) (x : V) : Prop :=
  ∃ g, Active M S g ∧ Inc M g x

def Feasible (M : Model V G) (S : V → Prop) : Prop :=
  Indep M.edge S ∧ ∀ x, Dom M.edge S x ∨ ADom M S x

def MaxCore (M : Model V G) (S : V → Prop) : Prop := ID M.edge S

-- Low-vertex type and actual unweighted graph, with one vertex per copy.
def Low (M : Model V G) := Sigma (fun g : G => Fin (M.weight g))
def Vert (M : Model V G) := Sum V (Low M)

def fullEdge (M : Model V G) : Vert M → Vert M → Prop
  | .inl x, .inl y => M.edge x y
  | .inl x, .inr l => Inc M l.1 x
  | .inr l, .inl x => Inc M l.1 x
  | .inr _, .inr _ => False

def project (M : Model V G) (S : Vert M → Prop) (x : V) : Prop := S (.inl x)

def lift (M : Model V G) (S : V → Prop) : Vert M → Prop
  | .inl x => S x
  | .inr l => Active M S l.1

noncomputable def members {W : Type _} (L : List W) (S : W → Prop) : List W := by
  classical
  exact L.filter (fun x => decide (S x))

noncomputable def card {W : Type _} (L : List W) (S : W → Prop) : Nat :=
  (members L S).length

noncomputable def mass (M : Model V G) (L : List G) (S : V → Prop) : Nat := by
  classical
  exact (L.map (fun g => if Active M S g then M.weight g else 0)).sum

noncomputable def cost (M : Model V G) (L : List V) (K : List G) (S : V → Prop) : Nat :=
  card L S + mass M K S

noncomputable def fullCard (M : Model V G) (L : List V) (K : List G)
    (S : Vert M → Prop) : Nat :=
  card L (project M S) + (K.map (fun g =>
    card (List.finRange (M.weight g)) (fun k => S (.inr ⟨g,k⟩)))).sum

theorem mem_members {W : Type _} (L : List W) (S : W → Prop) (x : W) :
    x ∈ members L S ↔ x ∈ L ∧ S x := by
  classical
  simp [members]

theorem members_nodup {W : Type _} (L : List W) (S : W → Prop) (h : L.Nodup) :
    (members L S).Nodup := by
  classical
  exact h.filter _

theorem card_le_length {W : Type _} (L : List W) (S : W → Prop) : card L S ≤ L.length := by
  classical
  exact List.length_filter_le _ _

theorem card_congr {W : Type _} (L : List W) (S T : W → Prop) (h : ∀ x, S x ↔ T x) :
    card L S = card L T := by
  have he : S = T := funext (fun x => propext (h x))
  rw [he]

theorem card_const {W : Type _} (L : List W) (p : Prop) :
    card L (fun _ => p) = @ite Nat p (Classical.propDecidable p) L.length 0 := by
  classical
  by_cases h : p <;> simp [card,members,h]

theorem card_union_le {W : Type _} (L : List W) (S T : W → Prop) :
    card L (fun x => S x ∨ T x) ≤ card L S + card L T := by
  classical
  induction L with
  | nil => simp [card,members]
  | cons x L ih =>
    by_cases hS : S x <;> by_cases hT : T x <;>
      simp [card,members,hS,hT] at ih ⊢ <;> omega

theorem card_union_disjoint {W : Type _} (L : List W) (S T : W → Prop)
    (h : ∀ x, S x → T x → False) :
    card L (fun x => S x ∨ T x) = card L S + card L T := by
  classical
  induction L with
  | nil => simp [card,members]
  | cons x L ih =>
    by_cases hS : S x <;> by_cases hT : T x
    · exact False.elim (h x hS hT)
    all_goals simp [card,members,hS,hT] at ih ⊢ <;> omega

theorem card_singleton {W : Type _} (L : List W) (x : W) (hn : L.Nodup) (hx : x ∈ L) :
    card L (fun y => y = x) = 1 := by
  have hsub : members L (fun y => y = x) ⊆ [x] := by
    intro y hy
    exact List.mem_singleton.mpr ((mem_members L _ y).1 hy).2
  have hu := (members_nodup L _ hn).length_le_of_subset hsub
  have hp : x ∈ members L (fun y => y = x) := (mem_members L _ x).2 ⟨hx,rfl⟩
  have hl : 0 < (members L (fun y => y = x)).length := by
    cases h : members L (fun y => y = x) with
    | nil => simp [h] at hp
    | cons a t => simp
  unfold card
  simp at hu
  omega

theorem card_mono {W : Type _} (L : List W) (S T : W → Prop) (hn : L.Nodup)
    (h : Sub S T) : card L S ≤ card L T := by
  apply (members_nodup L S hn).length_le_of_subset
  intro x hx
  obtain ⟨hm,hs⟩ := (mem_members L S x).1 hx
  exact (mem_members L T x).2 ⟨hm,h x hs⟩

-- Literal full-graph independent domination is equivalent to feasible projection
-- together with forced low-copy membership.
theorem low_forced (M : Model V G) (S : Vert M → Prop) (h : ID (fullEdge M) S)
    (g : G) (k : Fin (M.weight g)) : S (.inr ⟨g,k⟩) ↔ Active M (project M S) g := by
  constructor
  · intro hs
    constructor <;> intro hx
    · exact h.1 (.inr ⟨g,k⟩) (.inl (M.left g)) hs hx (Or.inl rfl)
    · exact h.1 (.inr ⟨g,k⟩) (.inl (M.right g)) hs hx (Or.inr rfl)
  · intro ha
    rcases h.2 (.inr ⟨g,k⟩) with hs | ⟨z,hz,he⟩
    · exact hs
    · cases z with
      | inl x =>
        change Inc M g x at he
        rcases he with he | he
        · subst x; exact False.elim (ha.1 hz)
        · subst x; exact False.elim (ha.2 hz)
      | inr l => exact False.elim he

theorem projection_feasible (M : Model V G) (S : Vert M → Prop) (h : ID (fullEdge M) S) :
    Feasible M (project M S) := by
  refine ⟨?_,?_⟩
  · intro x y hx hy he
    exact h.1 (.inl x) (.inl y) hx hy he
  · intro x
    rcases h.2 (.inl x) with hx | ⟨z,hz,he⟩
    · exact Or.inl (Or.inl hx)
    · cases z with
      | inl y => exact Or.inl (Or.inr ⟨y,hz,he⟩)
      | inr l =>
        exact Or.inr ⟨l.1,(low_forced M S h l.1 l.2).1 hz,he⟩

theorem lift_ID (M : Model V G) (hM : Valid M) (S : V → Prop) (h : Feasible M S) :
    ID (fullEdge M) (lift M S) := by
  classical
  refine ⟨?_,?_⟩
  · intro x y hx hy he
    cases x with
    | inl a =>
      cases y with
      | inl b => exact h.1 a b hx hy he
      | inr l =>
        change Active M S l.1 at hy
        change Inc M l.1 a at he
        rcases he with he | he
        · subst a; exact hy.1 hx
        · subst a; exact hy.2 hx
    | inr l =>
      cases y with
      | inl a =>
        change Active M S l.1 at hx
        change Inc M l.1 a at he
        rcases he with he | he
        · subst a; exact hx.1 hy
        · subst a; exact hx.2 hy
      | inr k => exact he
  · intro x
    cases x with
    | inl a =>
      rcases h.2 a with hd | ⟨g,hg,hi⟩
      · rcases hd with ha | ⟨b,hb,he⟩
        · exact Or.inl ha
        · exact Or.inr ⟨.inl b,hb,he⟩
      · have hk : 0 < M.weight g := by have := hM.two g; omega
        exact Or.inr ⟨.inr ⟨g,⟨0,hk⟩⟩,hg,hi⟩
    | inr l =>
      by_cases ha : Active M S l.1
      · exact Or.inl ha
      · by_cases hb : S (M.left l.1)
        · exact Or.inr ⟨.inl (M.left l.1),hb,Or.inl rfl⟩
        · have hc : S (M.right l.1) := by
            apply Classical.byContradiction
            intro hn
            exact ha ⟨hb,hn⟩
          exact Or.inr ⟨.inl (M.right l.1),hc,Or.inr rfl⟩

theorem fullCard_eq_cost (M : Model V G) (L : List V) (K : List G)
    (S : Vert M → Prop) (h : ID (fullEdge M) S) :
    fullCard M L K S = cost M L K (project M S) := by
  classical
  unfold fullCard cost mass
  congr 1
  induction K with
  | nil => simp
  | cons g K ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [ih]
    have he := card_congr (List.finRange (M.weight g))
      (fun k => S (.inr ⟨g,k⟩)) (fun _ => Active M (project M S) g)
      (fun k => low_forced M S h g k)
    rw [he,card_const,List.length_finRange]

-- The elementary exchange: add a previously core-undominated vertex v, then
-- add exactly the vertices which have just lost their last active attachment.
def Add (S : V → Prop) (v : V) : V → Prop := fun x => S x ∨ x = v

def Undom (M : Model V G) (S : V → Prop) (x : V) : Prop :=
  ¬ Dom M.edge S x ∧ ¬ ADom M S x

def Repair (M : Model V G) (S : V → Prop) (v : V) : V → Prop :=
  fun x => Add S v x ∨ Undom M (Add S v) x

def Removed (M : Model V G) (S : V → Prop) (v : V) (g : G) : Prop :=
  Active M S g ∧ Inc M g v

noncomputable def other (M : Model V G) (v : V) (g : G) : V := by
  classical
  exact if M.left g = v then M.right g else M.left g

theorem dom_mono {W : Type _} (E : W → W → Prop) {S T : W → Prop}
    (h : Sub S T) (x : W) : Dom E S x → Dom E T x := by
  rintro (hx | ⟨y,hy,he⟩)
  · exact Or.inl (h x hx)
  · exact Or.inr ⟨y,h y hy,he⟩

theorem active_add_iff (M : Model V G) (S : V → Prop) (v : V) (g : G) :
    Active M (Add S v) g ↔ Active M S g ∧ ¬ Inc M g v := by
  simp only [Active,Add,Inc,not_or]
  constructor
  · rintro ⟨⟨h1,h2⟩,h3,h4⟩
    exact ⟨⟨h1,h3⟩,h2,h4⟩
  · rintro ⟨⟨h1,h3⟩,h2,h4⟩
    exact ⟨⟨h1,h2⟩,h3,h4⟩

theorem other_endpoint (M : Model V G) (v x : V) (g : G)
    (hv : Inc M g v) (hx : Inc M g x) (hneq : x ≠ v) : other M v g = x := by
  classical
  unfold other
  rcases hv with hv | hv <;> rcases hx with hx | hx
  · exact False.elim (hneq (hx.symm.trans hv))
  · simp [hv,hx]
  · have hh : ¬ M.left g = v := fun he => hneq (hx.symm.trans he)
    rw [ite_eq_right hh,hx]
  · exact False.elim (hneq (hx.symm.trans hv))

theorem lost_vertex_has_removed_group (M : Model V G) (S : V → Prop) (v x : V)
    (hF : Feasible M S) (hx : Undom M (Add S v) x) :
    ∃ g, Removed M S v g ∧ Inc M g x ∧ other M v g = x := by
  classical
  have hn : ¬ Dom M.edge S x := fun hd => hx.1 (dom_mono M.edge (fun _ h => Or.inl h) x hd)
  rcases hF.2 x with hd | ⟨g,ha,hi⟩
  · exact False.elim (hn hd)
  · have hv : Inc M g v := by
      apply Classical.byContradiction
      intro hneg
      exact hx.2 ⟨g,(active_add_iff M S v g).2 ⟨ha,hneg⟩,hi⟩
    have hneq : x ≠ v := fun he => hx.1 (Or.inl (Or.inr he))
    exact ⟨g,⟨ha,hv⟩,hi,other_endpoint M v x g hv hi hneq⟩

theorem lost_same_side (M : Model V G) (hM : Valid M) (S : V → Prop) (v x : V)
    (hF : Feasible M S) (hx : Undom M (Add S v) x) : M.side x = M.side v := by
  obtain ⟨g,hg,hi,ho⟩ := lost_vertex_has_removed_group M S v x hF hx
  have hv := hg.2
  rcases hv with hv|hv <;> rcases hi with hi|hi <;>
    rw [← hv,← hi] <;> first | rfl | exact hM.same g | exact (hM.same g).symm

theorem repair_independent (M : Model V G) (hM : Valid M) (S : V → Prop) (v : V)
    (hF : Feasible M S) (hv : ¬ Dom M.edge S v) : Indep M.edge (Repair M S v) := by
  have hAdd : Indep M.edge (Add S v) := by
    intro x y hx hy he
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact hF.1 x y hx hy he
    · subst y; exact hv (Or.inr ⟨x,hx,hM.sym x v he⟩)
    · subst x; exact hv (Or.inr ⟨y,hy,he⟩)
    · subst x; subst y; exact hM.loop v he
  intro x y hx hy he
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · exact hAdd x y hx hy he
  · exact hy.1 (Or.inr ⟨x,hx,hM.sym x y he⟩)
  · exact hx.1 (Or.inr ⟨y,hy,he⟩)
  · exact hM.bip x y he ((lost_same_side M hM S v x hF hx).trans
      (lost_same_side M hM S v y hF hy).symm)

theorem repair_active_iff (M : Model V G) (S : V → Prop) (v : V) (g : G) :
    Active M (Repair M S v) g ↔ Active M (Add S v) g := by
  constructor
  · intro h
    exact ⟨fun h' => h.1 (Or.inl h'),fun h' => h.2 (Or.inl h')⟩
  · intro ha
    constructor <;> intro hx <;> rcases hx with hx|hx
    · exact ha.1 hx
    · exact hx.2 ⟨g,ha,Or.inl rfl⟩
    · exact ha.2 hx
    · exact hx.2 ⟨g,ha,Or.inr rfl⟩

theorem repair_feasible (M : Model V G) (hM : Valid M) (S : V → Prop) (v : V)
    (hF : Feasible M S) (hv : ¬ Dom M.edge S v) : Feasible M (Repair M S v) := by
  classical
  refine ⟨repair_independent M hM S v hF hv,?_⟩
  intro x
  by_cases hd : Dom M.edge (Add S v) x
  · exact Or.inl (dom_mono M.edge (fun _ h => Or.inl h) x hd)
  · by_cases ha : ADom M (Add S v) x
    · obtain ⟨g,hg,hi⟩ := ha
      exact Or.inr ⟨g,(repair_active_iff M S v g).2 hg,hi⟩
    · exact Or.inl (Or.inl (Or.inr ⟨hd,ha⟩))

noncomputable def removedMass (M : Model V G) (K : List G) (S : V → Prop) (v : V) : Nat := by
  classical
  exact (K.map (fun g => if Removed M S v g then M.weight g else 0)).sum

theorem mass_repair_eq (M : Model V G) (K : List G) (S : V → Prop) (v : V) :
    mass M K (Repair M S v) = mass M K (Add S v) := by
  classical
  unfold mass
  induction K with
  | nil => simp
  | cons g K ih => simp [repair_active_iff]

theorem mass_add_split (M : Model V G) (K : List G) (S : V → Prop) (v : V) :
    mass M K S = mass M K (Add S v) + removedMass M K S v := by
  classical
  unfold mass removedMass
  induction K with
  | nil => simp
  | cons g K ih =>
    simp only [List.map_cons,List.sum_cons,active_add_iff,Removed] at ih ⊢
    by_cases ha : Active M S g <;> by_cases hi : Inc M g v <;>
      simp [ha,hi] <;> omega

theorem removedMass_lower (M : Model V G) (hM : Valid M) (K : List G) (S : V → Prop) (v : V) :
    2 * card K (Removed M S v) ≤ removedMass M K S v := by
  classical
  induction K with
  | nil => simp [card,members,removedMass]
  | cons g K ih =>
    have hw := hM.two g
    by_cases h : Removed M S v g <;>
      simp [card,members,removedMass,h] at ih ⊢ <;> omega

theorem lost_count_le_removed (M : Model V G) (L : List V) (K : List G)
    (hn : L.Nodup) (hK : ∀ g, g ∈ K) (S : V → Prop) (v : V) (hF : Feasible M S) :
    card L (Undom M (Add S v)) ≤ card K (Removed M S v) := by
  let A := members L (Undom M (Add S v))
  let B := members K (Removed M S v)
  have hsub : A ⊆ B.map (other M v) := by
    intro x hx
    have hu := ((mem_members L _ x).1 hx).2
    obtain ⟨g,hg,hi,he⟩ := lost_vertex_has_removed_group M S v x hF hu
    exact List.mem_map.mpr ⟨g,(mem_members K _ g).2 ⟨hK g,hg⟩,he⟩
  have hc := (members_nodup L _ hn).length_le_of_subset hsub
  simp only [List.length_map] at hc
  exact hc

theorem removed_nonempty (M : Model V G) (K : List G) (hK : ∀ g, g ∈ K)
    (S : V → Prop) (v : V) (hF : Feasible M S) (hv : ¬ Dom M.edge S v) :
    1 ≤ card K (Removed M S v) := by
  rcases hF.2 v with hd | ⟨g,hg,hi⟩
  · exact False.elim (hv hd)
  · have hm : g ∈ members K (Removed M S v) := (mem_members K _ g).2 ⟨hK g,hg,hi⟩
    unfold card
    cases he : members K (Removed M S v) with
    | nil => simp [he] at hm
    | cons a t => simp

theorem repair_cost_le (M : Model V G) (hM : Valid M) (L : List V) (K : List G)
    (hn : L.Nodup) (hL : ∀ x, x ∈ L) (hK : ∀ g, g ∈ K)
    (S : V → Prop) (v : V) (hF : Feasible M S) (hv : ¬ Dom M.edge S v) :
    cost M L K (Repair M S v) ≤ cost M L K S := by
  have h1 := card_union_le L (Add S v) (Undom M (Add S v))
  have h2 := card_union_le L S (fun x => x = v)
  have h3 := card_singleton L v hn (hL v)
  have h4 := lost_count_le_removed M L K hn hK S v hF
  have h5 := removed_nonempty M K hK S v hF hv
  have h6 := removedMass_lower M hM K S v
  have h7 := mass_add_split M K S v
  have h8 := mass_repair_eq M K S v
  change card L (Repair M S v) ≤ card L (Add S v) + card L (Undom M (Add S v)) at h1
  change card L (Add S v) ≤ card L S + card L (fun x => x = v) at h2
  unfold cost
  omega

theorem repair_card_grows (M : Model V G) (L : List V) (hn : L.Nodup) (hL : ∀ x, x ∈ L)
    (S : V → Prop) (v : V) (hv : ¬ Dom M.edge S v) :
    card L S < card L (Repair M S v) := by
  have hd : ∀ x, S x → x = v → False := by
    intro x hx he; subst x; exact hv (Or.inl hx)
  have h1 := card_union_disjoint L S (fun x => x = v) hd
  have h2 := card_singleton L v hn (hL v)
  have h3 := card_mono L (Add S v) (Repair M S v) hn (fun _ h => Or.inl h)
  change card L (Add S v) = card L S + card L (fun x => x = v) at h1
  omega

-- Termination of repeated exchanges uses the strictly growing core projection.
theorem exists_maximal_projection (M : Model V G) (hM : Valid M) (L : List V) (K : List G)
    (hn : L.Nodup) (hL : ∀ x, x ∈ L) (hK : ∀ g, g ∈ K)
    (S : V → Prop) (hF : Feasible M S) :
    ∃ T : V → Prop, Sub S T ∧ MaxCore M T ∧ cost M L K T ≤ cost M L K S := by
  classical
  let P : Nat → Prop := fun k => ∀ S : V → Prop, L.length - card L S = k → Feasible M S →
    ∃ T : V → Prop, Sub S T ∧ MaxCore M T ∧ cost M L K T ≤ cost M L K S
  have hP : ∀ k, P k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro S he hF
      by_cases hm : ∀ x, Dom M.edge S x
      · exact ⟨S,fun _ h => h,⟨hF.1,hm⟩,Nat.le_refl _⟩
      · obtain ⟨v,hv⟩ := Classical.not_forall.mp hm
        let R := Repair M S v
        have hg := repair_card_grows M L hn hL S v hv
        have hbound := card_le_length L R
        have hlt : L.length - card L R < k := by
          change card L S < card L R at hg
          omega
        obtain ⟨T,ht,hmax,hcost⟩ := ih (L.length-card L R) hlt R rfl
          (repair_feasible M hM S v hF hv)
        have hle := repair_cost_le M hM L K hn hL hK S v hF hv
        exact ⟨T,fun x hx => ht x (Or.inl (Or.inl hx)),hmax,Nat.le_trans hcost hle⟩
  exact hP _ S rfl hF

-- Main theorem, stated directly for literal independent dominating sets in the
-- unweighted attachment graph: one with maximal core projection is no larger.
theorem full_ID_reduction (M : Model V G) (hM : Valid M) (L : List V) (K : List G)
    (hn : L.Nodup) (hL : ∀ x, x ∈ L) (hK : ∀ g, g ∈ K)
    (S : Vert M → Prop) (h : ID (fullEdge M) S) :
    ∃ T : Vert M → Prop, ID (fullEdge M) T ∧ MaxCore M (project M T) ∧
      fullCard M L K T ≤ fullCard M L K S := by
  obtain ⟨I,hsub,hmax,hcost⟩ := exists_maximal_projection M hM L K hn hL hK
    (project M S) (projection_feasible M S h)
  have hF : Feasible M I := ⟨hmax.1,fun x => Or.inl (hmax.2 x)⟩
  have hT := lift_ID M hM I hF
  refine ⟨lift M I,hT,hmax,?_⟩
  rw [fullCard_eq_cost M L K _ hT,fullCard_eq_cost M L K _ h]
  exact hcost

-- Exact universal lower-bound equivalence: checking only the maximal independent
-- sets of the core is both necessary and sufficient for i(G) >= m.
theorem core_lower_bound_iff (M : Model V G) (hM : Valid M) (L : List V) (K : List G)
    (hn : L.Nodup) (hL : ∀ x, x ∈ L) (hK : ∀ g, g ∈ K) (m : Nat) :
    (∀ S, ID (fullEdge M) S → m ≤ fullCard M L K S) ↔
    (∀ I, MaxCore M I → m ≤ cost M L K I) := by
  constructor
  · intro h I hmax
    have hF : Feasible M I := ⟨hmax.1,fun x => Or.inl (hmax.2 x)⟩
    have hT := lift_ID M hM I hF
    have hbound := h (lift M I) hT
    rw [fullCard_eq_cost M L K _ hT] at hbound
    exact hbound
  · intro h S hS
    obtain ⟨T,hT,hmax,hcost⟩ := full_ID_reduction M hM L K hn hL hK S hS
    have hbound := h (project M T) hmax
    rw [fullCard_eq_cost M L K T hT] at hcost
    exact Nat.le_trans hbound hcost

#print axioms low_forced
#print axioms projection_feasible
#print axioms lift_ID
#print axioms fullCard_eq_cost
#print axioms lost_vertex_has_removed_group
#print axioms lost_same_side
#print axioms repair_independent
#print axioms repair_active_iff
#print axioms repair_feasible
#print axioms mass_add_split
#print axioms removedMass_lower
#print axioms lost_count_le_removed
#print axioms repair_cost_le
#print axioms repair_card_grows
#print axioms exists_maximal_projection
#print axioms full_ID_reduction
#print axioms core_lower_bound_iff
end CoreProjection68
