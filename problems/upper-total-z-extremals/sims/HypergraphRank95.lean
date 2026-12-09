import BlowupRecognition95

/-! A purely combinatorial universe-size rank bound for the independent
uniform blowup of a hyperedge intersection graph.  Hyperedge supports are
literal injective coordinate lists.  No rank or independence axiom is used. -/
namespace HypergraphRank95
open BlowupRecognition95

variable {n d m k : Nat}
variable {F : Fin n → Fin d → Fin m}
variable {r w : Fin k → Clone n d}

def InSupp (F : Fin n → Fin d → Fin m) (x : Fin n) (u : Fin m) : Prop :=
  ∃ c, F x c = u

def Edge (F : Fin n → Fin d → Fin m) (x y : Fin n) : Prop :=
  x ≠ y ∧ ∃ u, InSupp F x u ∧ InSupp F y u

theorem edge_sym (F : Fin n → Fin d → Fin m) (x y : Fin n) (h : Edge F x y) : Edge F y x := by
  obtain ⟨hne,u,hx,hy⟩ := h
  exact ⟨hne.symm,u,hy,hx⟩

theorem edge_irr (F : Fin n → Fin d → Fin m) (x : Fin n) : ¬Edge F x x := fun h => h.1 rfl

theorem early_support_disjoint (hx : Early (Edge F) r x) (hy : Early (Edge F) r y)
    (hne : x ≠ y) (u : Fin m) (hu : InSupp F x u) (hv : InSupp F y u) : False :=
  early_independent (edge_sym F) (edge_irr F) hx hy ⟨hne,u,hu,hv⟩

theorem early_clone_support_inj (hF : ∀ x a b, F x a = F x b → a=b)
    (p q : Clone n d) (hp : Early (Edge F) r p.1) (hq : Early (Edge F) r q.1)
    (he : F p.1 p.2 = F q.1 q.2) : p=q := by
  have hbase : p.1=q.1 := by
    classical
    apply Classical.byContradiction
    intro hne
    exact early_support_disjoint hp hq hne (F p.1 p.2) ⟨p.2,rfl⟩ ⟨q.2,he.symm⟩
  cases p with
  | mk x a =>
    cases q with
    | mk y b =>
      change x=y at hbase
      subst y
      exact congrArg (Prod.mk x) (hF x a b he)

theorem bad_witness_no_prior_group (h : Legal (Edge F) r w) (i j : Fin k) (hji : j<i)
    (hb : ¬Early (Edge F) r (w i).1) : (r j).1 ≠ (w i).1 := by
  intro he
  have hjb : ¬Early (Edge F) r (r j).1 := by simpa [he] using hb
  obtain ⟨l,hlj,hl⟩ := nonEarly_prior j hjb
  have hli : l<i := by omega
  exact h.2 l i hli (Or.inr (he ▸ hl))

theorem bad_bad_fresh_element (h : Legal (Edge F) r w) (i : Fin k)
    (hr : ¬Early (Edge F) r (r i).1) (hw : ¬Early (Edge F) r (w i).1) :
    ∃ u : Fin m, InSupp F (r i).1 u ∧ ∀ j, j<i → ¬InSupp F (r j).1 u := by
  obtain ⟨_,u,hu,hwu⟩ := nonEarly_witness_neighbor h i hr
  refine ⟨u,hu,?_⟩
  intro j hj hju
  have hne := bad_witness_no_prior_group h i j hj hw
  exact h.2 j i hj (Or.inr ⟨hne,u,hju,hwu⟩)

theorem fresh_avoids_all_early (i : Fin k) (u : Fin m)
    (hb : ¬Early (Edge F) r (r i).1) (hrow : InSupp F (r i).1 u)
    (hprior : ∀ j, j<i → ¬InSupp F (r j).1 u)
    (x : Fin n) (hx : Early (Edge F) r x) : ¬InSupp F x u := by
  intro hxu
  obtain ⟨j,hj,hjp⟩ := hx
  rcases Nat.lt_trichotomy j.val i.val with hlt | he | hgt
  · exact hprior j hlt (hj.symm ▸ hxu)
  · have hji : j=i := Fin.ext he
    subst j
    exact hb ⟨i,rfl,by simpa [hj] using hjp⟩
  · have hne : (r i).1 ≠ x := fun h => hb (h.symm ▸ (show Early (Edge F) r x from ⟨j,hj,hjp⟩))
    exact hjp i hgt ⟨hne,u,hrow,hxu⟩

def EarlyCharge (E : Fin n → Fin n → Prop) (r w : Fin k → Clone n d)
    (i : Fin k) (c : Clone n d) : Prop :=
  (Early E r (r i).1 ∧ c=r i) ∨
    (¬Early E r (r i).1 ∧ Early E r (w i).1 ∧ c=w i)

