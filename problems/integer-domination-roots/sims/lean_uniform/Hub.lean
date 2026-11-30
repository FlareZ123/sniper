import GraphSums
namespace DominationGraph
set_option linter.unusedSimpArgs false

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a=b)
    {l : List α} (hl : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      exact hl.1 (hf b a he ▸ hb)
    · exact ih hl.2

def sumAdj (G H : FG) (C : G.V → H.V → Prop) : Sum G.V H.V → Sum G.V H.V → Prop
  | .inl a, .inl b => G.adj a b
  | .inr a, .inr b => H.adj a b
  | .inl a, .inr b => C a b
  | .inr b, .inl a => C a b

@[reducible] def combine (G H : FG) (C : G.V → H.V → Prop) : FG where
  V := Sum G.V H.V
  verts := G.verts.map Sum.inl ++ H.verts.map Sum.inr
  complete := by intro v; cases v <;> simp [G.complete,H.complete]
  nodup := by
    rw [List.nodup_append]
    refine ⟨nodup_map_inj Sum.inl (fun _ _ h => Sum.inl.inj h) G.nodup,
      nodup_map_inj Sum.inr (fun _ _ h => Sum.inr.inj h) H.nodup, ?_⟩
    intro a ha b hb he
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hb
    cases he
  adj := sumAdj G H C
  symm := by intro a b h; cases a <;> cases b <;> simp only [sumAdj] at *; exact G.symm h; exact h; exact h; exact H.symm h
  loopless := by intro v; cases v <;> simp [sumAdj,G.loopless,H.loopless]

def selSum {α β : Type} (S : List α) (T : List β) : List (Sum α β) := S.map Sum.inl ++ T.map Sum.inr

def markSum {α β : Type} (R : α → Prop) (Q : β → Prop) : Sum α β → Prop
  | .inl a => R a
  | .inr b => Q b

theorem mem_sel_inl {α β : Type} (S : List α) (T : List β) (a : α) :
    Sum.inl a ∈ selSum S T ↔ a ∈ S := by simp [selSum]
theorem mem_sel_inr {α β : Type} (S : List α) (T : List β) (b : β) :
    Sum.inr b ∈ selSum S T ↔ b ∈ T := by simp [selSum]

theorem dom_inl (G H : FG) (C : G.V → H.V → Prop) (S : List G.V) (T : List H.V) (a : G.V) :
    domBy (combine G H C) (selSum S T) (.inl a) ↔
    domBy G S a ∨ ∃ b, b ∈ T ∧ C a b := by
  unfold domBy
  rw [mem_sel_inl]
  constructor
  · intro h
    rcases h with ha | ⟨u,hu,he⟩
    · exact Or.inl (Or.inl ha)
    · cases u with
      | inl v => exact Or.inl (Or.inr ⟨v, (mem_sel_inl S T v).mp hu, he⟩)
      | inr v => exact Or.inr ⟨v, (mem_sel_inr S T v).mp hu, he⟩
  · intro h
    rcases h with (ha | ⟨v,hv,he⟩) | ⟨v,hv,he⟩
    · exact Or.inl ha
    · exact Or.inr ⟨.inl v, (mem_sel_inl S T v).mpr hv, he⟩
    · exact Or.inr ⟨.inr v, (mem_sel_inr S T v).mpr hv, he⟩

theorem dom_inr (G H : FG) (C : G.V → H.V → Prop) (S : List G.V) (T : List H.V) (b : H.V) :
    domBy (combine G H C) (selSum S T) (.inr b) ↔
    domBy H T b ∨ ∃ a, a ∈ S ∧ C a b := by
  unfold domBy
  rw [mem_sel_inr]
  constructor
  · intro h
    rcases h with hb | ⟨u,hu,he⟩
    · exact Or.inl (Or.inl hb)
    · cases u with
      | inr v => exact Or.inl (Or.inr ⟨v, (mem_sel_inr S T v).mp hu, he⟩)
      | inl v => exact Or.inr ⟨v, (mem_sel_inl S T v).mp hu, he⟩
  · intro h
    rcases h with (hb | ⟨v,hv,he⟩) | ⟨v,hv,he⟩
    · exact Or.inl hb
    · exact Or.inr ⟨.inr v, (mem_sel_inr S T v).mpr hv, he⟩
    · exact Or.inr ⟨.inl v, (mem_sel_inl S T v).mpr hv, he⟩

theorem good_sum (G H : FG) (C : G.V → H.V → Prop) (R : G.V → Prop) (Q : H.V → Prop)
    (S : List G.V) (T : List H.V) :
    good (combine G H C) (markSum R Q) (selSum S T) ↔
    (∀ a, R a ∨ domBy G S a ∨ ∃ b, b ∈ T ∧ C a b) ∧
    (∀ b, Q b ∨ domBy H T b ∨ ∃ a, a ∈ S ∧ C a b) := by
  constructor
  · intro h
    constructor
    · intro a; have e := h (.inl a); simp only [markSum,dom_inl] at e; exact e
    · intro b; have e := h (.inr b); simp only [markSum,dom_inr] at e; exact e
  · intro ⟨h,k⟩ v
    cases v with
    | inl a => simpa only [markSum,dom_inl] using h a
    | inr b => simpa only [markSum,dom_inr] using k b

theorem eval_combine (G H : FG) (C : G.V → H.V → Prop) (R : (combine G H C).V → Prop) (x : Rat) :
    eval (combine G H C) R x = ws x G.verts (fun S => ws x H.verts (fun T => ind (good (combine G H C) R (selSum S T)))) := by
  unfold eval combine
  rw [ws_append, ws_map]
  apply ws_congr
  intro s _
  rw [ws_map]
  rfl

@[reducible] def disjoint (G H : FG) : FG := combine G H (fun _ _ => False)

theorem eval_disjoint (G H : FG) (R : G.V → Prop) (Q : H.V → Prop) (x : Rat) :
    eval (disjoint G H) (markSum R Q) x = eval G R x * eval H Q x := by
  unfold disjoint
  rw [eval_combine, eval, eval, ← ws_prod]
  apply ws_congr
  intro S _
  apply ws_congr
  intro T _
  rw [← ind_and]
  apply ind_congr
  rw [good_sum]
  simp [good]

@[reducible] def edge : FG where
  V := Bool
  verts := [true,false]
  complete := by intro v; cases v <;> simp
  nodup := by simp
  adj := (· ≠ ·)
  symm := by intro a b h; exact Ne.symm h
  loopless := by simp

@[reducible] def hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop) : FG :=
  combine edge (disjoint G H) (fun u v => u = true ∧ markSum R Q v)

