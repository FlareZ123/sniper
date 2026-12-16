import Std

/-! Literal incidence certificates for split graphs.
The target list is in reverse deletion order; witnesses need not be selected.
The two shores are disjoint types, with no row-row edges and all distinct
column-column edges. No finite-size or optimization oracle is assumed. -/
namespace SplitSentinel18

variable {R C : Type}

inductive Peel (M : R → C → Prop) : List C → Prop where
  | nil : Peel M []
  | cons {c cs} (r : R) (hit : M r c)
      (miss : ∀ d ∈ cs, ¬ M r d) (rest : Peel M cs) : Peel M (c :: cs)

def transpose (M : R → C → Prop) : C → R → Prop := fun c r => M r c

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

@[simp] theorem mem_cols {l : List (Sum C R)} {c : C} :
    c ∈ cols l ↔ Sum.inl c ∈ l := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp [ih]

@[simp] theorem mem_rows {l : List (Sum C R)} {r : R} :
    r ∈ rows l ↔ Sum.inr r ∈ l := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp [ih]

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
    | inl c => exact List.nodup_cons.mpr ⟨fun hm => hn (mem_cols.mp hm), ih ht⟩
    | inr r => exact ih ht

theorem length_cols_rows (l : List (Sum C R)) : l.length = (cols l).length + (rows l).length := by
  induction l with
  | nil => simp
  | cons x l ih => cases x <;> simp <;> omega

theorem peel_sublist {M : R → C → Prop} {l k} (h : Peel M l) (hk : k.Sublist l) : Peel M k := by
  induction hk with
  | slnil => exact .nil
  | cons a hk ih =>
    cases h with
    | cons r hit miss rest => exact ih rest
  | cons_cons a hk ih =>
    cases h with
    | cons r hit miss rest => exact .cons r hit (fun d hd => miss d (hk.subset hd)) (ih rest)

-- A nodup list contained in a singleton is empty or that singleton.
theorem singleton_list {l : List C} (h : l.Nodup) (c : C) (hc : ∀ d ∈ l, d = c) : l = [] ∨ l = [c] := by
  cases l with
  | nil => exact Or.inl rfl
  | cons a l =>
    have he : a = c := hc a (by simp)
    subst a
    cases l with
    | nil => exact Or.inr rfl
    | cons b l =>
      have hb : b = c := hc b (by simp)
      subst b
      simp at h

theorem peel_rows {M : R → C → Prop} {l : List (Sum C R)}
    (h : Peel (adj M) l) : Peel (transpose M) (rows l) := by
  induction h with
  | nil => exact .nil
  | @cons v l w hit miss rest ih =>
    cases v with
    | inl c => exact ih
    | inr r =>
      cases w with
      | inr s => exact False.elim hit
      | inl c =>
        exact .cons c hit (fun s hs => miss (.inr s) (mem_rows.mp hs)) ih

-- All column projections are peelable, except possibly the last two columns.
-- In the exceptional case either one can be omitted, and the final column
-- has no incidence neighbor among *any* of the selected rows.
theorem column_dichotomy {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List (Sum C R)} (h : Peel (adj M) l) :
    Peel M (cols l) ∨ ∃ (p : List C) (c d : C),
      cols l = p ++ [c,d] ∧ Peel M (p ++ [c]) ∧ Peel M (p ++ [d]) ∧
      (∀ r ∈ rows l, ¬ M r d) := by
  induction h with
  | nil => exact Or.inl .nil
  | @cons v l w hit miss rest ih =>
    cases v with
    | inr r =>
      cases w with
      | inr s => exact False.elim hit
      | inl c =>
        have hall : ∀ d ∈ cols l, d = c := by
          intro d hd
          have hh := miss (.inl d) (mem_cols.mp hd)
          change ¬ (c ≠ d) at hh
          exact (Classical.not_not.mp hh).symm
        rcases singleton_list (nodup_cols (peel_nodup rest)) c hall with he | he
        · exact Or.inl (he ▸ Peel.nil)
        · obtain ⟨s,hs⟩ := nz c
          exact Or.inl (he ▸ Peel.cons s hs (by simp) Peel.nil)
    | inl c =>
      cases w with
      | inr r =>
        have hm : ∀ d ∈ cols l, ¬ M r d := fun d hd => miss (.inl d) (mem_cols.mp hd)
        rcases ih with hp | ⟨p,a,b,he,hpa,hpb,hun⟩
        · exact Or.inl (.cons r hit hm hp)
        · refine Or.inr ⟨c::p,a,b,by simp [he], ?_, ?_, hun⟩
          · apply Peel.cons r hit _ hpa
            intro d hd
            apply hm d
            rw [he]
            simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hd ⊢
            rcases hd with hd | hd
            · exact Or.inl hd
            · exact Or.inr (Or.inl hd)
          · apply Peel.cons r hit _ hpb
            intro d hd
            apply hm d
            rw [he]
            simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hd ⊢
            rcases hd with hd | hd
            · exact Or.inl hd
            · exact Or.inr (Or.inr hd)
      | inl d =>
        have hall : ∀ e ∈ cols l, e = d := by
          intro e he
          have hh := miss (.inl e) (mem_cols.mp he)
          change ¬ (d ≠ e) at hh
          exact (Classical.not_not.mp hh).symm
        obtain ⟨r,hr⟩ := nz c
        rcases singleton_list (nodup_cols (peel_nodup rest)) d hall with he | he
        · exact Or.inl (by simp [he]; exact .cons r hr (by simp) .nil)
        · obtain ⟨s,hs⟩ := nz d
          exact Or.inr ⟨[],c,d,by simp [he], .cons r hr (by simp) .nil,
            .cons s hs (by simp) .nil, fun a ha => miss (.inr a) (mem_rows.mp ha)⟩