theorem earlyCharge_is_early (h : EarlyCharge (Edge F) r w i c) : Early (Edge F) r c.1 := by
  rcases h with ⟨h,he⟩|⟨_,h,he⟩ <;> simpa [he] using h

theorem earlyCharge_injective (h : Legal (Edge F) r w) (i j : Fin k) (c : Clone n d)
    (hi : EarlyCharge (Edge F) r w i c) (hj : EarlyCharge (Edge F) r w j c) : i=j := by
  rcases hi with ⟨_,hi⟩|⟨hbi,hei,hi⟩ <;> rcases hj with ⟨_,hj⟩|⟨hbj,hej,hj⟩
  · exact row_injective h i j (hi.symm.trans hj)
  · exact False.elim (early_witness_not_selected (edge_sym F) (edge_irr F) h j i hbj hej (hj.symm.trans hi))
  · exact False.elim (early_witness_not_selected (edge_sym F) (edge_irr F) h i j hbi hei (hi.symm.trans hj))
  · exact witness_injective h i j (hi.symm.trans hj)

def Charge (F : Fin n → Fin d → Fin m) (r w : Fin k → Clone n d) (i : Fin k) (u : Fin m) : Prop :=
  (∃ c, EarlyCharge (Edge F) r w i c ∧ F c.1 c.2 = u) ∨
  (¬Early (Edge F) r (r i).1 ∧ InSupp F (r i).1 u ∧ ∀ j, j<i → ¬InSupp F (r j).1 u)

theorem charge_exists (h : Legal (Edge F) r w) (i : Fin k) : ∃ u, Charge F r w i u := by
  classical
  by_cases hr : Early (Edge F) r (r i).1
  · exact ⟨F (r i).1 (r i).2,Or.inl ⟨r i,Or.inl ⟨hr,rfl⟩,rfl⟩⟩
  · by_cases hw : Early (Edge F) r (w i).1
    · exact ⟨F (w i).1 (w i).2,Or.inl ⟨w i,Or.inr ⟨hr,hw,rfl⟩,rfl⟩⟩
    · obtain ⟨u,hu,hprior⟩ := bad_bad_fresh_element h i hr hw
      exact ⟨u,Or.inr ⟨hr,hu,hprior⟩⟩

theorem charge_injective (hF : ∀ x a b, F x a = F x b → a=b)
    (h : Legal (Edge F) r w) (i j : Fin k) (u : Fin m)
    (hi : Charge F r w i u) (hj : Charge F r w j u) : i=j := by
  rcases hi with ⟨ci,hci,hei⟩|⟨hbi,hi,hpi⟩ <;> rcases hj with ⟨cj,hcj,hej⟩|⟨hbj,hj,hpj⟩
  · have hcc := early_clone_support_inj hF ci cj (earlyCharge_is_early hci) (earlyCharge_is_early hcj) (hei.trans hej.symm)
    subst cj
    exact earlyCharge_injective h i j ci hci hcj
  · exact False.elim (fresh_avoids_all_early j u hbj hj hpj ci.1 (earlyCharge_is_early hci) ⟨ci.2,hei⟩)
  · exact False.elim (fresh_avoids_all_early i u hbi hi hpi cj.1 (earlyCharge_is_early hcj) ⟨cj.2,hej⟩)
  · rcases Nat.lt_trichotomy i.val j.val with hlt|he|hgt
    · exact False.elim (hpj i hlt hi)
    · exact Fin.ext he
    · exact False.elim (hpi j hgt hj)

/-- The order of the universe bounds the ordinary Grundy number of the
independent d-blowup of the intersection graph of d-element supports.
Supports may repeat; the edge relation is literal distinct-index intersection.
The theorem applies to every trace, not just saturated or maximum traces. -/
theorem universe_bound (F : Fin n → Fin d → Fin m)
    (hF : ∀ x a b, F x a = F x b → a=b) (r w : Fin k → Clone n d)
    (h : Legal (Edge F) r w) : k ≤ m := by
  classical
  let f : Fin k → Fin m := fun i => Classical.choose (charge_exists h i)
  have hf : ∀ i, Charge F r w i (f i) := fun i => Classical.choose_spec (charge_exists h i)
  have hinj : ∀ i j, f i = f j → i=j := by
    intro i j he
    exact charge_injective hF h i j (f i) (hf i) (he.symm ▸ hf j)
  simpa using count_into (List.finRange m) hinj (fun i => List.mem_finRange (f i))

#print axioms early_clone_support_inj
#print axioms bad_bad_fresh_element
#print axioms fresh_avoids_all_early
#print axioms charge_injective
#print axioms universe_bound
end HypergraphRank95
