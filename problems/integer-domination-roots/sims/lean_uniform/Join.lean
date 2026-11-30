import Monoid
namespace DominationGraph

@[reducible] def join (G H : FG) : FG := combine G H (fun _ _ => True)

theorem not_good_nil (G : FG) (R : G.V → Prop) (h : ∃ v, ¬ R v) : ¬good G R [] := by
  obtain ⟨v,hv⟩ := h
  intro hg
  have e := hg v
  simp [domBy,hv] at e

theorem ws_nil_indicator {α : Type} (x : Rat) (l : List α) :
    ws x l (fun s => ind (s=[])) = 1 := by
  induction l with
  | nil => simp [ws,ind]
  | cons a l ih =>
    rw [ws,ih]
    have he : (fun s : List α => ind (a::s=[])) = fun _ => 0 := by
      funext s; simp [ind]
    rw [he,ws_zero]
    grind

theorem ws_nonempty_indicator {α : Type} (x : Rat) (l : List α) :
    ws x l (fun s => ind (s≠[])) = (1+x)^l.length - 1 := by
  have he : (fun s : List α => ind (s=[])+ind (s≠[])) = fun _ => 1 := by
    funext s
    by_cases h : s=[] <;> simp [ind,h] <;> grind
  have e := ws_add x l (fun s => ind (s=[])) (fun s => ind (s≠[]))
  rw [he,ws_const,ws_nil_indicator] at e
  grind

theorem good_join_indicator (G H : FG) (R : G.V → Prop) (Q : H.V → Prop)
    (hR : ∃ v, ¬ R v) (hQ : ∃ v, ¬ Q v) (S : List G.V) (T : List H.V) :
    ind (good (join G H) (markSum R Q) (selSum S T)) =
      ind (good G R S)*ind (T=[]) + ind (S=[])*ind (good H Q T) + ind (S≠[])*ind (T≠[]) := by
  classical
  have gn := not_good_nil G R hR
  have hn := not_good_nil H Q hQ
  have hiff : good (join G H) (markSum R Q) (selSum S T) ↔
      (∀ a, R a ∨ domBy G S a ∨ T ≠ []) ∧
      (∀ b, Q b ∨ domBy H T b ∨ S ≠ []) := by
    change good (combine G H (fun _ _ => True)) _ _ ↔ _
    rw [good_sum]
    have he {α : Type} (s : List α) : (∃ b, b∈s ∧ True) ↔ s≠[] := by
      constructor
      · intro ⟨b,hb,_⟩ eq; simp [eq] at hb
      · intro h; obtain ⟨b,hb⟩ := List.exists_mem_of_ne_nil s h; exact ⟨b,hb,trivial⟩
    simp only [he]
  by_cases hs : S=[] <;> by_cases ht : T=[]
  · subst S; subst T
    have gfalse : ¬ good (join G H) (markSum R Q) (selSum [] []) := by
      rw [hiff]; simp only [ne_eq,not_true_eq_false,or_false]; exact fun h => gn h.1
    simp [ind,gfalse,gn,hn]; grind
  · subst S
    have hgood : good (join G H) (markSum R Q) (selSum [] T) ↔ good H Q T := by
      rw [hiff]
      simp [ht,good]
    rw [ind_congr hgood]
    simp [ind,gn,ht]; grind
  · subst T
    have hgood : good (join G H) (markSum R Q) (selSum S []) ↔ good G R S := by
      rw [hiff]
      simp [hs,good]
    rw [ind_congr hgood]
    simp [ind,hn,hs]; grind
  · have hgood : good (join G H) (markSum R Q) (selSum S T) := by
      rw [hiff]; simp [hs,ht]
    simp [ind,hgood,hs,ht]; grind

theorem eval_join (G H : FG) (R : G.V → Prop) (Q : H.V → Prop)
    (hR : ∃ v, ¬ R v) (hQ : ∃ v, ¬ Q v) (x : Rat) :
    eval (join G H) (markSum R Q) x = eval G R x + eval H Q x +
      ((1+x)^G.verts.length-1)*((1+x)^H.verts.length-1) := by
  change eval (combine G H (fun _ _ => True)) _ x = _
  rw [eval_combine]
  have he := ws_congr x G.verts
      (fun S => ws x H.verts (fun T => ind (good (join G H) (markSum R Q) (selSum S T))))
      (fun S => ws x H.verts (fun T => ind (good G R S)*ind (T=[]) + ind (S=[])*ind (good H Q T) + ind (S≠[])*ind (T≠[])))
      (fun S _ => ws_congr x H.verts _ _ (fun T _ => good_join_indicator G H R Q hR hQ S T))
  rw [he]
  simp only [ws_add,ws_prod,ws_nil_indicator,ws_nonempty_indicator,eval]
  grind

theorem D_join (G H : FG) (hG : Nonempty G.V) (hH : Nonempty H.V) (x : Rat) :
    D (join G H) x = D G x + D H x + ((1+x)^G.verts.length-1)*((1+x)^H.verts.length-1) := by
  have he : (fun _ : (join G H).V => False) = markSum (fun _ => False) (fun _ => False) := by
    funext a; cases a <;> rfl
  obtain ⟨a⟩ := hG
  obtain ⟨b⟩ := hH
  unfold D
  rw [he,eval_join G H _ _ ⟨a,False.elim⟩ ⟨b,False.elim⟩]

theorem connected_join (G H : FG) (hG : Nonempty G.V) (hH : Nonempty H.V) : Connected (join G H) := by
  obtain ⟨a⟩ := hG
  obtain ⟨b⟩ := hH
  have walk : ∀ v : (join G H).V, Reach (join G H) v (.inl a) := by
    intro v
    cases v with
    | inl v =>
      exact @Reach.step (join G H) (.inl v) (.inr b) (.inl a) trivial
        (@Reach.step (join G H) (.inr b) (.inl a) (.inl a) trivial (.refl _))
    | inr v => exact @Reach.step (join G H) (.inr v) (.inl a) (.inl a) trivial (.refl _)
  exact ⟨⟨.inl a⟩,fun u v => (walk u).trans (walk v).symm⟩

theorem rat_pow_add (x : Rat) (a b : Nat) : x^(a+b) = x^a*x^b := by
  induction b with
  | zero => simp [Rat.pow_zero,Rat.mul_one]
  | succ b ih => rw [Nat.add_succ,Rat.pow_succ,ih,Rat.pow_succ]; grind

/-- A useful additive defect for complete joins. -/
noncomputable def defect (G : FG) (x : Rat) : Rat := (1+x)^G.verts.length-1-D G x

theorem defect_join (G H : FG) (hG : Nonempty G.V) (hH : Nonempty H.V) (x : Rat) :
    defect (join G H) x = defect G x + defect H x := by
  unfold defect
  rw [D_join G H hG hH]
  change (1+x)^(G.verts.map Sum.inl ++ H.verts.map Sum.inr).length-1- _ = _
  rw [List.length_append,List.length_map,List.length_map,rat_pow_add]
  grind

#print axioms defect_join
end DominationGraph
