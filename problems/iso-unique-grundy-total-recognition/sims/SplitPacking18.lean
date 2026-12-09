import Std

/-! Exact forcing certificates on arbitrary split incidence graphs.
The target list contains all initially white vertices, in force order.
Peel is the analogous total-Grundy reverse-deletion certificate. -/
namespace SplitPacking18
variable {R C V : Type}

inductive Peel (M : R → C → Prop) : List C → Prop where
  | nil : Peel M []
  | cons {c cs} (r : R) (hit : M r c)
      (miss : ∀ d ∈ cs, ¬ M r d) (rest : Peel M cs) : Peel M (c :: cs)

inductive Force (A : V → V → Prop) : List V → Prop where
  | nil : Force A []
  | cons {v vs} (w : V) (hit : A w v) (miss : ∀ x ∈ vs, ¬ A w x)
      (blue : w ∉ v::vs) (rest : Force A vs) : Force A (v::vs)

def tr (M : R → C → Prop) : C → R → Prop := fun c r => M r c

def restr (M : R → C → Prop) (P : R → Prop) : R → C → Prop := fun r c => M r c ∧ P r

def adj (M : R → C → Prop) : Sum C R → Sum C R → Prop
  | .inl c, .inl d => c ≠ d
  | .inl c, .inr r => M r c
  | .inr r, .inl c => M r c
  | .inr _, .inr _ => False

@[simp] def cols : List (Sum C R) → List C
  | [] => []
  | .inl c :: l => c :: cols l
  | .inr _ :: l => cols l

@[simp] def rows : List (Sum C R) → List R
  | [] => []
  | .inl _ :: l => rows l
  | .inr r :: l => r :: rows l

@[simp] theorem mem_cols {l : List (Sum C R)} {c : C} : c ∈ cols l ↔ Sum.inl c ∈ l := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp [ih]

@[simp] theorem mem_rows {l : List (Sum C R)} {r : R} : r ∈ rows l ↔ Sum.inr r ∈ l := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp [ih]

theorem lengths (l : List (Sum C R)) : l.length = (cols l).length + (rows l).length := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp <;> omega

theorem peel_nodup {M : R → C → Prop} {l} (h : Peel M l) : l.Nodup := by
  induction h with
  | nil => simp
  | cons r hit miss rest ih => exact List.nodup_cons.mpr ⟨fun hm => miss _ hm hit, ih⟩

theorem nodup_cols {l : List (Sum C R)} (h : l.Nodup) : (cols l).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    cases x with
    | inl c => exact List.nodup_cons.mpr ⟨fun hm => hn (mem_cols.mp hm),ih ht⟩
    | inr r => exact ih ht

theorem force_peel {A : V → V → Prop} {l} (h : Force A l) : Peel A l := by
  induction h with
  | nil => exact .nil
  | cons w hit miss blue rest ih => exact .cons w hit miss ih

theorem peel_rows {M : R → C → Prop} {l : List (Sum C R)}
    (h : Peel (adj M) l) : Peel (tr M) (rows l) := by
  induction h with
  | nil => exact .nil
  | @cons v l w hit miss rest ih =>
    cases v with
    | inl c => exact ih
    | inr r =>
      cases w with
      | inr s => exact False.elim hit
      | inl c => exact .cons c hit (fun s hs => miss (.inr s) (mem_rows.mp hs)) ih

-- Triangular witnesses, with both shore orders explicit.
inductive Tri (M : R → C → Prop) : List R → List C → Prop where
  | nil : Tri M [] []
  | cons {r rs c cs} (hit : M r c) (miss : ∀ d ∈ cs, ¬ M r d)
      (rest : Tri M rs cs) : Tri M (r::rs) (c::cs)

theorem tri_len {M : R → C → Prop} {rs cs} (h : Tri M rs cs) : rs.length = cs.length := by
  induction h with
  | nil => rfl
  | cons _ _ _ ih => simp [ih]

theorem tri_peel {M : R → C → Prop} {rs cs} (h : Tri M rs cs) : Peel M cs := by
  induction h with
  | nil => exact .nil
  | cons hit miss rest ih => exact .cons _ hit miss ih