-- A maximum peelable row list covers every nonzero column.
theorem maximum_rows_cover {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List R} (h : Peel (transpose M) l)
    (hm : ∀ k, Peel (transpose M) k → k.length ≤ l.length) :
    ∀ c, ∃ r ∈ l, M r c := by
  intro c
  by_cases hh : ∃ r ∈ l, M r c
  · exact hh
  · exfalso
    obtain ⟨r,hr⟩ := nz c
    have hmiss : ∀ s ∈ l, ¬ M s c := fun s hs hsc => hh ⟨s,hs,hsc⟩
    have hnew : Peel (transpose M) (r::l) := .cons c hr hmiss h
    have hb := hm _ hnew
    simp at hb
    omega

-- If the selected rows cover all columns, the exceptional case is impossible.
theorem covered_columns_peel {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List (Sum C R)} (h : Peel (adj M) l)
    (cov : ∀ c, ∃ r ∈ rows l, M r c) : Peel M (cols l) := by
  rcases column_dichotomy nz h with hp | ⟨p,c,d,he,hc,hd,hu⟩
  · exact hp
  · obtain ⟨r,hr,hit⟩ := cov d
    exact False.elim (hu r hr hit)

-- Every independently peelable pair of shore supports is legal on the split graph.
theorem product_peel {M : R → C → Prop} {cs : List C} {rs : List R}
    (hc : Peel M cs) (hr : Peel (transpose M) rs) :
    Peel (adj M) (cs.map Sum.inl ++ rs.map Sum.inr) := by
  induction hc with
  | nil =>
    simp only [List.map_nil, List.nil_append]
    induction hr with
    | nil => exact .nil
    | cons c hit miss rest ih =>
      simp only [List.map_cons]
      apply Peel.cons (.inl c) hit _ ih
      intro v hv
      obtain ⟨r,hr,hv⟩ := List.mem_map.mp hv
      subst v
      exact miss r hr
  | cons r hit miss rest ih =>
    simp only [List.map_cons, List.cons_append]
    apply Peel.cons (.inr r) hit _ ih
    intro v hv
    rcases List.mem_append.mp hv with h | h
    · obtain ⟨d,hd,hv⟩ := List.mem_map.mp h
      subst v
      exact miss d hd
    · obtain ⟨s,hs,hv⟩ := List.mem_map.mp h
      subst v
      exact fun hh => hh

