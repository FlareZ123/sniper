import Std

/-! Natural-weight form of Agent 1's weighted private-edge transversal theorem.
The finite hypergraph is an explicit nodup list of edge indices and a nodup
list of vertices; incidence is a Boolean function. No assumed minimizer or
exchange axiom is used in the final theorem. -/

namespace WeightedTransversal1

def cost {α : Type} (l : List α) (w : α → Nat) : Nat := (l.map w).sum

@[simp] theorem cost_nil {α : Type} (w : α → Nat) : cost [] w = 0 := rfl
@[simp] theorem cost_cons {α : Type} (a : α) (l : List α) (w : α → Nat) :
    cost (a :: l) w = w a + cost l w := rfl

theorem cost_append {α : Type} (l r : List α) (w : α → Nat) :
    cost (l ++ r) w = cost l w + cost r w := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_assoc]

theorem cost_map {α β : Type} (l : List α) (f : α → β) (w : β → Nat) :
    cost (l.map f) w = cost l (fun x => w (f x)) := by
  simp [cost, List.map_map, Function.comp_def]

theorem cost_erase {α : Type} [DecidableEq α] (l : List α) (a : α) (w : α → Nat)
    (ha : a ∈ l) : cost l w = w a + cost (l.erase a) w := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    by_cases h : b = a
    · subst b
      simp
    · have h' : a ≠ b := Ne.symm h
      have hm : a ∈ l := by simpa [List.mem_cons, h'] using ha
      simp [h, ih hm]
      omega

theorem cost_le_of_subset {α : Type} [DecidableEq α] (l r : List α) (w : α → Nat)
    (hn : l.Nodup) (hs : l ⊆ r) : cost l w ≤ cost r w := by
  induction l generalizing r with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    have ha : a ∈ r := hs (by simp)
    have hsub : l ⊆ r.erase a := by
      intro b hb
      have hba : b ≠ a := by intro he; subst b; exact hn.1 hb
      exact (List.mem_erase_of_ne hba).2 (hs (by simp [hb]))
    have h := ih (r.erase a) hn.2 hsub
    rw [cost_erase r a w ha]
    simp
    omega

theorem nodup_map_on {α β : Type} (l : List α) (f : α → β)
    (hn : l.Nodup) (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.1 hm
      have hab := hf b (by simp [hb]) a (by simp) he
      subst b
      exact hn.1 hb
    · apply ih hn.2
      intro b hb c hc he
      exact hf b (by simp [hb]) c (by simp [hc]) he

theorem cost_le_pointwise {α : Type} (l : List α) (w z : α → Nat)
    (h : ∀ a ∈ l, w a ≤ z a) : cost l w ≤ cost l z := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h₁ := h a (by simp)
    have h₂ := ih (fun b hb => h b (by simp [hb]))
    simp
    omega

theorem nodup_append_of_disjoint {α : Type} (l r : List α)
    (hl : l.Nodup) (hr : r.Nodup)
    (hd : ∀ a ∈ l, a ∉ r) : (l ++ r).Nodup := by
  induction l with
  | nil => simpa
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    simp only [List.cons_append, List.nodup_cons, List.mem_append, not_or]
    exact ⟨⟨hl.1, hd a (by simp)⟩, ih hl.2 (fun b hb => hd b (by simp [hb]))⟩

theorem cost_split {α : Type} (l : List α) (p : α → Bool) (w : α → Nat) :
    cost (l.filter p) w + cost (l.filter fun a => !p a) w = cost l w := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : p a <;> simp [h] <;> omega

theorem exists_max_on {α : Type} (l : List α) (w : α → Nat)
    (hne : l ≠ []) : ∃ a ∈ l, ∀ b ∈ l, w b ≤ w a := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    by_cases h : l = []
    · subst l
      exact ⟨a, by simp, by simp⟩
    · obtain ⟨b, hb, hmax⟩ := ih h
      by_cases hab : w a ≤ w b
      · refine ⟨b, by simp [hb], ?_⟩
        intro c hc
        rcases List.mem_cons.1 hc with rfl | hc
        · exact hab
        · exact hmax c hc
      · refine ⟨a, by simp, ?_⟩
        intro c hc
        rcases List.mem_cons.1 hc with rfl | hc
        · exact Nat.le_refl _
        · have := hmax c hc
          omega

/-- An elementary well-ordering lemma for witnesses of arbitrary type. -/
theorem exists_min_cost {α : Type} (P : α → Prop) (w : α → Nat)
    (h : ∃ a, P a) : ∃ a, P a ∧ ∀ b, P b → w a ≤ w b := by
  classical
  have aux (n : Nat) (hn : ∃ a, P a ∧ w a ≤ n) :
      ∃ a, P a ∧ ∀ b, P b → w a ≤ w b := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      obtain ⟨a,ha,han⟩ := hn
      by_cases hm : ∀ b, P b → w a ≤ w b
      · exact ⟨a,ha,hm⟩
      · have he : ∃ b, P b ∧ w b < w a := by
          apply Classical.byContradiction
          intro hn
          apply hm
          intro b hb
          apply Classical.byContradiction
          intro hba
          exact hn ⟨b,hb,by omega⟩
        obtain ⟨b,hb,hba⟩ := he
        exact ih (w b) (by omega) ⟨b,hb,Nat.le_refl _⟩
  obtain ⟨a,ha⟩ := h
  exact aux (w a) ⟨a,ha,Nat.le_refl _⟩


section Hypergraph

variable {n m : Nat}
abbrev V (n : Nat) := Fin n
abbrev E (m : Nat) := Fin (m+1)

def Hits (hit : V n → E m → Bool) (T : List (V n)) : Prop :=
  ∀ e, ∃ t ∈ T, hit t e = true

def Private (hit : V n → E m → Bool) (T : List (V n)) (t : V n) (e : E m) : Prop :=
  hit t e = true ∧ ∀ u ∈ T, u ≠ t → hit u e = false

def Good (hit : V n → E m → Bool) (w : E m → Nat)
    (T : List (V n)) (f : V n → E m) : Prop :=
  T.Nodup ∧ Hits hit T ∧
  ∀ t ∈ T, Private hit T t (f t) ∧ ∀ e, Private hit T t e → w (f t) ≤ w e

theorem private_inj {hit : V n → E m → Bool} {T : List (V n)}
    {f : V n → E m} (hp : ∀ t ∈ T, Private hit T t (f t)) :
    ∀ a ∈ T, ∀ b ∈ T, f a = f b → a = b := by
  intro a ha b hb he
  by_cases hab : a = b
  · exact hab
  · have h₁ := (hp a ha).1
    have h₂ := (hp b hb).2 a ha hab
    rw [he] at h₁
    simp [h₁] at h₂

theorem exists_good_within (hit : V n → E m → Bool) (w : E m → Nat)
    (L : List (V n)) (hL : L.Nodup) (hh : Hits hit L) :
    ∃ T : List (V n), ∃ f : V n → E m, T ⊆ L ∧ Good hit w T f := by
  classical
  obtain ⟨T, ⟨hsub, hT, hhit⟩, hmin⟩ :=
    exists_min_cost (fun T => T ⊆ L ∧ T.Nodup ∧ Hits hit T)
      List.length ⟨L, fun _ h => h, hL, hh⟩
  have hp : ∀ t ∈ T, ∃ e, Private hit T t e := by
    intro t ht
    apply Classical.byContradiction
    intro hn
    have hnew : Hits hit (T.erase t) := by
      intro e
      obtain ⟨u, hu, he⟩ := hhit e
      by_cases hut : u = t
      · subst u
        have hother : ∃ v ∈ T, v ≠ t ∧ hit v e = true := by
          apply Classical.byContradiction
          intro hno
          apply hn
          refine ⟨e, he, ?_⟩
          intro v hv hne
          cases hve : hit v e
          · rfl
          · exact False.elim (hno ⟨v,hv,hne,hve⟩)
        obtain ⟨v,hv,hne,hve⟩ := hother
        exact ⟨v,(hT.mem_erase_iff).2 ⟨hne,hv⟩,hve⟩
      · exact ⟨u,(hT.mem_erase_iff).2 ⟨hut,hu⟩,he⟩
    have hle := hmin (T.erase t)
      ⟨fun _ h => hsub (List.mem_of_mem_erase h), hT.erase t, hnew⟩
    have hlen := List.length_erase_of_mem ht
    have hpos : 0 < T.length := List.length_pos_iff.mpr (by
      intro he; simp [he] at ht)
    omega
  have hchoose (t : V n) :
      ∃ e, t ∈ T → Private hit T t e ∧
        ∀ e', Private hit T t e' → w e ≤ w e' := by
    by_cases ht : t ∈ T
    · obtain ⟨e,he,hmin⟩ := exists_min_cost (Private hit T t) w (hp t ht)
      exact ⟨e,fun _ => ⟨he,hmin⟩⟩
    · exact ⟨0,fun h => False.elim (ht h)⟩
  let f : V n → E m := fun t => Classical.choose (hchoose t)
  exact ⟨T,f,hsub,hT,hhit,fun t ht => Classical.choose_spec (hchoose t) ht⟩

theorem missing_bound {hit : V n → E m → Bool} {w : E m → Nat}
    {T : List (V n)} {f : V n → E m} {M : Nat}
    (hgood : Good hit w T f)
    (hmiss : ∀ t, cost ((List.finRange (m+1)).filter (fun e => !(hit t e))) w ≤ M)
    (hbad : M < cost T (fun t => w (f t)))
    (t : V n) (ht : t ∈ T) (F : List (E m)) (hF : F.Nodup)
    (hnot : ∀ e ∈ F, ∀ u ∈ T, e ≠ f u)
    (hFmiss : ∀ e ∈ F, hit t e = false) :
    cost F w < w (f t) := by
  have hinj := private_inj (fun u hu => (hgood.2.2 u hu).1)
  let old := (T.erase t).map f
  have hold : old.Nodup := by
    apply nodup_map_on (T.erase t) f (hgood.1.erase t)
    intro a ha b hb he
    exact hinj a (List.mem_of_mem_erase ha) b (List.mem_of_mem_erase hb) he
  have hd : ∀ e ∈ old, e ∉ F := by
    intro e he hf
    obtain ⟨u,hu,rfl⟩ := List.mem_map.1 he
    exact hnot (f u) hf u (List.mem_of_mem_erase hu) rfl
  have hsub : old ++ F ⊆ (List.finRange (m+1)).filter (fun e => !(hit t e)) := by
    intro e he
    rw [List.mem_append] at he
    apply List.mem_filter.2
    refine ⟨List.mem_finRange e,?_⟩
    rcases he with he | he
    · obtain ⟨u,hu,rfl⟩ := List.mem_map.1 he
      have hune := (hgood.1.mem_erase_iff.1 hu).1
      have hh := (hgood.2.2 u (List.mem_of_mem_erase hu)).1.2 t ht (Ne.symm hune)
      simp [hh]
    · simp [hFmiss e he]
  have hle := cost_le_of_subset (old ++ F) _ w
    (nodup_append_of_disjoint old F hold hF hd) hsub
  rw [cost_append] at hle
  have hOld : cost old w = cost (T.erase t) (fun u => w (f u)) :=
    cost_map _ _ _
  rw [hOld] at hle
  have hh := hmiss t
  have hs := cost_erase T t (fun u => w (f u)) ht
  omega


/-- Pairwise intersecting, nonempty indexed finite hypergraphs of transversal
number at least three admit a minimal transversal whose minimum private-edge
weights sum to at most the maximum total weight missed by a vertex. -/
theorem weighted_private_transversal (hit : V n → E m → Bool) (w : E m → Nat)
    (M : Nat)
    (hpair : ∀ e f, ∃ t, hit t e = true ∧ hit t f = true)
    (htau : ∀ T, Hits hit T → 3 ≤ T.length)
    (hmiss : ∀ t, cost ((List.finRange (m+1)).filter (fun e => !(hit t e))) w ≤ M) :
    ∃ T : List (V n), ∃ f : V n → E m,
      Good hit w T f ∧ cost T (fun t => w (f t)) ≤ M := by
  classical
  have hex : ∃ p : List (V n) × (V n → E m), Good hit w p.1 p.2 := by
    have hh : Hits hit (List.finRange n) := by
      intro e
      obtain ⟨t,he,_⟩ := hpair e e
      exact ⟨t,List.mem_finRange t,he⟩
    obtain ⟨T,f,_,hg⟩ := exists_good_within hit w (List.finRange n)
      (List.nodup_finRange n) hh
    exact ⟨(T,f),hg⟩
  obtain ⟨⟨T,f⟩,hg,hmin⟩ := exists_min_cost
    (fun p : List (V n) × (V n → E m) => Good hit w p.1 p.2)
    (fun p => cost p.1 (fun t => w (p.2 t))) hex
  simp only at hg hmin
  let c : V n → Nat := fun t => w (f t)
  by_cases hgood : cost T c ≤ M
  · exact ⟨T,f,hg,hgood⟩
  have hbad : M < cost T c := by omega
  have hlen := htau T hg.2.1
  have hbound (t : V n) (ht : t ∈ T) (F : List (E m)) (hn : F.Nodup)
      (hns : ∀ e ∈ F, ∀ u ∈ T, e ≠ f u)
      (hm : ∀ e ∈ F, hit t e = false) : cost F w < c t :=
    missing_bound hg hmiss hbad t ht F hn hns hm
  have hnonselected (t : V n) (ht : t ∈ T) (e : E m)
      (he : Private hit T t e) (hne : e ≠ f t) :
      ∀ u ∈ T, e ≠ f u := by
    intro u hu h
    by_cases hut : u = t
    · subst u; exact hne h
    · have h₁ := (hg.2.2 u hu).1.2 t ht (Ne.symm hut)
      rw [← h, he.1] at h₁
      contradiction
  have hsecond (t : V n) (ht : t ∈ T) (e : E m)
      (he : Private hit T t e) (hne : e ≠ f t)
      (u : V n) (hu : u ∈ T) (hut : u ≠ t) : c t < c u := by
    have h₁ := (hg.2.2 t ht).2 e he
    have h₂ := hbound u hu [e] (by simp)
      (fun a ha => by
        have h : a = e := by simpa using ha
        subst a
        exact hnonselected t ht e he hne)
      (fun a ha => by
        have h : a = e := by simpa using ha
        subst a
        exact he.2 u hu hut)
    simp at h₂
    exact Nat.lt_of_le_of_lt h₁ h₂
  obtain ⟨i,hi,himax⟩ := exists_max_on T c (by
    intro h; simp [h] at hlen)
  have htwo : ∃ j ∈ T.erase i, ∃ j' ∈ T.erase i, j' ≠ j := by
    have hlen' := List.length_erase_of_mem hi
    have hp : 0 < (T.erase i).length := by omega
    obtain ⟨j,hj⟩ := List.exists_mem_of_length_pos hp
    have hlen'' := List.length_erase_of_mem hj
    have hp' : 0 < ((T.erase i).erase j).length := by omega
    obtain ⟨j',hj'⟩ := List.exists_mem_of_length_pos hp'
    have h := ((hg.1.erase i).mem_erase_iff.1 hj')
    exact ⟨j,hj,j',h.2,h.1⟩
  have hunique : ∃ j ∈ T, j ≠ i ∧
      ∀ e, Private hit T j e → e = f j := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨j,hj,j',hj',hne⟩ := htwo
    have hjm := hg.1.mem_erase_iff.1 hj
    have hjm' := hg.1.mem_erase_iff.1 hj'
    have hsec (u : V n) (hu : u ∈ T.erase i) :
        ∃ e, Private hit T u e ∧ e ≠ f u := by
      apply Classical.byContradiction
      intro hno
      apply hn
      have hm := hg.1.mem_erase_iff.1 hu
      refine ⟨u,hm.2,hm.1,?_⟩
      intro e he
      apply Classical.byContradiction
      intro hne'
      exact hno ⟨e,he,hne'⟩
    obtain ⟨e,he,hee⟩ := hsec j hj
    obtain ⟨e',he',hee'⟩ := hsec j' hj'
    have h₁ := hsecond j hjm.2 e he hee j' hjm'.2 hne
    have h₂ := hsecond j' hjm'.2 e' he' hee' j hjm.2 (Ne.symm hne)
    omega
  obtain ⟨j,hj,hji,huniq⟩ := hunique
  obtain ⟨x,hxi,hxj⟩ := hpair (f i) (f j)
  have hxnot : x ∉ T := by
    intro hx
    by_cases hxi' : x = i
    · subst x
      have h := (hg.2.2 j hj).1.2 i hi (Ne.symm hji)
      rw [hxj] at h
      contradiction
    · have h := (hg.2.2 i hi).1.2 x hx hxi'
      rw [hxi] at h
      contradiction
  let T0 := x :: T.erase j
  have hT0 : T0.Nodup := by
    apply List.nodup_cons.2
    exact ⟨fun h => hxnot (List.mem_of_mem_erase h),hg.1.erase j⟩
  have hhit0 : Hits hit T0 := by
    intro e
    by_cases he : e = f j
    · exact ⟨x,by simp [T0],by simpa [he] using hxj⟩
    · obtain ⟨u,hu,hue⟩ := hg.2.1 e
      by_cases huj : u = j
      · subst u
        have hother : ∃ v ∈ T, v ≠ j ∧ hit v e = true := by
          apply Classical.byContradiction
          intro hno
          apply he
          apply huniq e
          refine ⟨hue,?_⟩
          intro v hv hne
          cases hve : hit v e
          · rfl
          · exact False.elim (hno ⟨v,hv,hne,hve⟩)
        obtain ⟨v,hv,hvj,hve⟩ := hother
        exact ⟨v,by simp [T0,(hg.1.mem_erase_iff).2 ⟨hvj,hv⟩],hve⟩
      · exact ⟨u,by simp [T0,(hg.1.mem_erase_iff).2 ⟨huj,hu⟩],hue⟩
  obtain ⟨U,g,hsub,hu⟩ := exists_good_within hit w T0 hT0 hhit0
  let c' : V n → Nat := fun t => w (g t)
  have hxU : x ∈ U := by
    obtain ⟨v,hv,hve⟩ := hu.2.1 (f j)
    have h0 := hsub hv
    rcases List.mem_cons.1 h0 with h | h
    · simpa [← h] using hv
    · have hm := hg.1.mem_erase_iff.1 h
      have hn := (hg.2.2 j hj).1.2 v hm.2 hm.1
      rw [hve] at hn
      contradiction
  have hxpriv : Private hit U x (f j) := by
    refine ⟨hxj,?_⟩
    intro v hv hne
    have h0 := List.mem_cons.1 (hsub hv)
    rcases h0 with h | h
    · contradiction
    · have hm := hg.1.mem_erase_iff.1 h
      exact (hg.2.2 j hj).1.2 v hm.2 hm.1
  have hxcost : c' x ≤ c j := (hu.2.2 x hxU).2 (f j) hxpriv
  let O := U.erase x
  let A := O.filter (fun t => hit x (f t))
  let B := O.filter (fun t => !(hit x (f t)))
  have hO (t : V n) (ht : t ∈ O) : t ∈ T.erase j := by
    have hh := hu.1.mem_erase_iff.1 ht
    rcases List.mem_cons.1 (hsub hh.2) with he | he
    · exact False.elim (hh.1 he)
    · exact he
  have hAU : A ⊆ U := fun _ h => List.mem_of_mem_erase (List.mem_filter.1 h).1
  have hBU : B ⊆ U := fun _ h => List.mem_of_mem_erase (List.mem_filter.1 h).1
  have hAT : A ⊆ T.erase j := fun _ h => hO _ (List.mem_filter.1 h).1
  have hBT : B ⊆ T.erase j := fun _ h => hO _ (List.mem_filter.1 h).1
  have hAn := (List.filter_sublist (p := fun t => hit x (f t)) (l := O)).nodup
    (hu.1.erase x)
  have hBn := (List.filter_sublist (p := fun t => !(hit x (f t))) (l := O)).nodup
    (hu.1.erase x)
  have hBcost (t : V n) (ht : t ∈ B) : c' t ≤ c t := by
    apply (hu.2.2 t (hBU ht)).2 (f t)
    have htm := List.mem_of_mem_erase (hBT ht)
    refine ⟨(hg.2.2 t htm).1.1,?_⟩
    intro v hv hne
    rcases List.mem_cons.1 (hsub hv) with he | he
    · subst v
      have h := (List.mem_filter.1 ht).2
      simpa using h
    · exact (hg.2.2 t htm).1.2 v (List.mem_of_mem_erase he) hne
  have hns (t : V n) (ht : t ∈ A) : ∀ u ∈ T, g t ≠ f u := by
    intro v hv he
    by_cases hv' : v = t
    · subst v
      have hxt : x ≠ t := fun h => hxnot (h ▸ List.mem_of_mem_erase (hAT ht))
      have h := (hu.2.2 t (hAU ht)).1.2 x hxU hxt
      have hhit := (List.mem_filter.1 ht).2
      rw [he,hhit] at h
      contradiction
    · have h := (hg.2.2 v hv).1.2 t (List.mem_of_mem_erase (hAT ht)) (Ne.symm hv')
      rw [← he,(hu.2.2 t (hAU ht)).1.1] at h
      contradiction
  have hnewbound (L : List (V n)) (hLn : L.Nodup) (hLs : L ⊆ A)
      (t : V n) (htU : t ∈ U) (htT : t ∈ T) (htL : t ∉ L) :
      cost L c' < c t := by
    have hinj := private_inj (fun u hu' => (hu.2.2 u hu').1)
    have hnmap := nodup_map_on L g hLn
      (fun a ha b hb he => hinj a (hAU (hLs ha)) b (hAU (hLs hb)) he)
    have hb := hbound t htT (L.map g) hnmap
      (fun e he => by
        obtain ⟨u,hu',rfl⟩ := List.mem_map.1 he
        exact hns u (hLs hu'))
      (fun e he => by
        obtain ⟨u,hu',rfl⟩ := List.mem_map.1 he
        exact (hu.2.2 u (hAU (hLs hu'))).1.2 t htU
          (fun h => htL (h ▸ hu')))
    simpa [cost_map, c'] using hb
  have hsplit := cost_split O (fun t => hit x (f t)) c'
  have hUcost := cost_erase U x c' hxU
  have hbc := cost_le_pointwise B c' c hBcost
  have hUp : cost U c' ≤ c j + cost B c + cost A c' := by
    change cost A c' + cost B c' = cost O c' at hsplit
    change cost U c' = c' x + cost O c' at hUcost
    omega
  have hdecrease : cost U c' < cost T c := by
    by_cases hbe : B = []
    · have hAeq : A = O := by
        apply List.filter_eq_self.2
        intro t ht
        cases hh : hit x (f t)
        · have hb : t ∈ B := List.mem_filter.2 ⟨ht,by simp [hh]⟩
          simp [hbe] at hb
        · rfl
      have hUlen := htau U hu.2.1
      have hOlen := List.length_erase_of_mem hxU
      have hAlen : 2 ≤ A.length := by
        rw [hAeq]
        change 2 ≤ (U.erase x).length
        omega
      obtain ⟨t,ht⟩ := List.exists_mem_of_length_pos (show 0 < A.length by omega)
      have hlenA := List.length_erase_of_mem ht
      obtain ⟨u,huA⟩ := List.exists_mem_of_length_pos
        (show 0 < (A.erase t).length by omega)
      have hum := hAn.mem_erase_iff.1 huA
      have h₁ := hnewbound (A.erase t) (hAn.erase t) (fun _ h => List.mem_of_mem_erase h)
        t (hAU ht) (List.mem_of_mem_erase (hAT ht))
        (fun h => (hAn.mem_erase_iff.1 h).1 rfl)
      have h₂ := hnewbound (A.erase u) (hAn.erase u) (fun _ h => List.mem_of_mem_erase h)
        u (hAU hum.2) (List.mem_of_mem_erase (hAT hum.2))
        (fun h => (hAn.mem_erase_iff.1 h).1 rfl)
      have hs₁ := cost_erase A t c' ht
      have hs₂ := cost_erase A u c' hum.2
      have hsum : c' t + c' u ≤ cost A c' := by
        have hle := cost_le_of_subset [t,u] A c'
          (by simp [Ne.symm hum.1]) (by
            intro v hv
            simp at hv
            rcases hv with rfl | rfl
            · exact ht
            · exact hum.2)
        simpa using hle
      have hsumOld : c t + c u ≤ cost A c := by
        have hle := cost_le_of_subset [t,u] A c
          (by simp [Ne.symm hum.1]) (by
            intro v hv
            simp at hv
            rcases hv with rfl | rfl
            · exact ht
            · exact hum.2)
        simpa using hle
      have hnewOld := cost_le_of_subset A (T.erase j) c hAn hAT
      have hC := cost_erase T j c hj
      have h0 : cost B c = 0 := by simp [hbe]
      omega
    · obtain ⟨u,huB⟩ := List.exists_mem_of_length_pos
        (List.length_pos_iff.mpr hbe)
      have hnotA : u ∉ A := by
        intro hm
        have h₁ := (List.mem_filter.1 hm).2
        have h₂ := (List.mem_filter.1 huB).2
        simp [h₁] at h₂
      have hF := hnewbound A hAn (fun _ h => h) u (hBU huB)
        (List.mem_of_mem_erase (hBT huB)) hnotA
      have hmax := himax u (List.mem_of_mem_erase (hBT huB))
      have hiB : i ∉ B := by
        intro h
        have hf := (List.mem_filter.1 h).2
        simp [hxi] at hf
      have hjB : j ∉ B := fun h => (hg.1.mem_erase_iff.1 (hBT h)).1 rfl
      have hn : (j :: B).Nodup := List.nodup_cons.2 ⟨hjB,hBn⟩
      have hsub' : j :: B ⊆ T.erase i := by
        intro v hv
        rcases List.mem_cons.1 hv with rfl | hv
        · exact hg.1.mem_erase_iff.2 ⟨hji,hj⟩
        · refine hg.1.mem_erase_iff.2 ⟨?_,List.mem_of_mem_erase (hBT hv)⟩
          intro h; subst v; exact hiB hv
      have hle := cost_le_of_subset (j::B) (T.erase i) c hn hsub'
      have hC := cost_erase T i c hi
      simp only [cost_cons] at hle
      omega
  have hnot := hmin (U,g) hu
  change cost T c ≤ cost U c' at hnot
  omega

#print axioms weighted_private_transversal
#print axioms exists_good_within
#print axioms missing_bound

end Hypergraph

end WeightedTransversal1