theorem peel_tri {M : R → C → Prop} {cs} (h : Peel M cs) : ∃ rs, Tri M rs cs := by
  induction h with
  | nil => exact ⟨[],.nil⟩
  | cons r hit miss rest ih =>
    obtain ⟨rs,hr⟩ := ih
    exact ⟨r::rs,.cons hit miss hr⟩

theorem tri_snoc {M : R → C → Prop} {rs cs} (h : Tri M rs cs)
    {r c} (hit : M r c) (miss : ∀ s ∈ rs, ¬ M s c) : Tri M (rs++[r]) (cs++[c]) := by
  induction h with
  | nil => exact .cons hit (by simp) .nil
  | @cons s ss d ds hd hm rest ih =>
    simp only [List.cons_append]
    apply Tri.cons hd _ (ih (fun t ht => miss t (by simp [ht])))
    intro e he
    rcases List.mem_append.mp he with he | he
    · exact hm e he
    · simp at he
      subst e
      exact miss s (by simp)

theorem tri_reverse {M : R → C → Prop} {rs cs} (h : Tri M rs cs) :
    Tri (tr M) cs.reverse rs.reverse := by
  induction h with
  | nil => exact .nil
  | @cons r rs c cs hit miss rest ih =>
    simp only [List.reverse_cons]
    exact tri_snoc ih hit (fun d hd => miss d (by simpa using hd))

theorem tri_restr_down {M : R → C → Prop} {P : R → Prop} {rs cs}
    (h : Tri (restr M P) rs cs) : Tri M rs cs ∧ ∀ r ∈ rs, P r := by
  induction h with
  | nil => exact ⟨.nil,by simp⟩
  | @cons r rs c cs hit miss rest ih =>
    refine ⟨.cons hit.1 (fun d hd hm => miss d hd ⟨hm,hit.2⟩) ih.1, ?_⟩
    intro s hs
    rcases List.mem_cons.mp hs with he | he
    · subst s; exact hit.2
    · exact ih.2 s he

theorem tri_restr_up {M : R → C → Prop} {P : R → Prop} {rs cs}
    (h : Tri M rs cs) (hp : ∀ r ∈ rs, P r) : Tri (restr M P) rs cs := by
  induction h with
  | nil => exact .nil
  | @cons r rs c cs hit miss rest ih =>
    exact .cons ⟨hit,hp r (by simp)⟩ (fun d hd hm => miss d hd hm.1)
      (ih (fun r hr => hp r (by simp [hr])))

theorem peel_dual_restr {M : R → C → Prop} {P : R → Prop} {cs}
    (h : Peel (restr M P) cs) : ∃ rs, Peel (tr M) rs ∧ rs.length = cs.length ∧ ∀ r ∈ rs, P r := by
  obtain ⟨rs,ht⟩ := peel_tri h
  obtain ⟨ht,hp⟩ := tri_restr_down ht
  exact ⟨rs.reverse,tri_peel (tri_reverse ht),by simpa using tri_len ht,
    fun r hr => hp r (by simpa using hr)⟩

theorem peel_dual_into {M : R → C → Prop} {P : R → Prop} {rs}
    (h : Peel (tr M) rs) (hp : ∀ r ∈ rs, P r) :
    ∃ cs, Peel (restr M P) cs ∧ cs.length = rs.length := by
  obtain ⟨cs,ht⟩ := peel_tri h
  have ht2 : Tri M rs.reverse cs.reverse := tri_reverse ht
  exact ⟨cs.reverse,tri_peel (tri_restr_up ht2 (fun r hr => hp r (by simpa using hr))),by simpa using tri_len ht⟩

-- A prefix whose witnesses avoid the suffix can be followed by its peeling.
theorem peel_append {M : R → C → Prop} {p q : List C}
    (hp : Peel (restr M (fun r => ∀ d ∈ q, ¬ M r d)) p) (hq : Peel M q) : Peel M (p++q) := by
  induction hp with
  | nil => exact hq
  | cons r hit miss rest ih =>
    apply Peel.cons r hit.1 _ ih
    intro d hd
    rcases List.mem_append.mp hd with hd | hd
    · exact fun hm => miss d hd ⟨hm,hit.2⟩
    · exact hit.2 d hd