def hubMark (G H : FG) (Q : H.V → Prop) : (Sum Bool (Sum G.V H.V)) → Prop :=
  markSum (fun _ => False) (markSum (fun _ => False) Q)

/-- The selected private leaf or selected hub is necessary; the marks do not include either. -/
theorem good_hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop) (B : H.V → Prop)
    (U : List Bool) (S : List G.V) (T : List H.V) :
    good (hub G H R Q) (hubMark G H B) (selSum U (selSum S T)) ↔
    (true ∈ U ∨ false ∈ U) ∧
      (∀ a, domBy G S a ∨ true ∈ U ∧ R a) ∧
      (∀ b, B b ∨ domBy H T b ∨ true ∈ U ∧ Q b) := by
  unfold hub hubMark
  rw [good_sum]
  simp only [false_or,disjoint,dom_inl,dom_inr,markSum,exists_false,and_false,or_false]
  constructor
  · intro ⟨hu,hv⟩
    have hleaf := hu false
    have hl : true ∈ U ∨ false ∈ U := by
      simp only [Bool.false_eq_true, false_and, and_false, exists_false, or_false] at hleaf
      rcases hleaf with h | ⟨b,hb,hneq⟩
      · exact Or.inr h
      · cases b
        · exact False.elim (hneq rfl)
        · exact Or.inl hb
    refine ⟨hl,?_,?_⟩
    · intro a
      have ha := hv (.inl a)
      simp only [markSum,dom_inl,exists_false,and_false,or_false,false_or] at ha
      rcases ha with h | ⟨u,hu,e,hr⟩
      · exact Or.inl h
      · exact Or.inr ⟨e ▸ hu,hr⟩
    · intro b
      have hb := hv (.inr b)
      simp only [markSum,dom_inr,exists_false,and_false,or_false] at hb
      rcases hb with h | h | ⟨u,hu,e,hr⟩
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨e ▸ hu,hr⟩)
  · intro ⟨hu,ha,hb⟩
    constructor
    · intro v; left
      rcases hu with h | h
      · cases v
        · exact Or.inr ⟨true,h,by decide⟩
        · exact Or.inl h
      · cases v
        · exact Or.inl h
        · exact Or.inr ⟨false,h,by decide⟩
    · intro v
      cases v with
      | inl a =>
        simp only [markSum,dom_inl,exists_false,and_false,or_false,false_or]
        rcases ha a with h | ⟨h,hr⟩
        · exact Or.inl h
        · exact Or.inr ⟨true,h,rfl,hr⟩
      | inr b =>
        simp only [markSum,dom_inr,exists_false,and_false,or_false]
        rcases hb b with h | h | ⟨h,hr⟩
        · exact Or.inl h
        · exact Or.inr (Or.inl h)
        · exact Or.inr (Or.inr ⟨true,h,rfl,hr⟩)