-- Exact cardinality bound and the only possible unbalanced optimal split.
theorem split_rank_bound {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    (rb : ∀ k, Peel (transpose M) k → k.length ≤ u)
    {l : List (Sum C R)} (h : Peel (adj M) l) : l.length ≤ 2*u := by
  have hr := peel_rows h
  have rle := rb _ hr
  have he := length_cols_rows l
  rcases column_dichotomy nz h with hp | ⟨p,c,d,eq,hc,hd,hu⟩
  · have cle := cb _ hp
    omega
  · have cle := cb _ hc
    simp only [List.length_append, List.length_cons, List.length_nil] at cle
    have re : (rows l).length ≠ u := by
      intro hre
      have hm : ∀ k, Peel (transpose M) k → k.length ≤ (rows l).length := by
        intro k hk; rw [hre]; exact rb _ hk
      obtain ⟨r,hrm,hit⟩ := maximum_rows_cover nz hr hm d
      exact hu r hrm hit
    rw [eq] at he
    simp only [List.length_append, List.length_cons, List.length_nil] at he
    omega

theorem split_optimal_dichotomy {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    (rb : ∀ k, Peel (transpose M) k → k.length ≤ u)
    {l : List (Sum C R)} (h : Peel (adj M) l) (opt : l.length = 2*u) :
    (Peel M (cols l) ∧ (cols l).length = u ∧
       Peel (transpose M) (rows l) ∧ (rows l).length = u) ∨
    ((cols l).length = u+1 ∧ (rows l).length+1 = u ∧
       ∃ (p : List C) (c d : C), cols l = p ++ [c,d] ∧
         Peel M (p ++ [c]) ∧ Peel M (p ++ [d]) ∧ (∀ r ∈ rows l, ¬ M r d)) := by
  have hr := peel_rows h
  have rle := rb _ hr
  have he := length_cols_rows l
  rcases column_dichotomy nz h with hp | ⟨p,c,d,eq,hc,hd,hu⟩
  · have cle := cb _ hp
    exact Or.inl ⟨hp,by omega,hr,by omega⟩
  · have cle := cb _ hc
    simp only [List.length_append, List.length_cons, List.length_nil] at cle
    have re : (rows l).length ≠ u := by
      intro hre
      have hm : ∀ k, Peel (transpose M) k → k.length ≤ (rows l).length := by
        intro k hk; rw [hre]; exact rb _ hk
      obtain ⟨r,hrm,hit⟩ := maximum_rows_cover nz hr hm d
      exact hu r hrm hit
    have hcc : (cols l).length = p.length+2 := by rw [eq]; simp
    exact Or.inr ⟨by omega,by omega,p,c,d,eq,hc,hd,hu⟩

-- Abstract sentinel certificate: mandatory columns in every maximum peelable
-- list, and sufficiently large row lists contain a universal-to-old sentinel.
-- The two deletions in the exception force both residual columns to be old.
theorem sentinel_eliminates_exception {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    (rb : ∀ k, Peel (transpose M) k → k.length ≤ u)
    (specialC : C → Prop) (specialR : R → Prop)
    (mandatory : ∀ k, Peel M k → k.length = u → ∀ c, specialC c → c ∈ k)
    (mustRow : ∀ k, Peel (transpose M) k → k.length+1 = u → ∃ r ∈ k, specialR r)
    (hitOld : ∀ r c, specialR r → ¬ specialC c → M r c)
    {l : List (Sum C R)} (h : Peel (adj M) l) (opt : l.length = 2*u) :
    Peel M (cols l) ∧ (cols l).length = u ∧
    Peel (transpose M) (rows l) ∧ (rows l).length = u := by
  rcases split_optimal_dichotomy nz u cb rb h opt with ok | ⟨hc,hr,p,a,b,eq,hpa,hpb,hu⟩
  · exact ok
  · have hnod := nodup_cols (peel_nodup h)
    rw [eq] at hnod
    have hbnot : b ∉ p ++ [a] := by
      have h := List.nodup_append.mp hnod
      intro hm
      rcases List.mem_append.mp hm with hm | hm
      · exact h.2.2 b hm b (by simp) rfl
      · simp at hm
        have hn := h.2.1
        rw [hm] at hn
        simp at hn
    have hlen : (p ++ [a]).length = u := by
      rw [eq] at hc
      simp at hc ⊢
      omega
    have hbOld : ¬ specialC b := fun hs => hbnot (mandatory _ hpa hlen b hs)
    obtain ⟨r,hm,hs⟩ := mustRow _ (peel_rows h) hr
    exact False.elim (hu r hm (hitOld r b hs hbOld))


-- Transpose duality is a reversed triangular certificate, not an assumption
-- about equality of row and column ranks.
theorem transpose_extension {M : R → C → Prop} {cs : List C} (h : Peel M cs)
    (rs : List R) (avoid : ∀ c ∈ cs, ∀ r ∈ rs, ¬ M r c)
    (hr : Peel (transpose M) rs) :
    ∃ ws : List R, ws.length = cs.length ∧ Peel (transpose M) (ws ++ rs) := by
  induction h generalizing rs with
  | nil => exact ⟨[],rfl,hr⟩
  | @cons c cs r hit miss rest ih =>
    have hp : Peel (transpose M) (r::rs) := .cons c hit (avoid c (by simp)) hr
    have ha : ∀ d ∈ cs, ∀ s ∈ r::rs, ¬ M s d := by
      intro d hd s hs
      rcases List.mem_cons.mp hs with he | hm
      · subst s; exact miss d hd
      · exact avoid d (List.mem_cons_of_mem _ hd) s hm
    obtain ⟨ws,hlen,hws⟩ := ih (r::rs) ha hp
    refine ⟨ws ++ [r],by simp [hlen],?_⟩
    simpa [List.append_assoc] using hws

theorem transpose_rank {M : R → C → Prop} {cs : List C} (h : Peel M cs) :
    ∃ rs : List R, rs.length = cs.length ∧ Peel (transpose M) rs := by
  obtain ⟨ws,hl,hw⟩ := transpose_extension h [] (by simp) .nil
  exact ⟨ws,hl,by simpa using hw⟩

theorem nodup_rows {l : List (Sum C R)} (h : l.Nodup) : (rows l).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    cases x with
    | inl c => exact ih ht
    | inr r => exact List.nodup_cons.mpr ⟨fun hm => hn (mem_rows.mp hm), ih ht⟩

def augment (M : R → C → Prop) : Sum R Bool → Sum C Bool → Prop
  | .inl r, .inl c => M r c
  | .inl _, .inr _ => False
  | .inr _, .inl _ => True
  | .inr a, .inr b => a = b

theorem augment_project_columns {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List (Sum C Bool)} (h : Peel (augment M) l) : Peel M (cols l) := by
  induction h with
  | nil => exact .nil
  | @cons c cs r hit miss rest ih =>
    cases c with
    | inr b => exact ih
    | inl c =>
      cases r with
      | inl r => exact .cons r hit (fun d hd => miss (.inl d) (mem_cols.mp hd)) ih
      | inr b =>
        have he : cols cs = [] := by
          cases hx : cols cs with
          | nil => rfl
          | cons d ds => exact False.elim (miss (.inl d) (mem_cols.mp (by simp [hx])) trivial)
        obtain ⟨s,hs⟩ := nz c
        simp [he]
        exact .cons s hs (by simp) .nil

theorem augment_project_rows {M : R → C → Prop}
    {l : List (Sum R Bool)} (h : Peel (transpose (augment M)) l) : Peel (transpose M) (cols l) := by
  induction h with
  | nil => exact .nil
  | @cons r rs c hit miss rest ih =>
    cases r with
    | inr b => exact ih
    | inl r =>
      cases c with
      | inr b => exact False.elim hit
      | inl c => exact .cons c hit (fun s hs => miss (.inl s) (mem_cols.mp hs)) ih

theorem bool_list_bound {l : List Bool} (h : l.Nodup) : l.length ≤ 2 := by
  have hs : l ⊆ [false,true] := by intro x hx; cases x <;> simp
  have hle := h.length_le_of_subset hs
  simpa using hle

theorem bool_list_full {l : List Bool} (h : l.Nodup) (hl : l.length = 2) (b : Bool) : b ∈ l := by
  by_cases hb : b ∈ l
  · exact hb
  · have hs : l ⊆ [!b] := by
      intro a ha
      cases a <;> cases b <;> simp_all
    have := h.length_le_of_subset hs
    simp at this
    omega

theorem augment_columns_bound {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    {l : List (Sum C Bool)} (h : Peel (augment M) l) : l.length ≤ u+2 := by
  have h1 := cb _ (augment_project_columns nz h)
  have h2 := bool_list_bound (nodup_rows (peel_nodup h))
  have h3 := length_cols_rows l
  omega

theorem augment_rows_bound {M : R → C → Prop}
    (u : Nat) (rb : ∀ k, Peel (transpose M) k → k.length ≤ u)
    {l : List (Sum R Bool)} (h : Peel (transpose (augment M)) l) : l.length ≤ u+2 := by
  have h1 := rb _ (augment_project_rows h)
  have h2 := bool_list_bound (nodup_rows (peel_nodup h))
  have h3 := length_cols_rows l
  omega

theorem augment_column_attainment {M : R → C → Prop} {cs : List C} (h : Peel M cs) :
    Peel (augment M) (cs.map Sum.inl ++ [Sum.inr false, Sum.inr true]) := by
  induction h with
  | nil =>
    simp
    exact .cons (.inr false) rfl (by simp [augment]) (.cons (.inr true) rfl (by simp) .nil)
  | cons r hit miss rest ih =>
    simp only [List.map_cons,List.cons_append]
    apply Peel.cons (.inl r) hit _ ih
    intro d hd
    rcases List.mem_append.mp hd with hd | hd
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp hd
      subst d
      exact miss c hc
    · rcases List.mem_cons.mp hd with he | he
      · subst d; exact fun h => h
      · simp at he
        subst d; exact fun h => h

theorem augment_row_attainment {M : R → C → Prop} {rs : List R} (h : Peel (transpose M) rs) :
    Peel (transpose (augment M)) ([Sum.inr false, Sum.inr true] ++ rs.map Sum.inl) := by
  have hh : Peel (transpose (augment M)) (rs.map Sum.inl) := by
    induction h with
    | nil => exact .nil
    | cons c hit miss rest ih =>
      apply Peel.cons (.inl c) hit _ ih
      intro d hd
      obtain ⟨r,hr,he⟩ := List.mem_map.mp hd
      subst d
      exact miss r hr
  refine Peel.cons (M := transpose (augment M)) (c := .inr false) (.inr false) (by rfl) ?_ ?_
  · intro d hd
    rcases List.mem_cons.mp hd with he | he
    · subst d; simp [transpose,augment]
    · obtain ⟨r,hr,he⟩ := List.mem_map.mp he
      subst d; exact fun h => h
  · refine Peel.cons (M := transpose (augment M)) (c := .inr true) (.inr true) (by rfl) ?_ hh
    intro d hd
    obtain ⟨r,hr,he⟩ := List.mem_map.mp hd
    subst d; exact fun h => h

theorem augment_mandatory_columns {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    {l : List (Sum C Bool)} (h : Peel (augment M) l) (hl : l.length = u+2) (b : Bool) :
    Sum.inr b ∈ l := by
  have h1 := cb _ (augment_project_columns nz h)
  have h2 := bool_list_bound (nodup_rows (peel_nodup h))
  have h3 := length_cols_rows l
  have h4 : (rows l).length = 2 := by omega
  exact mem_rows.mp (bool_list_full (nodup_rows (peel_nodup h)) h4 b)

theorem augment_must_row {M : R → C → Prop}
    (u : Nat) (rb : ∀ k, Peel (transpose M) k → k.length ≤ u)
    {l : List (Sum R Bool)} (h : Peel (transpose (augment M)) l) (hl : l.length+1 = u+2) :
    ∃ b : Bool, Sum.inr b ∈ l := by
  have h1 := rb _ (augment_project_rows h)
  have h2 := length_cols_rows l
  have h3 : 0 < (rows l).length := by omega
  cases he : rows l with
  | nil => simp [he] at h3
  | cons b bs => exact ⟨b,mem_rows.mp (by simp [he])⟩

-- Concrete all-order theorem. The bound u is the actual column rank: a
-- maximal certificate attaining u suffices; transpose duality supplies both
-- row bounds. Both sentinel ranks are u+2, and every split optimum balances.
theorem concrete_sentinel {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u) (att : ∃ k, Peel M k ∧ k.length = u) :
    (∀ l, Peel (adj (augment M)) l → l.length ≤ 2*(u+2)) ∧
    (∃ l, Peel (adj (augment M)) l ∧ l.length = 2*(u+2)) ∧
    (∀ l, Peel (adj (augment M)) l → l.length = 2*(u+2) →
       Peel (augment M) (cols l) ∧ (cols l).length = u+2 ∧
       Peel (transpose (augment M)) (rows l) ∧ (rows l).length = u+2) := by
  have rb : ∀ k, Peel (transpose M) k → k.length ≤ u := by
    intro k hk
    obtain ⟨cs,he,hc⟩ := transpose_rank hk
    rw [← he]
    exact cb _ hc
  have ac : ∀ k, Peel (augment M) k → k.length ≤ u+2 := fun _ h => augment_columns_bound nz u cb h
  have ar : ∀ k, Peel (transpose (augment M)) k → k.length ≤ u+2 := fun _ h => augment_rows_bound u rb h
  have an : ∀ c, ∃ r, augment M r c := by
    intro c
    cases c with
    | inl c => exact ⟨.inr false,trivial⟩
    | inr b => exact ⟨.inr b,rfl⟩
  constructor
  · intro l hl; exact split_rank_bound an (u+2) ac ar hl
  constructor
  · obtain ⟨cs,hcs,he⟩ := att
    obtain ⟨rs,hrlen,hrs⟩ := transpose_rank hcs
    have hc := augment_column_attainment hcs
    have hr := augment_row_attainment hrs
    refine ⟨_,product_peel hc hr,?_⟩
    simp [he,hrlen]
    omega
  · intro l hl opt
    apply sentinel_eliminates_exception an (u+2) ac ar
      (fun c => ∃ b, c = Sum.inr b) (fun r => ∃ b, r = Sum.inr b) _ _ _ hl opt
    · intro k hk hlen c hc
      obtain ⟨b,rfl⟩ := hc
      exact augment_mandatory_columns nz u cb hk hlen b
    · intro k hk hlen
      obtain ⟨b,hb⟩ := augment_must_row u rb hk hlen
      exact ⟨.inr b,hb, b,rfl⟩
    · intro r c hr hc
      obtain ⟨b,rfl⟩ := hr
      cases c with
      | inl c => exact trivial
      | inr d => exact False.elim (hc ⟨d,rfl⟩)


-- Ordinary zero forcing in white-target order. At each step the witness
-- is not among the still-white targets (including the current target).
inductive Force (A : C → C → Prop) : List C → Prop where
  | nil : Force A []
  | cons {c cs} (w : C) (hit : A w c) (miss : ∀ d ∈ cs, ¬ A w d)
      (blue : w ∉ c::cs) (rest : Force A cs) : Force A (c::cs)

theorem force_peel {A : C → C → Prop} {l} (h : Force A l) : Peel A l := by
  induction h with
  | nil => exact .nil
  | cons w hit miss blue rest ih => exact .cons w hit miss ih

theorem force_columns {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    {l : List (Sum C R)} (h : Force (adj M) l) : Peel M (cols l) := by
  induction h with
  | nil => exact .nil
  | @cons v l w hit miss blue rest ih =>
    cases v with
    | inr r => exact ih
    | inl c =>
      cases w with
      | inr r => exact .cons r hit (fun d hd => miss (.inl d) (mem_cols.mp hd)) ih
      | inl d =>
        have he : cols l = [] := by
          cases hx : cols l with
          | nil => rfl
          | cons e es =>
            have hm := mem_cols.mp (show e ∈ cols l by simp [hx])
            have hm2 := miss (.inl e) hm
            change ¬ (d ≠ e) at hm2
            have eq := Classical.not_not.mp hm2
            subst e
            exact False.elim (blue (List.mem_cons_of_mem _ hm))
        obtain ⟨r,hr⟩ := nz c
        simp [he]
        exact .cons r hr (by simp) .nil

def duplicate (M : R → C → Prop) : (R × Bool) → C → Prop := fun r c => M r.1 c

theorem duplicate_cols_up {M : R → C → Prop} {l} (h : Peel M l) : Peel (duplicate M) l := by
  induction h with
  | nil => exact .nil
  | cons r hit miss rest ih => exact .cons (r,false) hit miss ih

theorem duplicate_cols_down {M : R → C → Prop} {l} (h : Peel (duplicate M) l) : Peel M l := by
  induction h with
  | nil => exact .nil
  | cons r hit miss rest ih => exact .cons r.1 hit miss ih

theorem duplicate_rows_down {M : R → C → Prop} {l} (h : Peel (transpose (duplicate M)) l) :
    Peel (transpose M) (l.map Prod.fst) := by
  induction h with
  | nil => exact .nil
  | cons c hit miss rest ih =>
    simp only [List.map_cons]
    apply Peel.cons (M := transpose M) c _ _ ih
    · exact hit
    · intro r hr
      obtain ⟨s,hs,eq⟩ := List.mem_map.mp hr
      subst r
      exact miss s hs

theorem duplicate_rows_up {M : R → C → Prop} {l} (h : Peel (transpose M) l) (f : R → Bool) :
    Peel (transpose (duplicate M)) (l.map (fun r => (r,f r))) := by
  induction h with
  | nil => exact .nil
  | cons c hit miss rest ih =>
    simp only [List.map_cons]
    apply Peel.cons (M := transpose (duplicate M)) c _ _ ih
    · exact hit
    · intro r hr
      obtain ⟨s,hs,eq⟩ := List.mem_map.mp hr
      subst r
      exact miss s hs

theorem blue_copy {M : R → C → Prop} {rs} (h : Peel (transpose (duplicate M)) rs) (r : R) :
    ∃ b : Bool, (r,b) ∉ rs := by
  by_cases hb : (r,false) ∈ rs
  · refine ⟨true,?_⟩
    intro ht
    have hn := peel_nodup (duplicate_rows_down h)
    have he : ∀ (l : List (R × Bool)), (r,false) ∈ l → (r,true) ∈ l →
        ¬ (l.map Prod.fst).Nodup := by
      intro l
      induction l with
      | nil => simp
      | cons s l ih =>
        intro hf ht hn
        have hn2 := List.nodup_cons.mp hn
        rcases List.mem_cons.mp hf with h1 | h1
        · subst s
          have hmem : r ∈ l.map Prod.fst := List.mem_map.mpr ⟨(r,true),by simpa using ht,rfl⟩
          exact hn2.1 hmem
        · rcases List.mem_cons.mp ht with h2 | h2
          · subst s
            have hmem : r ∈ l.map Prod.fst := List.mem_map.mpr ⟨(r,false),h1,rfl⟩
            exact hn2.1 hmem
          · exact ih h1 h2 hn2.2
    exact he rs hb ht hn
  · exact ⟨false,hb⟩

-- Literal ordinary-force product, with just row duplication (not a
-- complete graph of interchangeable columns or an unrestricted witness rule).
theorem duplicate_force_product {M : R → C → Prop} {cs : List C} {rs : List (R × Bool)}
    (hc : Peel (duplicate M) cs) (hr : Peel (transpose (duplicate M)) rs) :
    Force (adj (duplicate M)) (cs.map Sum.inl ++ rs.map Sum.inr) := by
  induction hc with
  | nil =>
    simp only [List.map_nil,List.nil_append]
    induction hr with
    | nil => exact .nil
    | cons c hit miss rest ih =>
      simp only [List.map_cons]
      apply Force.cons (.inl c) hit _ _ ih
      · intro v hv
        obtain ⟨r,hr,he⟩ := List.mem_map.mp hv
        subst v
        exact miss r hr
      · simp
  | cons r hit miss rest ih =>
    obtain ⟨b,hb⟩ := blue_copy hr r.1
    simp only [List.map_cons,List.cons_append]
    apply Force.cons (.inr (r.1,b)) hit _ _ ih
    · intro v hv
      rcases List.mem_append.mp hv with h | h
      · obtain ⟨d,hd,he⟩ := List.mem_map.mp h
        subst v
        exact miss d hd
      · obtain ⟨s,hs,he⟩ := List.mem_map.mp h
        subst v
        exact fun h => h
    · simp [hb]

theorem map_sum_mem_left {cs : List C} {rs : List R} {c : C} :
    Sum.inl c ∈ cs.map Sum.inl ++ rs.map Sum.inr ↔ c ∈ cs := by simp

theorem map_sum_mem_right {cs : List C} {rs : List R} {r : R} :
    Sum.inr r ∈ cs.map Sum.inl ++ rs.map Sum.inr ↔ r ∈ rs := by simp

-- All maximal ordinary white sets on row-doubled split graphs have two
-- independently maximal shore certificates, and all such pairs occur.
theorem duplicate_force_exact {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u) (att : ∃ k, Peel M k ∧ k.length = u) :
    (∀ l, Force (adj (duplicate M)) l → l.length ≤ 2*u) ∧
    (∃ l, Force (adj (duplicate M)) l ∧ l.length = 2*u) ∧
    (∀ l, Force (adj (duplicate M)) l → l.length = 2*u →
       Peel (duplicate M) (cols l) ∧ (cols l).length = u ∧
       Peel (transpose (duplicate M)) (rows l) ∧ (rows l).length = u) := by
  have rb : ∀ k, Peel (transpose M) k → k.length ≤ u := by
    intro k hk
    obtain ⟨cs,he,hc⟩ := transpose_rank hk
    rw [← he]
    exact cb _ hc
  have dn : ∀ c, ∃ r, duplicate M r c := by
    intro c; obtain ⟨r,hr⟩ := nz c; exact ⟨(r,false),hr⟩
  have bounds : ∀ l, Force (adj (duplicate M)) l → (cols l).length ≤ u ∧ (rows l).length ≤ u := by
    intro l hl
    have hc := cb _ (duplicate_cols_down (force_columns dn hl))
    have hr := rb _ (duplicate_rows_down (peel_rows (force_peel hl)))
    simpa using And.intro hc hr
  constructor
  · intro l hl
    have hh := bounds l hl
    have he := length_cols_rows l
    omega
  constructor
  · obtain ⟨cs,hcs,he⟩ := att
    obtain ⟨rs,hrlen,hrs⟩ := transpose_rank hcs
    have hf := duplicate_force_product (duplicate_cols_up hcs) (duplicate_rows_up hrs (fun _ => false))
    refine ⟨_,hf,?_⟩
    simp [he,hrlen]
    omega
  · intro l hl opt
    obtain ⟨hc,hr⟩ := bounds l hl
    have he := length_cols_rows l
    exact ⟨force_columns dn hl,by omega,peel_rows (force_peel hl),by omega⟩

-- End-to-end equality of the optimal-support families after the concrete
-- sentinel augmentation and row duplication. The right-hand list is an
-- ordinary force order of exactly the same selected vertices.
theorem sentinel_force_same_support {M : R → C → Prop} (nz : ∀ c, ∃ r, M r c)
    (u : Nat) (cb : ∀ k, Peel M k → k.length ≤ u)
    {l : List (Sum (Sum C Bool) (Sum R Bool × Bool))}
    (h : Peel (adj (duplicate (augment M))) l) (opt : l.length = 2*(u+2)) :
    ∃ k, Force (adj (duplicate (augment M))) k ∧ k.length = l.length ∧
      (∀ v, v ∈ k ↔ v ∈ l) := by
  have rb : ∀ k, Peel (transpose M) k → k.length ≤ u := by
    intro k hk
    obtain ⟨cs,he,hc⟩ := transpose_rank hk
    rw [← he]; exact cb _ hc
  have ac : ∀ k, Peel (duplicate (augment M)) k → k.length ≤ u+2 :=
    fun _ h => augment_columns_bound nz u cb (duplicate_cols_down h)
  have ar : ∀ k, Peel (transpose (duplicate (augment M))) k → k.length ≤ u+2 := by
    intro k hk
    have h1 := augment_rows_bound u rb (duplicate_rows_down hk)
    simpa using h1
  have an : ∀ c, ∃ r, duplicate (augment M) r c := by
    intro c
    cases c with
    | inl c => exact ⟨(.inr false,false),trivial⟩
    | inr b => exact ⟨(.inr b,false),rfl⟩
  have hp := sentinel_eliminates_exception an (u+2) ac ar
      (fun c => ∃ b, c = Sum.inr b) (fun r => ∃ b, r.1 = Sum.inr b) ?_ ?_ ?_ h opt
  · refine ⟨(cols l).map Sum.inl ++ (rows l).map Sum.inr,
      duplicate_force_product hp.1 hp.2.2.1,by simp [length_cols_rows l],?_⟩
    intro v
    cases v with
    | inl c => simp
    | inr r => simp
  · intro k hk hlen c hc
    obtain ⟨b,rfl⟩ := hc
    exact augment_mandatory_columns nz u cb (duplicate_cols_down hk) hlen b
  · intro k hk hlen
    have hm : (k.map Prod.fst).length+1 = u+2 := by simpa using hlen
    obtain ⟨b,hb⟩ := augment_must_row u rb (duplicate_rows_down hk) hm
    obtain ⟨r,hr,he⟩ := List.mem_map.mp hb
    exact ⟨r,hr,b,he⟩
  · intro r c hr hc
    obtain ⟨b,hb⟩ := hr
    cases c with
    | inl c => simp [duplicate,hb,augment]
    | inr d => exact False.elim (hc ⟨d,rfl⟩)

#print axioms duplicate_force_product
#print axioms duplicate_force_exact
#print axioms sentinel_force_same_support
#print axioms transpose_rank
#print axioms concrete_sentinel
#print axioms augment_column_attainment
#print axioms augment_row_attainment
#print axioms peel_nodup
#print axioms column_dichotomy
#print axioms maximum_rows_cover
#print axioms covered_columns_peel
#print axioms product_peel
#print axioms split_rank_bound
#print axioms split_optimal_dichotomy
#print axioms sentinel_eliminates_exception
end SplitSentinel18