-- Every ordinary forcing order on a split graph has the stated decomposition.
-- No nonzero-column hypothesis: the optional final clique force is literal.
theorem force_decomp {M : R → C → Prop} {l : List (Sum C R)} (h : Force (adj M) l) :
    Peel (tr M) (rows l) ∧
    (Peel (restr M (fun r => r ∉ rows l)) (cols l) ∨
      ∃ (p : List C) (b d : C), cols l = p++[b] ∧ d ≠ b ∧
        (∀ r ∈ rows l, ¬ M r d) ∧
        Peel (restr M (fun r => r ∉ rows l ∧ ¬ M r b)) p) := by
  induction h with
  | nil => exact ⟨.nil,Or.inl .nil⟩
  | @cons v l w hit miss blue rest ih =>
    cases v with
    | inr r =>
      cases w with
      | inr s => exact False.elim hit
      | inl c =>
        have he : cols l = [] := by
          cases hh : cols l with
          | nil => rfl
          | cons d ds =>
            have hd := mem_cols.mp (show d ∈ cols l by simp [hh])
            have hcd : c = d := Classical.not_not.mp (miss (.inl d) hd)
            subst d
            exact False.elim (blue (List.mem_cons_of_mem _ hd))
        exact ⟨.cons c hit (fun s hs => miss (.inr s) (mem_rows.mp hs)) ih.1,
          Or.inl (he ▸ Peel.nil)⟩
    | inl c =>
      cases w with
      | inr r =>
        have hb : r ∉ rows l := fun hr => blue (List.mem_cons_of_mem _ (mem_rows.mp hr))
        have hm : ∀ d ∈ cols l, ¬ M r d := fun d hd => miss (.inl d) (mem_cols.mp hd)
        refine ⟨ih.1,?_⟩
        rcases ih.2 with hp | ⟨p,b,d,he,hd,hav,hp⟩
        · exact Or.inl (.cons r ⟨hit,hb⟩ (fun e he hr => hm e he hr.1) hp)
        · refine Or.inr ⟨c::p,b,d,by simp [he],hd,hav,?_⟩
          apply Peel.cons r ⟨hit,hb,hm b (by simp [he])⟩ _ hp
          intro e hm2 hr
          exact hm e (by simp [he,hm2]) hr.1
      | inl d =>
        have he : cols l = [] := by
          cases hh : cols l with
          | nil => rfl
          | cons e es =>
            have hm := mem_cols.mp (show e ∈ cols l by simp [hh])
            have hde : d = e := Classical.not_not.mp (miss (.inl e) hm)
            subst e
            exact False.elim (blue (List.mem_cons_of_mem _ hm))
        exact ⟨ih.1,Or.inr ⟨[],c,d,by simp [he],hit,
          fun r hr => miss (.inr r) (mem_rows.mp hr),.nil⟩⟩

theorem row_force {M : R → C → Prop} {rs} (hr : Peel (tr M) rs) :
    Force (adj M) (rs.map Sum.inr) := by
  induction hr with
  | nil => exact .nil
  | cons c hit miss rest ih =>
    simp only [List.map_cons]
    apply Force.cons (.inl c) hit _ (by simp) ih
    intro v hv
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hv
    exact miss r hr

theorem prefix_force {M : R → C → Prop} {rs : List R} {p q : List C}
    (h : Peel (restr M (fun r => r ∉ rs ∧ ∀ d ∈ q, ¬ M r d)) p)
    (rest : Force (adj M) (q.map Sum.inl ++ rs.map Sum.inr)) :
    Force (adj M) ((p++q).map Sum.inl ++ rs.map Sum.inr) := by
  induction h with
  | nil => exact rest
  | cons r hit miss hp ih =>
    simp only [List.cons_append,List.map_cons]
    apply Force.cons (.inr r) hit.1 _ _ ih
    · intro v hv
      rcases List.mem_append.mp hv with hv | hv
      · obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hv
        rcases List.mem_append.mp hc with hc | hc
        · exact fun hm => miss c hc ⟨hm,hit.2⟩
        · exact hit.2.2 c hc
      · obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hv
        exact id
    · simp [hit.2.1]