theorem eval_hub (G H : FG) (R : G.V → Prop) (Q B : H.V → Prop) (hB : ∀ b, B b → Q b) (x : Rat) :
    eval (hub G H R Q) (hubMark G H B) x =
      x*(1+x)*eval G R x*eval H Q x + x*D G x*eval H B x := by
  have h0 (S : List G.V) (T : List H.V) :
      ind (good (hub G H R Q) (hubMark G H B) (selSum [] (selSum S T))) = 0 := by
    rw [good_hub]
    simp [ind]
  have hF (S : List G.V) (T : List H.V) :
      ind (good (hub G H R Q) (hubMark G H B) (selSum [false] (selSum S T))) =
      ind (good G (fun _ => False) S) * ind (good H B T) := by
    rw [good_hub, ← ind_and]
    apply ind_congr
    simp [good]
  have hT (U : List Bool) (hU : true ∈ U) (S : List G.V) (T : List H.V) :
      ind (good (hub G H R Q) (hubMark G H B) (selSum U (selSum S T))) =
      ind (good G R S) * ind (good H Q T) := by
    rw [good_hub, ← ind_and]
    apply ind_congr
    simp only [hU,true_or,true_and,good]
    constructor
    · intro ⟨h,k⟩
      exact ⟨fun a => (h a).symm, fun b => by rcases k b with e | e | e; exact Or.inl (hB b e); exact Or.inr e; exact Or.inl e⟩
    · intro ⟨h,k⟩
      exact ⟨fun a => (h a).symm, fun b => by rcases k b with e | e; exact Or.inr (Or.inr e); exact Or.inr (Or.inl e)⟩
  have ex (U : List Bool) :
      ws x (disjoint G H).verts (fun V => ind (good (hub G H R Q) (hubMark G H B) (selSum U V))) =
      ws x G.verts (fun S => ws x H.verts (fun T => ind (good (hub G H R Q) (hubMark G H B) (selSum U (selSum S T))))) := by
    change ws x (G.verts.map Sum.inl ++ H.verts.map Sum.inr) _ = _
    rw [ws_append,ws_map]
    apply ws_congr
    intro S _
    rw [ws_map]
    rfl
  have ex0 : ws x (disjoint G H).verts (fun V => ind (good (hub G H R Q) (hubMark G H B) (selSum [] V))) = 0 := by
    rw [ex]
    simp only [h0,ws_zero]
  have exF : ws x (disjoint G H).verts (fun V => ind (good (hub G H R Q) (hubMark G H B) (selSum [false] V))) = D G x*eval H B x := by
    rw [ex]
    simp only [hF, ws_prod, D, eval]
  have exT (U : List Bool) (hU : true ∈ U) : ws x (disjoint G H).verts (fun V => ind (good (hub G H R Q) (hubMark G H B) (selSum U V))) = eval G R x*eval H Q x := by
    rw [ex]
    simp only [hT U hU, ws_prod, eval]
  change eval (combine edge (disjoint G H) (fun u v => u = true ∧ markSum R Q v)) _ x = _
  rw [eval_combine]
  change ws x [true,false] _ = _
  simp only [ws]
  rw [ex0,exF,exT [true] (by simp),exT [true,false] (by simp)]
  grind

theorem D_hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop) (x : Rat) :
    D (hub G H R Q) x = x*(1+x)*eval G R x*eval H Q x + x*D G x*D H x := by
  have h : (fun _ : (hub G H R Q).V => False) = hubMark G H (fun _ => False) := by
    funext a
    cases a with
    | inl a => rfl
    | inr b => cases b <;> rfl
  unfold D at *
  rw [h, eval_hub G H R Q (fun _ => False) (by simp)]
  rfl

theorem T_hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop) (x : Rat) :
    eval (hub G H R Q) (hubMark G H Q) x = x*(1+x)*eval G R x*eval H Q x + x*D G x*eval H Q x :=
  eval_hub G H R Q Q (fun _ h => h) x

#print axioms D_hub
#print axioms T_hub
end DominationGraph
