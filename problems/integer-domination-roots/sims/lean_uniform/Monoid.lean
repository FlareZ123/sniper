import Hub
import Arithmetic
namespace DominationGraph

open DominationRatios

theorem reach_inl (G H : FG) (C : G.V → H.V → Prop) {a b : G.V} (h : Reach G a b) :
    Reach (combine G H C) (.inl a) (.inl b) := by
  induction h with
  | refl => exact .refl _
  | @step a b c e _ ih => exact @Reach.step (combine G H C) (Sum.inl a) (Sum.inl b) (Sum.inl c) e ih

theorem reach_inr (G H : FG) (C : G.V → H.V → Prop) {a b : H.V} (h : Reach H a b) :
    Reach (combine G H C) (.inr a) (.inr b) := by
  induction h with
  | refl => exact .refl _
  | @step a b c e _ ih => exact @Reach.step (combine G H C) (Sum.inr a) (Sum.inr b) (Sum.inr c) e ih

theorem accessible_disjoint (G H : FG) (R : G.V → Prop) (Q : H.V → Prop)
    (hR : MarkAccessible G R) (hQ : MarkAccessible H Q) :
    MarkAccessible (disjoint G H) (markSum R Q) := by
  intro v
  cases v with
  | inl a => obtain ⟨b,hb,hr⟩ := hR a; exact ⟨.inl b,hb,reach_inl G H _ hr⟩
  | inr a => obtain ⟨b,hb,hr⟩ := hQ a; exact ⟨.inr b,hb,reach_inr G H _ hr⟩

theorem connected_hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop)
    (hR : MarkAccessible G R) (hQ : MarkAccessible H Q) : Connected (hub G H R Q) := by
  have acc := accessible_disjoint G H R Q hR hQ
  have walk : ∀ a : (hub G H R Q).V, Reach (hub G H R Q) a (.inl true) := by
    intro a
    cases a with
    | inl a =>
      cases a with
      | false => exact @Reach.step (hub G H R Q) (Sum.inl false) (Sum.inl true) (Sum.inl true) (by change false ≠ true; decide) (.refl _)
      | true => exact .refl _
    | inr a =>
      obtain ⟨b,hb,hp⟩ := acc a
      exact (reach_inr edge (disjoint G H) _ hp).trans (@Reach.step (hub G H R Q) (Sum.inr b) (Sum.inl true) (Sum.inl true) ⟨rfl,hb⟩ (.refl _))
  exact ⟨⟨.inl true⟩,fun a b => (walk a).trans (walk b).symm⟩

theorem accessible_hub (G H : FG) (R : G.V → Prop) (Q : H.V → Prop)
    (hR : MarkAccessible G R) (hQ : MarkAccessible H Q) (h : ∃ v, Q v) :
    MarkAccessible (hub G H R Q) (hubMark G H Q) := by
  obtain ⟨v,hv⟩ := h
  intro u
  exact ⟨.inr (.inr v),hv,(connected_hub G H R Q hR hQ).2 u _⟩

def empty : FG where
  V := Empty
  verts := []
  complete := by intro v; cases v
  nodup := by simp
  adj := fun _ _ => False
  symm := by simp
  loopless := by simp

theorem eval_empty (R : empty.V → Prop) (x : Rat) : eval empty R x = 1 := by
  unfold eval
  change ind (∀ v : Empty, R v ∨ domBy empty [] v) = 1
  have h : (∀ v : Empty, R v ∨ domBy empty [] v) := by intro v; cases v
  simp [ind,h]

def ratios (x : Rat) (r : Rat) : Prop :=
  ∃ (G : FG) (R : G.V → Prop), MarkAccessible G R ∧
    eval G R x ≠ 0 ∧ D G x ≠ 0 ∧ D G x / eval G R x = r

theorem ratio_one (x : Rat) : ratios x 1 := by
  refine ⟨empty,fun _ => False,?_,?_,?_,?_⟩
  · intro v; cases v
  · rw [eval_empty]; decide
  · rw [D,eval_empty]; decide
  · simp [D,eval_empty]; grind

theorem ratio_nonzero {x a : Rat} (h : ratios x a) : a ≠ 0 := by
  obtain ⟨G,R,hA,hT,hD,he⟩ := h
  grind

theorem D_disjoint (G H : FG) (x : Rat) : D (disjoint G H) x = D G x * D H x := by
  have he : (fun _ : (disjoint G H).V => False) = markSum (fun _ => False) (fun _ => False) := by
    funext a; cases a <;> rfl
  unfold D
  rw [he,eval_disjoint]