theorem force_build_normal {M : R → C → Prop} {rs cs}
    (hr : Peel (tr M) rs) (hc : Peel (restr M (fun r => r ∉ rs)) cs) :
    Force (adj M) (cs.map Sum.inl ++ rs.map Sum.inr) := by
  have hp : Peel (restr M (fun r => r ∉ rs ∧ ∀ d ∈ ([] : List C), ¬ M r d)) cs := by
    simpa [restr] using hc
  simpa using prefix_force hp (show Force (adj M) (([] : List C).map Sum.inl ++ rs.map Sum.inr) by simpa using row_force hr)

theorem force_build_extra {M : R → C → Prop} {rs : List R} {p : List C} {b d : C}
    (hr : Peel (tr M) rs) (hd : d ≠ b) (hav : ∀ r ∈ rs, ¬ M r d)
    (hp : Peel (restr M (fun r => r ∉ rs ∧ ¬ M r b)) p) :
    Force (adj M) ((p++[b]).map Sum.inl ++ rs.map Sum.inr) := by
  have rest : Force (adj M) (([b] : List C).map Sum.inl ++ rs.map Sum.inr) := by
    simp only [List.map_cons,List.map_nil,List.cons_append,List.nil_append]
    apply Force.cons (.inl d) hd _ _ (row_force hr)
    · intro v hv
      obtain ⟨r,hm,rfl⟩ := List.mem_map.mp hv
      exact hav r hm
    · simp [hd]
  apply prefix_force _ rest
  simpa [restr] using hp

-- Exactly the same support, not merely the same cardinality, has a
-- column-first certificate in one of the two cases.
theorem force_support_exact {M : R → C → Prop} {l : List (Sum C R)}
    (h : Force (adj M) l) :
    Force (adj M) ((cols l).map Sum.inl ++ (rows l).map Sum.inr) := by
  obtain ⟨hr,hc⟩ := force_decomp h
  rcases hc with hc | ⟨p,b,d,he,hd,hav,hp⟩
  · exact force_build_normal hr hc
  · rw [he]
    exact force_build_extra hr hd hav hp

def Pack (M : R → C → Prop) (n : Nat) : Prop :=
  ∃ (a s : List R), Peel (tr M) a ∧ Peel (tr M) s ∧
    (∀ r ∈ s, r ∉ a) ∧ a.length+s.length = n

def ExtraPack (M : R → C → Prop) (n : Nat) : Prop :=
  ∃ (a s : List R) (b d : C), d ≠ b ∧ Peel (tr M) a ∧ Peel (tr M) s ∧
    (∀ r ∈ a, ¬ M r d) ∧ (∀ r ∈ s, r ∉ a ∧ ¬ M r b) ∧ a.length+s.length+1 = n

-- Attainable sizes of ordinary white supports, including isolated rows,
-- zero columns, a singleton clique, and an empty shore. This yields the
-- max-packing formula for finite graphs directly, with no optimization oracle.
theorem force_packing_iff {M : R → C → Prop} (n : Nat) :
    (∃ l, Force (adj M) l ∧ l.length = n) ↔ Pack M n ∨ ExtraPack M n := by
  constructor
  · rintro ⟨l,h,hlen⟩
    obtain ⟨hr,hc⟩ := force_decomp h
    have hl := lengths l
    rcases hc with hc | ⟨p,b,d,he,hd,hav,hp⟩
    · obtain ⟨s,hs,hsl,hsep⟩ := peel_dual_restr hc
      exact Or.inl ⟨rows l,s,hr,hs,hsep,by omega⟩
    · obtain ⟨s,hs,hsl,hsep⟩ := peel_dual_restr hp
      have hp_len : (cols l).length = p.length+1 := by rw [he]; simp
      exact Or.inr ⟨rows l,s,b,d,hd,hr,hs,hav,hsep,by omega⟩
  · intro h
    rcases h with ⟨a,s,ha,hs,hsep,hl⟩ | ⟨a,s,b,d,hd,ha,hs,hav,hsep,hl⟩
    · obtain ⟨cs,hcs,hcl⟩ := peel_dual_into hs hsep
      refine ⟨_,force_build_normal ha hcs,?_⟩
      simp
      omega
    · obtain ⟨p,hp,hpl⟩ := peel_dual_into hs hsep
      refine ⟨_,force_build_extra ha hd hav hp,?_⟩
      simp
      omega