theorem ratio_mul {x a b : Rat} (ha : ratios x a) (hb : ratios x b) : ratios x (a*b) := by
  obtain ⟨G,R,hR,hT,hD,ha⟩ := ha
  obtain ⟨H,Q,hQ,hU,hE,hb⟩ := hb
  refine ⟨disjoint G H,markSum R Q,accessible_disjoint G H R Q hR hQ,?_,?_,?_⟩
  · rw [eval_disjoint]; grind
  · rw [D_disjoint]; grind
  · rw [D_disjoint,eval_disjoint]; grind

theorem ratio_absent {t : Rat} (h : ∀ G, Connected G → D G (-(t+1)) ≠ 0) :
    ¬ ratios (-(t+1)) t := by
  intro hr
  obtain ⟨G,R,hR,hT,hD,he⟩ := hr
  let Q : empty.V → Prop := fun _ => False
  have hQ : MarkAccessible empty Q := by intro v; cases v
  have hc := connected_hub G empty R Q hR hQ
  have hne := h (hub G empty R Q) hc
  have hDE : D empty (-(t+1)) = 1 := eval_empty _ _
  rw [D_hub,eval_empty,hDE] at hne
  have hD' : D G (-(t+1)) = t*eval G R (-(t+1)) := by grind
  -- the preceding rewrite unfolds D G as well if matched; both are definitionally equal.
  apply hne
  change (-(t+1))*(1+ -(t+1))*eval G R (-(t+1))*1 + (-(t+1))*D G (-(t+1))*1 = 0
  grind

theorem phi_denom_nonzero (t a T U : Rat) (ht : t ≠ -1) (ha : a ≠ t) (hT : T ≠ 0) (hU : U ≠ 0) :
    -(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*U ≠ 0 := by
  have e : -(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*U = -(t+1)*T*U*(a-t) := by grind
  rw [e]
  grind

theorem phi_algebra (t a b T U : Rat) (ht : t ≠ -1) (ha : a ≠ t) (hT : T ≠ 0) (hU : U ≠ 0) :
    (-(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*(b*U)) /
      (-(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*U) = phi t a b := by
  have e : -(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*U = -(t+1)*T*U*(a-t) := by grind
  have f : -(t+1)*(1+ -(t+1))*T*U + -(t+1)*(a*T)*(b*U) = -(t+1)*T*U*(a*b-t) := by grind
  rw [e,f]
  have he : -(t+1)*T*U ≠ 0 := by grind
  have hdiff : a-t ≠ 0 := by grind
  unfold phi
  grind

theorem ratio_phi {t a b : Rat} (ht : t ≠ -1)
    (h : ∀ G, Connected G → D G (-(t+1)) ≠ 0)
    (ha : ratios (-(t+1)) a) (hb : ratios (-(t+1)) b) :
    ratios (-(t+1)) (phi t a b) := by
  have hab := ratio_mul ha hb
  have hat : a ≠ t := fun e => ratio_absent h (e ▸ ha)
  have habt : a*b ≠ t := fun e => ratio_absent h (e ▸ hab)
  by_cases hb1 : b = 1
  · have eq : phi t a b = 1 := by unfold phi; grind
    rw [eq]; exact ratio_one _
  obtain ⟨G,R,hR,hT,hD,ha⟩ := ha
  obtain ⟨H,Q,hQ,hU,hE,hb⟩ := hb
  have hmark : ∃ v, Q v := by
    classical
    by_cases hn : ∃ v, Q v
    · exact hn
    · have e : Q = fun _ => False := by
        funext a; apply propext; exact ⟨fun h => hn ⟨a,h⟩,False.elim⟩
      have heq : eval H Q (-(t+1)) = D H (-(t+1)) := by rw [e]; rfl
      exfalso
      apply hb1
      grind
  have hc := connected_hub G H R Q hR hQ
  have hD' : D G (-(t+1)) = a*eval G R (-(t+1)) := by grind
  have hE' : D H (-(t+1)) = b*eval H Q (-(t+1)) := by grind
  refine ⟨hub G H R Q,hubMark G H Q,accessible_hub G H R Q hR hQ hmark,?_,h _ hc,?_⟩
  · rw [T_hub,hD']
    exact phi_denom_nonzero t a _ _ ht hat hT hU
  · rw [D_hub,T_hub,hD',hE']
    exact phi_algebra t a b _ _ ht hat hT hU

theorem graph_laws {t : Rat} (ht : t ≠ -1) (h : ∀ G, Connected G → D G (-(t+1)) ≠ 0) :
    Laws (ratios (-(t+1))) t where
  one := ratio_one _
  mul := fun _ _ => ratio_mul
  nonzero := fun _ => ratio_nonzero
  absent := ratio_absent h
  markedHub := fun _ _ => ratio_phi ht h

#print axioms graph_laws
end DominationGraph