-- Total deletion can use a still-selected clique witness. Its only
-- exceptional final pair has a prefix witnessed by rows avoiding BOTH.
theorem total_prefix {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List (Sum C R)} (h : Peel (adj M) l) :
    Peel M (cols l) ∨ ∃ (p : List C) (a b : C), cols l = p++[a,b] ∧ a ≠ b ∧
      (∀ r ∈ rows l, ¬ M r b) ∧ Peel (restr M (fun r => ¬ M r a ∧ ¬ M r b)) p := by
  induction h with
  | nil => exact Or.inl .nil
  | @cons v l w hit miss rest ih =>
    cases v with
    | inr r =>
      cases w with
      | inr s => exact False.elim hit
      | inl c =>
        cases he : cols l with
        | nil => exact Or.inl (he ▸ Peel.nil)
        | cons d ds =>
          have hd : d = c := (Classical.not_not.mp (miss (.inl d) (mem_cols.mp (by simp [he])))).symm
          subst d
          have hempty : ds = [] := by
            cases hds : ds with
            | nil => rfl
            | cons e es =>
              have hec : e = c := (Classical.not_not.mp (miss (.inl e) (mem_cols.mp (by simp [he,hds])))).symm
              subst e
              have hsub := nodup_cols (peel_nodup rest)
              simp [he,hds] at hsub
          obtain ⟨s,hs⟩ := nz c
          exact Or.inl (by simp [he,hempty]; exact .cons s hs (by simp) .nil)
    | inl c =>
      cases w with
      | inr r =>
        have hm : ∀ d ∈ cols l, ¬ M r d := fun d hd => miss (.inl d) (mem_cols.mp hd)
        rcases ih with hp | ⟨p,a,b,he,hd,hav,hp⟩
        · exact Or.inl (.cons r hit hm hp)
        · refine Or.inr ⟨c::p,a,b,by simp [he],hd,hav,?_⟩
          apply Peel.cons r ⟨hit,hm a (by simp [he]),hm b (by simp [he])⟩ _ hp
          intro d hd2 hmd
          exact hm d (by simp [he,hd2]) hmd.1
      | inl b =>
        cases he : cols l with
        | nil =>
          obtain ⟨r,hr⟩ := nz c
          exact Or.inl (by simp [he]; exact .cons r hr (by simp) .nil)
        | cons d ds =>
          have hd : d = b := (Classical.not_not.mp (miss (.inl d) (mem_cols.mp (by simp [he])))).symm
          subst d
          have hempty : ds = [] := by
            cases hds : ds with
            | nil => rfl
            | cons e es =>
              have heb : e = b := (Classical.not_not.mp (miss (.inl e) (mem_cols.mp (by simp [he,hds])))).symm
              subst e
              have hsub := nodup_cols (peel_nodup rest)
              simp [he,hds] at hsub
          exact Or.inr ⟨[],c,b,by simp [he,hempty],Ne.symm hit,
            fun r hr => miss (.inr r) (mem_rows.mp hr),.nil⟩

-- If the column projection exceeds the incidence rank bound, the final
-- pair must be genuine column twins, not just two removable alternatives.
theorem total_twin_necessary {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    {l : List (Sum C R)} (h : Peel (adj M) l) (hlen : (cols l).length = u+1) :
    ∃ a b : C, a ≠ b ∧ (∀ r, M r a ↔ M r b) ∧ ∀ r ∈ rows l, ¬ M r b := by
  rcases total_prefix nz h with hp | ⟨p,a,b,he,hd,hav,hp⟩
  · have := cb _ hp
    omega
  · refine ⟨a,b,hd,?_,hav⟩
    have hp_len : p.length+2 = u+1 := by rw [he] at hlen; simpa using hlen
    intro r
    constructor
    · intro hra
      by_cases hnb : M r b
      · exact hnb
      exfalso
      obtain ⟨s,hs⟩ := nz b
      have hh : Peel M [a,b] := .cons r hra (by simpa using hnb) (.cons s hs (by simp) .nil)
      have hp2 : Peel (restr M (fun r => ∀ d ∈ [a,b], ¬ M r d)) p := by
        simpa [restr] using hp
      have hbad := cb _ (peel_append hp2 hh)
      simp at hbad
      omega
    · intro hrb
      by_cases hna : M r a
      · exact hna
      exfalso
      obtain ⟨s,hs⟩ := nz a
      have hh : Peel M [b,a] := .cons r hrb (by simpa using hna) (.cons s hs (by simp) .nil)
      have hp2 : Peel (restr M (fun r => ∀ d ∈ [b,a], ¬ M r d)) p := by
        simpa [restr, and_comm] using hp
      have hbad := cb _ (peel_append hp2 hh)
      simp at hbad
      omega

theorem prefix_total {M : R → C → Prop} {rs : List R} {p q : List C}
    (h : Peel (restr M (fun r => ∀ d ∈ q, ¬ M r d)) p)
    (rest : Peel (adj M) (q.map Sum.inl ++ rs.map Sum.inr)) :
    Peel (adj M) ((p++q).map Sum.inl ++ rs.map Sum.inr) := by
  induction h with
  | nil => exact rest
  | cons r hit miss hp ih =>
    simp only [List.cons_append,List.map_cons]
    apply Peel.cons (.inr r) hit.1 _ ih
    intro v hv
    rcases List.mem_append.mp hv with hv | hv
    · obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hv
      rcases List.mem_append.mp hc with hc | hc
      · exact fun hm => miss c hc ⟨hm,hit.2⟩
      · exact hit.2 c hc
    · obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hv
      exact id

theorem total_twin_build {M : R → C → Prop} {a b : C} {rs : List R}
    (hd : a ≠ b) (ht : ∀ r, M r a ↔ M r b) (nz : ∃ r, M r b)
    (hr : Peel (tr M) rs) (hav : ∀ r ∈ rs, ¬ M r b) :
    ∃ p : List C, p.length = rs.length ∧
      Peel (adj M) ((p++[a,b]).map Sum.inl ++ rs.map Sum.inr) := by
  obtain ⟨p,hp,hlen⟩ := peel_dual_into hr (P := fun r => ¬ M r a ∧ ¬ M r b)
    (fun r hm => ⟨fun ha => hav r hm ((ht r).mp ha),hav r hm⟩)
  obtain ⟨r,hit⟩ := nz
  have tail : Peel (adj M) (([a,b] : List C).map Sum.inl ++ rs.map Sum.inr) := by
    simp only [List.map_cons,List.map_nil,List.cons_append,List.nil_append]
    refine Peel.cons (M := adj M) (c := Sum.inl a) (.inl b) (Ne.symm hd) ?_ ?_
    · intro v hv
      rcases List.mem_cons.mp hv with hv | hv
      · subst v; exact fun h => h rfl
      · obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hv
        exact hav s hs
    · apply Peel.cons (M := adj M) (c := Sum.inl b) (.inr r) hit _ (force_peel (row_force hr))
      intro v hv
      obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hv
      exact id
  exact ⟨p,hlen,prefix_total (by simpa [restr] using hp) tail⟩

theorem total_exception_iff {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u) :
    (∃ l, Peel (adj M) l ∧ l.length = 2*u ∧ (cols l).length = u+1) ↔
    ∃ (a b : C) (rs : List R), a ≠ b ∧ (∀ r, M r a ↔ M r b) ∧
      Peel (tr M) rs ∧ rs.length+1 = u ∧ (∀ r ∈ rs, ¬ M r b) := by
  constructor
  · rintro ⟨l,h,hl,hcl⟩
    obtain ⟨a,b,hd,ht,hav⟩ := total_twin_necessary nz u cb h hcl
    have he := lengths l
    exact ⟨a,b,rows l,hd,ht,peel_rows h,by omega,hav⟩
  · rintro ⟨a,b,rs,hd,ht,hr,hl,hav⟩
    obtain ⟨p,hpl,hp⟩ := total_twin_build hd ht (nz b) hr hav
    refine ⟨_,hp,?_,?_⟩
    · simp; omega
    · have hcols : ∀ (cs : List C) (rs : List R), cols (cs.map Sum.inl ++ rs.map Sum.inr) = cs := by
        intro cs rs
        induction cs with
        | nil => induction rs <;> simp_all
        | cons c cs ih => simp [ih]
      rw [hcols]
      simp
      omega

#print axioms force_decomp
#print axioms force_build_normal
#print axioms force_build_extra
#print axioms force_support_exact
#print axioms force_packing_iff
#print axioms total_twin_necessary
#print axioms total_twin_build
#print axioms total_exception_iff
end SplitPacking18
