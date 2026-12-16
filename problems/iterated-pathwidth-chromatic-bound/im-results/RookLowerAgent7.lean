import Std

/- Core-only formalization of starred iterated pathwidth for rook complements.
   Vertices are ordered pairs of natural numbers; finite graphs are represented
   by explicit finite vertex predicates. Adj is the induced rook-complement
   adjacency (both coordinates different). No finiteness axiom is used. -/
namespace Rook
abbrev Vertex := Nat × Nat
abbrev VertSet := Vertex → Prop

def Adj (x y : Vertex) : Prop := x.1 ≠ y.1 ∧ x.2 ≠ y.2

def Clique (V : VertSet) : Prop := ∀ x y, V x → V y → x ≠ y → Adj x y

structure Model (V : VertSet) where
  N : Nat
  lo : Vertex → Nat
  hi : Vertex → Nat
  valid : ∀ x, V x → lo x ≤ hi x ∧ hi x ≤ N
  edge : ∀ x y, V x → V y → Adj x y → lo x ≤ hi y ∧ lo y ≤ hi x

def Model.bag {V : VertSet} (I : Model V) (t : Nat) : VertSet :=
  fun x => V x ∧ I.lo x ≤ t ∧ t ≤ I.hi x

/-- `RankLE n V` means an interval-path recursive system of depth ≤ n,
    with complete induced leaves. This is the source's starred parameter.
    We explicitly allow a clique at any level. -/
def RankLE : Nat → VertSet → Prop
  | 0, V => Clique V
  | n+1, V => Clique V ∨ ∃ I : Model V, ∀ t, t ≤ I.N → RankLE n (I.bag t)

def Model.restrict {V W : VertSet} (I : Model V) (h : ∀ x, W x → V x) : Model W where
  N := I.N
  lo := I.lo
  hi := I.hi
  valid := fun x hx => I.valid x (h x hx)
  edge := fun x y hx hy ha => I.edge x y (h x hx) (h y hy) ha

theorem rank_mono (n : Nat) (V W : VertSet) (h : ∀ x, W x → V x) :
    RankLE n V → RankLE n W := by
  induction n generalizing V W with
  | zero =>
    intro hv
    exact fun x y hx hy hn => hv x y (h x hx) (h y hy) hn
  | succ n ih =>
    intro hv
    rcases hv with hc | ⟨I, hi⟩
    · exact Or.inl (fun x y hx hy hn => hc x y (h x hx) (h y hy) hn)
    · refine Or.inr ⟨I.restrict h, ?_⟩
      intro t ht
      exact ih _ _ (fun x hx => ⟨h x hx.1, hx.2⟩) (hi t ht)

/-- An elementary least-number principle, proved by strong induction. -/
theorem exists_least (P : Nat → Prop) (n : Nat) (h : P n) :
    ∃ a, P a ∧ ∀ b, b < a → ¬P b := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsm : ∃ b, b < n ∧ P b
    · obtain ⟨b,hb,hp⟩ := hsm
      exact ih b hb hp
    · exact ⟨n,h,fun b hb hp => hsm ⟨b,hb,hp⟩⟩

def Two (V : VertSet) : Prop := ∃ x y, V x ∧ V y ∧ x ≠ y

def Unique (V : VertSet) : Prop := ∀ x y, V x → V y → x = y

theorem second_high (V : VertSet) (g : Vertex → Nat) (N : Nat)
    (bound : ∀ v, V v → g v ≤ N) (two : Two V) :
    ∃ A, A ≤ N ∧ Unique (fun v => V v ∧ A < g v) ∧
          Two (fun v => V v ∧ A ≤ g v) := by
  classical
  let P := fun a => Unique (fun v => V v ∧ a < g v)
  have hn : P N := by
    intro x y hx hy
    have := bound x hx.1
    omega
  obtain ⟨a,ha,hmin⟩ := exists_least P N hn
  have hab : a ≤ N := by
    by_cases h : a ≤ N
    · exact h
    · exact False.elim (hmin N (by omega) hn)
  refine ⟨a,hab,ha,?_⟩
  cases a with
  | zero =>
    obtain ⟨x,y,hx,hy,hxy⟩ := two
    exact ⟨x,y,⟨hx,Nat.zero_le _⟩,⟨hy,Nat.zero_le _⟩,hxy⟩
  | succ a =>
    have hp : ¬ P a := hmin a (by omega)
    by_cases h : Two (fun v => V v ∧ a+1 ≤ g v)
    · exact h
    · exfalso
      apply hp
      intro x y hx hy
      by_cases he : x = y
      · exact he
      · exact False.elim (h ⟨x,y,⟨hx.1,by omega⟩,⟨hy.1,by omega⟩,he⟩)

theorem second_low (V : VertSet) (g : Vertex → Nat) (N : Nat)
    (bound : ∀ v, V v → g v ≤ N) (two : Two V) :
    ∃ B, B ≤ N ∧ Unique (fun v => V v ∧ g v < B) ∧
          Two (fun v => V v ∧ g v ≤ B) := by
  obtain ⟨a,ha,hu,⟨x,y,hx,hy,hxy⟩⟩ :=
    second_high V (fun v => N - g v) N (by intro; omega) two
  refine ⟨N-a,by omega,?_,?_⟩
  · intro x y hx hy
    apply hu x y
    · exact ⟨hx.1,by have := bound x hx.1; omega⟩
    · exact ⟨hy.1,by have := bound y hy.1; omega⟩
  · exact ⟨x,y,⟨hx.1,by have := bound x hx.1; omega⟩,
            ⟨hy.1,by have := bound y hy.1; omega⟩,hxy⟩

theorem adjacent_to_early_late {V : VertSet} (I : Model V)
    {B A : Nat} {x e t : Vertex} (hx : V x) (he : V e) (ht : V t)
    (hae : Adj x e) (hat : Adj x t) (hE : I.hi e ≤ B) (hT : A ≤ I.lo t) :
    I.lo x ≤ B ∧ A ≤ I.hi x := by
  have h1 := I.edge x e hx he hae
  have h2 := I.edge x t hx ht hat
  omega

/-- The nonedge relation for distinct rook vertices is equality of a
    coordinate. The distinctness hypothesis is essential. -/
theorem nonedge_cases {x y : Vertex} (h : ¬ Adj x y) :
    x.1 = y.1 ∨ x.2 = y.2 := by
  unfold Adj at h
  by_cases h1 : x.1 = y.1
  · exact Or.inl h1
  · by_cases h2 : x.2 = y.2
    · exact Or.inr h2
    · exact False.elim (h ⟨h1,h2⟩)

theorem same_row_or_column_geometry {e₁ e₂ x : Vertex}
    (hr : e₁.1 = e₂.1) (hc : e₁.2 ≠ e₂.2)
    (h1 : ¬ Adj x e₁) (h2 : ¬ Adj x e₂) : x.1 = e₁.1 := by
  rcases nonedge_cases h1 with h | h
  · exact h
  · rcases nonedge_cases h2 with h' | h'
    · exact h'.trans hr.symm
    · exact False.elim (hc (h.symm.trans h'))

theorem same_column_geometry {e₁ e₂ x : Vertex}
    (hr : e₁.1 ≠ e₂.1) (hc : e₁.2 = e₂.2)
    (h1 : ¬ Adj x e₁) (h2 : ¬ Adj x e₂) : x.2 = e₁.2 := by
  rcases nonedge_cases h1 with h | h
  · rcases nonedge_cases h2 with h' | h'
    · exact False.elim (hr (h.symm.trans h'))
    · exact h'.trans hc.symm
  · exact h

theorem opposite_corner_geometry {e₁ e₂ x : Vertex}
    (hr : e₁.1 ≠ e₂.1) (hc : e₁.2 ≠ e₂.2)
    (h1 : ¬ Adj x e₁) (h2 : ¬ Adj x e₂) :
    x = (e₁.1,e₂.2) ∨ x = (e₂.1,e₁.2) := by
  rcases nonedge_cases h1 with h | h <;> rcases nonedge_cases h2 with h' | h'
  · exact False.elim (hr (h.symm.trans h'))
  · exact Or.inl (Prod.ext h h')
  · exact Or.inr (Prod.ext h' h)
  · exact False.elim (hc (h.symm.trans h'))


abbrev Match := Nat × Nat × Nat

def Match.rows (p : Match) : List Nat := [p.1,p.2.1]
def Match.col (p : Match) : Nat := p.2.2
def Match.first (p : Match) : Vertex := (p.1,p.2.2)
def Match.second (p : Match) : Vertex := (p.2.1,p.2.2)

def Match.has (p : Match) (v : Vertex) : Prop := v = p.first ∨ v = p.second

structure State where
  R : List Nat
  D : List Nat
  U : List Vertex
  M : List Match

def State.rowList (s : State) := s.R ++ s.U.map Prod.fst ++ s.M.flatMap Match.rows

def State.colList (s : State) := s.D ++ s.U.map Prod.snd ++ s.M.map Match.col

structure State.Good (s : State) : Prop where
  rowND : s.rowList.Nodup
  colND : s.colList.Nodup

def State.active (s : State) (c : Nat) : Prop := c ∈ s.D ∨ ∃ x ∈ s.U, x.2 = c

def State.paired (s : State) (v : Vertex) : Prop := ∃ p ∈ s.M, p.has v

def State.verts (s : State) (v : Vertex) : Prop :=
  (v.1 ∈ s.R ∧ s.active v.2) ∨ v ∈ s.U ∨ s.paired v

def F (r u : Nat) := min r ((r+u-2)/2)
def State.phi (s : State) := s.R.length + s.M.length + F s.R.length s.U.length

theorem nd_parts {s : State} (h : s.Good) :
  s.R.Nodup ∧ (s.U.map Prod.fst).Nodup ∧ (s.M.flatMap Match.rows).Nodup ∧
  s.D.Nodup ∧ (s.U.map Prod.snd).Nodup ∧ (s.M.map Match.col).Nodup := by
  have hr := h.rowND
  have hc := h.colND
  simp only [State.rowList, State.colList, List.nodup_append] at hr hc
  exact ⟨hr.1.1, hr.1.2.1, hr.2.1, hc.1.1, hc.1.2.1, hc.2.1⟩

theorem row_R_U {s : State} (h : s.Good) {r : Nat} {u : Vertex}
    (hr : r ∈ s.R) (hu : u ∈ s.U) : r ≠ u.1 := by
  have h' := h.rowND
  simp only [State.rowList, List.nodup_append] at h'
  exact h'.1.2.2 r hr _ (List.mem_map.mpr ⟨u,hu,rfl⟩)

theorem row_R_M {s : State} (h : s.Good) {r : Nat} {p : Match}
    (hr : r ∈ s.R) (hp : p ∈ s.M) : ∀ a ∈ p.rows, r ≠ a := by
  intro a ha
  have h' := h.rowND
  simp only [State.rowList, List.nodup_append] at h'
  exact h'.2.2 r (List.mem_append_left _ hr) a (List.mem_flatMap.mpr ⟨p,hp,ha⟩)

theorem row_U_M {s : State} (h : s.Good) {u : Vertex} {p : Match}
    (hu : u ∈ s.U) (hp : p ∈ s.M) : ∀ a ∈ p.rows, u.1 ≠ a := by
  intro a ha
  have h' := h.rowND
  simp only [State.rowList, List.nodup_append] at h'
  exact h'.2.2 u.1 (List.mem_append_right _ (List.mem_map.mpr ⟨u,hu,rfl⟩)) a
    (List.mem_flatMap.mpr ⟨p,hp,ha⟩)

theorem col_D_U {s : State} (h : s.Good) {d : Nat} {u : Vertex}
    (hd : d ∈ s.D) (hu : u ∈ s.U) : d ≠ u.2 := by
  have h' := h.colND
  simp only [State.colList, List.nodup_append] at h'
  exact h'.1.2.2 d hd _ (List.mem_map.mpr ⟨u,hu,rfl⟩)

theorem col_D_M {s : State} (h : s.Good) {d : Nat} {p : Match}
    (hd : d ∈ s.D) (hp : p ∈ s.M) : d ≠ p.col := by
  have h' := h.colND
  simp only [State.colList, List.nodup_append] at h'
  exact h'.2.2 d (List.mem_append_left _ hd) _ (List.mem_map.mpr ⟨p,hp,rfl⟩)

theorem col_U_M {s : State} (h : s.Good) {u : Vertex} {p : Match}
    (hu : u ∈ s.U) (hp : p ∈ s.M) : u.2 ≠ p.col := by
  have h' := h.colND
  simp only [State.colList, List.nodup_append] at h'
  exact h'.2.2 u.2 (List.mem_append_right _ (List.mem_map.mpr ⟨u,hu,rfl⟩)) _
    (List.mem_map.mpr ⟨p,hp,rfl⟩)

theorem map_nd_injective {α β : Type} {l : List α} {g : α → β}
    (h : (l.map g).Nodup) {x y : α} (hx : x ∈ l) (hy : y ∈ l) (he : g x = g y) : x = y := by
  obtain ⟨i,hi,hi'⟩ := List.mem_iff_getElem.mp hx
  obtain ⟨j,hj,hj'⟩ := List.mem_iff_getElem.mp hy
  have hiM : i < (l.map g).length := by simpa using hi
  have hjM : j < (l.map g).length := by simpa using hj
  have e : (l.map g)[i] = (l.map g)[j] := by simp [hi',hj',he]
  have hij := (List.Nodup.getElem_inj h).mp e
  subst j
  exact hi'.symm.trans hj'

theorem pair_row_disjoint {s : State} (h : s.Good) {p q : Match}
    (hp : p ∈ s.M) (hq : q ∈ s.M) {a : Nat} (ha : a ∈ p.rows)
    (hb : a ∈ q.rows) : p = q := by
  have hnd := (nd_parts h).2.2.1
  generalize s.M = l at hp hq hnd
  induction l with
  | nil => simp at hp
  | cons z zs ih =>
    simp only [List.flatMap_cons, List.nodup_append] at hnd
    simp only [List.mem_cons] at hp hq
    rcases hp with rfl | hp <;> rcases hq with rfl | hq
    · rfl
    · exact False.elim (hnd.2.2 a ha a (List.mem_flatMap.mpr ⟨q,hq,hb⟩) rfl)
    · exact False.elim (hnd.2.2 a hb a (List.mem_flatMap.mpr ⟨p,hp,ha⟩) rfl)
    · exact ih hp hq hnd.2.1

theorem pair_rows_ne {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M) : p.1 ≠ p.2.1 := by
  have hnd := (nd_parts h).2.2.1
  generalize s.M = l at hp hnd
  induction l with
  | nil => simp at hp
  | cons z zs ih =>
    simp only [List.flatMap_cons, List.nodup_append] at hnd
    rcases List.mem_cons.mp hp with rfl | hp
    · simpa [Match.rows] using hnd.1
    · exact ih hp hnd.2.1

theorem has_row_col {p : Match} {v : Vertex} (h : p.has v) : v.1 ∈ p.rows ∧ v.2 = p.col := by
  rcases h with rfl | rfl <;> simp [Match.first,Match.second,Match.rows,Match.col]

theorem pair_has_ne {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M) : p.first ≠ p.second := by
  intro e
  exact pair_rows_ne h hp (congrArg Prod.fst e)

theorem pair_has_vert {s : State} {p : Match} (hp : p ∈ s.M) {v : Vertex} (hv : p.has v) : s.verts v :=
  Or.inr (Or.inr ⟨p,hp,hv⟩)

theorem active_not_match {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M) : ¬ s.active p.col := by
  intro hc
  rcases hc with hd | ⟨u,hu,he⟩
  · exact col_D_M h hd hp rfl
  · exact col_U_M h hu hp he

theorem inactive_row_unique {s : State} (h : s.Good) {x y : Vertex} (hx : s.verts x) (hy : s.verts y)
    (hr : x.1 = y.1) (hn : x.1 ∉ s.R) : x = y := by
  rcases hx with hx | hx | ⟨p,hp,hxp⟩
  · exact False.elim (hn hx.1)
  · rcases hy with hy | hy | ⟨q,hq,hyq⟩
    · exact False.elim (hn (hr ▸ hy.1))
    · exact map_nd_injective (nd_parts h).2.1 hx hy hr
    · exact False.elim (row_U_M h hx hq y.1 (has_row_col hyq).1 hr)
  · rcases hy with hy | hy | ⟨q,hq,hyq⟩
    · exact False.elim (hn (hr ▸ hy.1))
    · exact False.elim (row_U_M h hy hp x.1 (has_row_col hxp).1 hr.symm)
    · have h' : x.1 ∈ q.rows := hr ▸ (has_row_col hyq).1
      have he := pair_row_disjoint h hp hq (has_row_col hxp).1 h'
      subst q
      exact Prod.ext hr ((has_row_col hxp).2.trans (has_row_col hyq).2.symm)

theorem active_row_of_two {s : State} (h : s.Good) {x y : Vertex} (hx : s.verts x) (hy : s.verts y)
    (hr : x.1 = y.1) (hn : x ≠ y) : x.1 ∈ s.R := by
  by_cases hm : x.1 ∈ s.R
  · exact hm
  · exact False.elim (hn (inactive_row_unique h hx hy hr hm))

theorem nonactive_column_pair {s : State} (_h : s.Good) {x : Vertex} (hx : s.verts x)
    (hn : ¬ s.active x.2) : s.paired x := by
  rcases hx with hx | hx | hx
  · exact False.elim (hn hx.2)
  · exact False.elim (hn (Or.inr ⟨x,hx,rfl⟩))
  · exact hx

theorem pair_nonadj {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M)
    {x y : Vertex} (hx : p.has x) (hy : s.verts y) (hn : ¬ Adj x y) : p.has y := by
  have hxv := has_row_col hx
  rcases hy with hy | hy | ⟨q,hq,hyq⟩
  · rcases nonedge_cases hn with hr | hc
    · exact False.elim (row_R_M h hy.1 hp _ hxv.1 hr.symm)
    · exact False.elim (active_not_match h hp (hxv.2 ▸ hc.symm ▸ hy.2))
  · rcases nonedge_cases hn with hr | hc
    · exact False.elim (row_U_M h hy hp _ hxv.1 hr.symm)
    · exact False.elim (col_U_M h hy hp (hc.symm.trans hxv.2))
  · have hyv := has_row_col hyq
    have he : p = q := by
      rcases nonedge_cases hn with hr | hc
      · exact pair_row_disjoint h hp hq hxv.1 (hr ▸ hyv.1)
      · exact map_nd_injective (nd_parts h).2.2.2.2.2 hp hq
          (hxv.2.symm.trans (hc.trans hyv.2))
    exact he ▸ hyq


/-- Generic deletion lemma: at most as many injective labels are removed
    as occur in the deletion list. -/
theorem filter_partition_length {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : p a <;> simp [h,ih] <;> omega

theorem label_filter_loss {α : Type} (l : List α) (g : α → Nat) (cs : List Nat)
    (h : (l.map g).Nodup) :
    l.length ≤ (l.filter (fun x => !cs.contains (g x))).length + cs.length := by
  let bad := l.filter (fun x => cs.contains (g x))
  have hnd : (bad.map g).Nodup := (List.Sublist.map g List.filter_sublist).nodup h
  have hsub : bad.map g ⊆ cs := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have hlen := hnd.length_le_of_subset hsub
  rw [List.length_map] at hlen
  have hpart := filter_partition_length (fun x => cs.contains (g x)) l
  change (bad.length) ≤ cs.length at hlen
  change bad.length + (l.filter (fun x => !cs.contains (g x))).length = l.length at hpart
  omega

theorem flatMap_sublist {α β : Type} (g : α → List β) {l₁ l₂ : List α}
    (h : l₁.Sublist l₂) : (l₁.flatMap g).Sublist (l₂.flatMap g) := by
  induction h with
  | slnil => exact List.Sublist.refl _
  | cons a h ih =>
    rw [List.flatMap_cons]
    exact ih.trans (List.sublist_append_right _ _)
  | cons_cons a h ih =>
    simp only [List.flatMap_cons]
    exact ih.append_left _

def State.cut (s : State) (cs : List Nat) : State :=
  ⟨s.R, s.D.filter (fun x => !cs.contains x), s.U.filter (fun x => !cs.contains x.2), s.M⟩

def State.dropMatch (s : State) (p : Match) : State := ⟨s.R,s.D,s.U,s.M.erase p⟩

def State.consumeFresh (s : State) (r d : Nat) : State :=
  ⟨s.R.erase r, s.D.erase d, (r,d)::s.U, s.M⟩

def State.consumeSingle (s : State) (r : Nat) (u : Vertex) : State :=
  ⟨s.R.erase r, s.D, s.U.erase u, (r,u.1,u.2)::s.M⟩

/-- Each cut is a genuine induced subgraph and preserves the state invariant. -/
theorem cut_good {s : State} (h : s.Good) (cs : List Nat) : (s.cut cs).Good := by
  constructor
  · apply List.Sublist.nodup _ h.rowND
    exact ((List.Sublist.map Prod.fst List.filter_sublist).append_left s.R).append_right _
  · apply List.Sublist.nodup _ h.colND
    exact ((List.filter_sublist).append (List.Sublist.map Prod.snd List.filter_sublist)).append_right _

theorem cut_verts {s : State} (cs : List Nat) {v : Vertex} (hv : (s.cut cs).verts v) :
    s.verts v ∧ (s.paired v ∨ v.2 ∉ cs) := by
  rcases hv with ⟨hr, hd | ⟨u,hu,he⟩⟩ | hu | hp
  · have h' := List.mem_filter.mp hd
    exact ⟨Or.inl ⟨hr,Or.inl h'.1⟩,Or.inr (by simpa using h'.2)⟩
  · have h' := List.mem_filter.mp hu
    exact ⟨Or.inl ⟨hr,Or.inr ⟨u,h'.1,he⟩⟩,Or.inr (by simpa [← he] using h'.2)⟩
  · have h' := List.mem_filter.mp hu
    exact ⟨Or.inr (Or.inl h'.1),Or.inr (by simpa using h'.2)⟩
  · exact ⟨Or.inr (Or.inr hp),Or.inl hp⟩

theorem dropMatch_good {s : State} (h : s.Good) (p : Match) : (s.dropMatch p).Good := by
  constructor
  · apply List.Sublist.nodup _ h.rowND
    exact (flatMap_sublist Match.rows List.erase_sublist).append_left _
  · apply List.Sublist.nodup _ h.colND
    exact (List.Sublist.map Match.col List.erase_sublist).append_left _

theorem dropMatch_verts {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M)
    {v : Vertex} (hv : (s.dropMatch p).verts v) : s.verts v ∧ ¬ p.has v := by
  have forb : ∀ {w}, p.has w → ¬ s.active w.2 := by
    intro w hw ha
    exact active_not_match h hp ((has_row_col hw).2 ▸ ha)
  rcases hv with hv | hv | ⟨q,hq,hqv⟩
  · exact ⟨Or.inl hv,fun hh => forb hh hv.2⟩
  · exact ⟨Or.inr (Or.inl hv),fun hh => forb hh (Or.inr ⟨v,hv,rfl⟩)⟩
  · have hqm : q ∈ s.M := List.mem_of_mem_erase hq
    have hne : q ≠ p := by
      intro he
      subst q
      have hm : s.M.Nodup := by
        -- Nodup of mapped columns implies nodup of the original list.
        have hnd := (nd_parts h).2.2.2.2.2
        generalize s.M = l at hnd ⊢
        induction l with
        | nil => simp
        | cons a l ih =>
          simp only [List.map_cons,List.nodup_cons] at hnd ⊢
          exact ⟨fun ha => hnd.1 (List.mem_map.mpr ⟨a,ha,rfl⟩),ih hnd.2⟩
      exact hm.not_mem_erase hq
    refine ⟨pair_has_vert hqm hqv,?_⟩
    intro hvp
    exact hne (map_nd_injective (nd_parts h).2.2.2.2.2 hqm hp
      ((has_row_col hqv).2.symm.trans (has_row_col hvp).2))

theorem consumeFresh_good {s : State} (h : s.Good) {r d : Nat} (hr : r ∈ s.R) (hd : d ∈ s.D) :
    (s.consumeFresh r d).Good := by
  constructor
  · have p := ((List.perm_cons_erase hr).append_right (s.U.map Prod.fst)).append_right
                (s.M.flatMap Match.rows)
    have p' : s.rowList.Perm (r :: ((s.R.erase r ++ s.U.map Prod.fst) ++ s.M.flatMap Match.rows)) := by
      simpa only [State.rowList,List.cons_append] using p
    have q : (s.consumeFresh r d).rowList.Perm
        (r :: ((s.R.erase r ++ s.U.map Prod.fst) ++ s.M.flatMap Match.rows)) := by
      simpa only [State.rowList,State.consumeFresh,List.map_cons,List.cons_append] using
        (List.perm_middle (a:=r) (l₁:=s.R.erase r) (l₂:=s.U.map Prod.fst)).append_right (s.M.flatMap Match.rows)
    exact q.nodup_iff.mpr (p'.nodup_iff.mp h.rowND)
  · have p := ((List.perm_cons_erase hd).append_right (s.U.map Prod.snd)).append_right
                (s.M.map Match.col)
    have p' : s.colList.Perm (d :: ((s.D.erase d ++ s.U.map Prod.snd) ++ s.M.map Match.col)) := by
      simpa only [State.colList,List.cons_append] using p
    have q : (s.consumeFresh r d).colList.Perm
        (d :: ((s.D.erase d ++ s.U.map Prod.snd) ++ s.M.map Match.col)) := by
      simpa only [State.colList,State.consumeFresh,List.map_cons,List.cons_append] using
        (List.perm_middle (a:=d) (l₁:=s.D.erase d) (l₂:=s.U.map Prod.snd)).append_right (s.M.map Match.col)
    exact q.nodup_iff.mpr (p'.nodup_iff.mp h.colND)

theorem consumeFresh_verts {s : State} (h : s.Good) {r d : Nat} (hr : r ∈ s.R) (hd : d ∈ s.D)
    {v : Vertex} (hv : (s.consumeFresh r d).verts v) :
    s.verts v ∧ (v.1 ≠ r ∨ v = (r,d)) := by
  rcases hv with ⟨hvr, hvc⟩ | hvs | ⟨p,hp,hpv⟩
  · have hvr' : v.1 ∈ s.R := List.mem_of_mem_erase hvr
    have hvne : v.1 ≠ r := fun he => (nd_parts h).1.not_mem_erase (he ▸ hvr)
    refine ⟨Or.inl ⟨hvr',?_⟩,Or.inl hvne⟩
    rcases hvc with hd' | ⟨u,hu,he⟩
    · exact Or.inl (List.mem_of_mem_erase hd')
    · rcases List.mem_cons.mp hu with rfl | hu
      · exact Or.inl (he ▸ hd)
      · exact Or.inr ⟨u,hu,he⟩
  · rcases List.mem_cons.mp hvs with rfl | hvs
    · exact ⟨Or.inl ⟨hr,Or.inl hd⟩,Or.inr rfl⟩
    · exact ⟨Or.inr (Or.inl hvs),Or.inl (row_R_U h hr hvs).symm⟩
  · exact ⟨pair_has_vert (s:=s) hp hpv,Or.inl (row_R_M h hr hp v.1 (has_row_col hpv).1).symm⟩

theorem consumeSingle_good {s : State} (h : s.Good) {r : Nat} {u : Vertex} (hr : r ∈ s.R) (hu : u ∈ s.U) :
    (s.consumeSingle r u).Good := by
  constructor
  · have p := ((List.perm_cons_erase hr).append ((List.perm_cons_erase hu).map Prod.fst)).append_right
                (s.M.flatMap Match.rows)
    have p' : s.rowList.Perm ((r :: s.R.erase r) ++ (u.1 :: (s.U.erase u).map Prod.fst) ++ s.M.flatMap Match.rows) := by
      simpa only [State.rowList,List.map_cons] using p
    have q : ((r :: s.R.erase r) ++ (u.1 :: (s.U.erase u).map Prod.fst) ++ s.M.flatMap Match.rows).Perm
        (r :: u.1 :: ((s.R.erase r ++ (s.U.erase u).map Prod.fst) ++ s.M.flatMap Match.rows)) := by
      simpa only [List.cons_append] using
        ((List.perm_middle (a:=u.1) (l₁:=s.R.erase r) (l₂:=(s.U.erase u).map Prod.fst)).append_right
          (s.M.flatMap Match.rows)).cons r
    have z : (s.consumeSingle r u).rowList.Perm
        (r :: u.1 :: ((s.R.erase r ++ (s.U.erase u).map Prod.fst) ++ s.M.flatMap Match.rows)) := by
      simpa only [State.rowList,State.consumeSingle,List.flatMap_cons,Match.rows,List.cons_append,List.append_assoc,List.nil_append] using
        (List.perm_append_comm_assoc (s.R.erase r ++ (s.U.erase u).map Prod.fst) [r,u.1] (s.M.flatMap Match.rows))
    exact z.nodup_iff.mpr ((p'.trans q).nodup_iff.mp h.rowND)
  · have p := (((List.perm_cons_erase hu).map Prod.snd).append_left s.D).append_right (s.M.map Match.col)
    have p' : s.colList.Perm (s.D ++ (u.2 :: (s.U.erase u).map Prod.snd) ++ s.M.map Match.col) := by
      simpa only [State.colList,List.map_cons] using p
    have z : (s.consumeSingle r u).colList.Perm (s.D ++ (u.2 :: (s.U.erase u).map Prod.snd) ++ s.M.map Match.col) := by
      simpa only [State.colList,State.consumeSingle,List.map_cons,Match.col,List.append_assoc,List.cons_append] using
        (List.perm_middle (a:=u.2) (l₁:=(s.U.erase u).map Prod.snd) (l₂:=s.M.map Match.col)).append_left s.D
    exact z.nodup_iff.mpr (p'.nodup_iff.mp h.colND)

theorem consumeSingle_verts {s : State} (h : s.Good) {r : Nat} {u : Vertex}
    (hr : r ∈ s.R) (hu : u ∈ s.U) {v : Vertex} (hv : (s.consumeSingle r u).verts v) :
    s.verts v ∧ (v.1 ≠ r ∨ v = (r,u.2)) := by
  rcases hv with ⟨hvr,hvc⟩ | hvs | ⟨p,hp,hpv⟩
  · have hvr' : v.1 ∈ s.R := List.mem_of_mem_erase hvr
    have hvne : v.1 ≠ r := fun he => (nd_parts h).1.not_mem_erase (he ▸ hvr)
    refine ⟨Or.inl ⟨hvr',?_⟩,Or.inl hvne⟩
    rcases hvc with hd' | ⟨w,hw,he⟩
    · exact Or.inl hd'
    · exact Or.inr ⟨w,List.mem_of_mem_erase hw,he⟩
  · have hv' : v ∈ s.U := List.mem_of_mem_erase hvs
    exact ⟨Or.inr (Or.inl hv'),Or.inl (row_R_U h hr hv').symm⟩
  · rcases List.mem_cons.mp hp with rfl | hp
    · rcases hpv with he | he
      · subst v
        exact ⟨Or.inl ⟨hr,Or.inr ⟨u,hu,rfl⟩⟩,Or.inr rfl⟩
      · have hv' : v = u := by simpa [Match.second] using he
        subst v
        exact ⟨Or.inr (Or.inl hu),Or.inl (row_R_U h hr hu).symm⟩
    · exact ⟨pair_has_vert (s:=s) hp hpv,Or.inl (row_R_M h hr hp v.1 (has_row_col hpv).1).symm⟩


/-- The two budgets are deliberately numerical, with no equality-history
    side condition. Both D and R+D can decrease by at most two per step. -/
structure Step (s t : State) : Prop where
  good : t.Good
  potential : s.phi ≤ t.phi + 1
  fresh : s.D.length ≤ t.D.length + 2
  total : s.R.length + s.D.length ≤ t.R.length + t.D.length + 2

theorem cut_step {s : State} (h : s.Good) (cs : List Nat) (hc : cs.length ≤ 2) : Step s (s.cut cs) := by
  have hd := label_filter_loss s.D id cs (by simpa using (nd_parts h).2.2.2.1)
  have hu := label_filter_loss s.U Prod.snd cs (nd_parts h).2.2.2.2.1
  have hud := List.length_filter_le (fun x : Vertex => !cs.contains x.2) s.U
  refine ⟨cut_good h cs,?_,?_,?_⟩
  · unfold State.phi F
    simp only [State.cut]
    omega
  · simpa only [State.cut,id_eq] using (show s.D.length ≤ (s.D.filter (fun x => !cs.contains (id x))).length+2 by omega)
  · simp only [State.cut]
    change s.D.length ≤ (s.D.filter (fun x => !cs.contains x)).length + cs.length at hd
    omega

theorem dropMatch_step {s : State} (h : s.Good) {p : Match} (hp : p ∈ s.M) : Step s (s.dropMatch p) := by
  refine ⟨dropMatch_good h p,?_,?_,?_⟩
  · simp only [State.phi,State.dropMatch,List.length_erase_of_mem hp]
    omega
  · simp [State.dropMatch]
  · simp [State.dropMatch]

theorem consumeFresh_step {s : State} (h : s.Good) {r d : Nat} (hr : r ∈ s.R) (hd : d ∈ s.D)
    (hu : s.U.length ≤ 2) : Step s (s.consumeFresh r d) := by
  have hr' := List.length_erase_of_mem hr
  have hd' := List.length_erase_of_mem hd
  have hpos : 0 < s.R.length := List.length_pos_iff.mpr (by intro he; simp [he] at hr)
  refine ⟨consumeFresh_good h hr hd,?_,?_,?_⟩
  · simp only [State.phi,State.consumeFresh,List.length_cons,hr',F]
    omega
  · simp only [State.consumeFresh,hd']
    omega
  · simp only [State.consumeFresh,hr',hd']
    omega

theorem consumeSingle_step {s : State} (h : s.Good) {r : Nat} {u : Vertex} (hr : r ∈ s.R) (hu : u ∈ s.U)
    (hU : 3 ≤ s.U.length) : Step s (s.consumeSingle r u) := by
  have hr' := List.length_erase_of_mem hr
  have hu' := List.length_erase_of_mem hu
  have hpos : 0 < s.R.length := List.length_pos_iff.mpr (by intro he; simp [he] at hr)
  refine ⟨consumeSingle_good h hr hu,?_,?_,?_⟩
  · simp only [State.phi,State.consumeSingle,List.length_cons,hr',hu',F]
    omega
  · simp [State.consumeSingle]
  · simp only [State.consumeSingle,hr']
    omega


theorem unique_cover {V : VertSet} (h : Unique V) :
    ∃ l : List Vertex, l.length ≤ 1 ∧ ∀ x, V x → x ∈ l := by
  classical
  by_cases hn : ∃ x, V x
  · obtain ⟨x,hx⟩ := hn
    exact ⟨[x],by simp,fun y hy => by simp [h y x hy hx]⟩
  · exact ⟨[],by simp,fun y hy => False.elim (hn ⟨y,hy⟩)⟩

theorem two_bad_cover {V W : VertSet} (hv : Unique V) (hw : Unique W) :
    ∃ l : List Vertex, l.length ≤ 2 ∧ ∀ x, V x ∨ W x → x ∈ l := by
  obtain ⟨a,ha,hA⟩ := unique_cover hv
  obtain ⟨b,hb,hB⟩ := unique_cover hw
  refine ⟨a++b,by simp; omega,?_⟩
  intro x hx
  rcases hx with hx | hx
  · exact List.mem_append_left _ (hA x hx)
  · exact List.mem_append_right _ (hB x hx)

theorem rectangle_two {s : State} (h : s.Good) (hr : 0 < s.R.length) (hd : 2 ≤ s.D.length) : Two s.verts := by
  obtain ⟨r,hrm⟩ := List.exists_mem_of_length_pos hr
  obtain ⟨a,ha⟩ := List.exists_mem_of_length_pos (show 0 < s.D.length by omega)
  have he : ∃ b ∈ s.D, b ≠ a := by
    classical
    by_cases h' : ∃ b ∈ s.D, b ≠ a
    · exact h'
    · have hsub : s.D ⊆ [a] := by
        intro b hb
        by_cases he : b = a
        · simpa [he]
        · exact False.elim (h' ⟨b,hb,he⟩)
      have hlen := (nd_parts h).2.2.2.1.length_le_of_subset hsub
      simp at hlen
      omega
  obtain ⟨b,hb,hba⟩ := he
  refine ⟨(r,a),(r,b),Or.inl ⟨hrm,Or.inl ha⟩,Or.inl ⟨hrm,Or.inl hb⟩,?_⟩
  intro hh
  exact hba (congrArg Prod.snd hh).symm

theorem active_of_vertex_on_row {s : State} (h : s.Good) {v : Vertex}
    (hv : s.verts v) (hr : v.1 ∈ s.R) : s.active v.2 := by
  rcases hv with hv | hv | ⟨p,hp,hpv⟩
  · exact hv.2
  · exact False.elim (row_R_U h hr hv rfl)
  · exact False.elim (row_R_M h hr hp v.1 (has_row_col hpv).1 rfl)

theorem pair_has_two_only {p : Match} {x y z : Vertex}
    (hx : p.has x) (hy : p.has y) (hz : p.has z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : False := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> rcases hz with rfl | rfl <;> contradiction

theorem active_col_of_three {s : State} (h : s.Good) {x y z : Vertex}
    (hx : s.verts x) (hy : s.verts y) (hz : s.verts z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hcy : x.2 = y.2) (hcz : x.2 = z.2) : s.active x.2 := by
  classical
  by_cases ha : s.active x.2
  · exact ha
  · obtain ⟨p,hp,hxp⟩ := nonactive_column_pair h hx ha
    have hyp := pair_nonadj h hp hxp hy (fun hh => hh.2 hcy)
    have hzp := pair_nonadj h hp hxp hz (fun hh => hh.2 hcz)
    exact False.elim (pair_has_two_only hxp hyp hzp hxy hxz hyz)

theorem cut_active_cols {s : State} (h : s.Good) (cs : List Nat)
    (ha : ∀ c ∈ cs, s.active c) {v : Vertex} (hv : (s.cut cs).verts v) :
    s.verts v ∧ v.2 ∉ cs := by
  obtain ⟨hv',hh⟩ := cut_verts cs hv
  refine ⟨hv',?_⟩
  rcases hh with ⟨p,hp,hpv⟩ | hn
  · intro hm
    exact active_not_match h hp ((has_row_col hpv).2 ▸ ha v.2 hm)
  · exact hn

theorem candidate_meets {V : VertSet} (I : Model V) (i : Nat) (cs : List Nat)
    (hnd : cs.Nodup) (h3 : 3 ≤ cs.length) (hv : ∀ c ∈ cs, V (i,c))
    (A B : Nat) (hA : Unique (fun v => V v ∧ A < I.lo v))
    (hB : Unique (fun v => V v ∧ I.hi v < B)) :
    ∃ c ∈ cs, I.lo (i,c) ≤ A ∧ B ≤ I.hi (i,c) := by
  classical
  by_cases h : ∃ c ∈ cs, I.lo (i,c) ≤ A ∧ B ≤ I.hi (i,c)
  · exact h
  · obtain ⟨bad,hbad,hcover⟩ := two_bad_cover hA hB
    have hsub : cs ⊆ bad.map Prod.snd := by
      intro c hc
      have hcV := hv c hc
      have hnot : ¬ (I.lo (i,c) ≤ A ∧ B ≤ I.hi (i,c)) := fun hh => h ⟨c,hc,hh⟩
      have hfail : (V (i,c) ∧ A < I.lo (i,c)) ∨ (V (i,c) ∧ I.hi (i,c) < B) := by
        by_cases hl : A < I.lo (i,c)
        · exact Or.inl ⟨hcV,hl⟩
        · exact Or.inr ⟨hcV,by by_cases hr : I.hi (i,c) < B; exact hr; exact False.elim (hnot ⟨by omega,by omega⟩)⟩
      exact List.mem_map.mpr ⟨(i,c),hcover _ hfail,rfl⟩
    have hlen := hnd.length_le_of_subset hsub
    rw [List.length_map] at hlen
    omega

theorem diff_row_adj_pair {x a b : Vertex} (hr : a.1 = b.1) (hc : a.2 ≠ b.2)
    (hx : x.1 ≠ a.1) : Adj x a ∨ Adj x b := by
  by_cases h : x.2 = a.2
  · exact Or.inr ⟨fun h' => hx (h'.trans hr.symm),fun h' => hc (h.symm.trans h')⟩
  · exact Or.inl ⟨hx,h⟩

theorem diff_col_adj_pair {x a b : Vertex} (hr : a.1 ≠ b.1) (hc : a.2 = b.2)
    (hx : x.2 ≠ a.2) : Adj x a ∨ Adj x b := by
  by_cases h : x.1 = a.1
  · exact Or.inr ⟨fun h' => hr (h.symm.trans h'),fun h' => hx (h'.trans hc.symm)⟩
  · exact Or.inl ⟨h,hx⟩

theorem distinct_rows_adj_pair {x a b : Vertex} (hr : a.1 ≠ b.1)
    (hca : x.2 ≠ a.2) (hcb : x.2 ≠ b.2) : Adj x a ∨ Adj x b := by
  by_cases h : x.1 = a.1
  · exact Or.inr ⟨fun h' => hr (h.symm.trans h'),hcb⟩
  · exact Or.inl ⟨h,hca⟩

theorem window_from_pairs {V : VertSet} (I : Model V) {A B : Nat} {e₁ e₂ t₁ t₂ x : Vertex}
    (he₁ : V e₁) (he₂ : V e₂) (ht₁ : V t₁) (ht₂ : V t₂) (hx : V x)
    (he₁B : I.hi e₁ ≤ B) (he₂B : I.hi e₂ ≤ B) (ht₁A : A ≤ I.lo t₁) (ht₂A : A ≤ I.lo t₂)
    (ha : Adj x e₁ ∨ Adj x e₂) (hb : Adj x t₁ ∨ Adj x t₂) :
    I.lo x ≤ B ∧ A ≤ I.hi x := by
  constructor
  · rcases ha with ha | ha
    · exact Nat.le_trans (I.edge x e₁ hx he₁ ha).1 he₁B
    · exact Nat.le_trans (I.edge x e₂ hx he₂ ha).1 he₂B
  · rcases hb with hb | hb
    · exact Nat.le_trans ht₁A (I.edge x t₁ hx ht₁ hb).2
    · exact Nat.le_trans ht₂A (I.edge x t₂ hx ht₂ hb).2

theorem nonadj_of_split {V : VertSet} (I : Model V) {A B : Nat} {e t : Vertex}
    (he : V e) (ht : V t) (hE : I.hi e ≤ B) (hT : A ≤ I.lo t) (hBA : B < A) :
    ¬ Adj t e := by
  intro ha
  have := I.edge t e ht he ha
  omega

theorem disjoint_of_split {V : VertSet} (I : Model V) {A B : Nat} {e t : Vertex}
    (he : V e) (hE : I.hi e ≤ B) (hT : A ≤ I.lo t) (hBA : B < A) : e ≠ t := by
  intro hh
  subst t
  have := (I.valid e he).1
  omega

/-- The row-split case can consume a row using either a fresh column or an
    existing singleton column, according to the potential rule. -/
theorem row_window_step {s : State} (h : s.Good) (I : Model s.verts)
    {i A B : Nat} (hr : i ∈ s.R) (hf : 3 ≤ s.D.length)
    (hA : A ≤ I.N) (hB : B ≤ A)
    (hlo : Unique (fun v => s.verts v ∧ A < I.lo v))
    (hhi : Unique (fun v => s.verts v ∧ I.hi v < B))
    (hcover : ∀ v, s.verts v → v.1 ≠ i → I.lo v ≤ B ∧ A ≤ I.hi v) :
    ∃ t ≤ I.N, ∃ s', Step s s' ∧ ∀ v, s'.verts v → I.bag t v := by
  by_cases hu : s.U.length ≤ 2
  · obtain ⟨c,hc,hl,hh⟩ := candidate_meets I i s.D (nd_parts h).2.2.2.1 hf
      (fun c hc => Or.inl ⟨hr,Or.inl hc⟩) A B hlo hhi
    let t := max B (I.lo (i,c))
    have htA : t ≤ A := by dsimp [t]; omega
    have htv : t ≤ I.hi (i,c) := by
      have := (I.valid (i,c) (Or.inl ⟨hr,Or.inl hc⟩)).1
      dsimp [t]; omega
    refine ⟨t,by omega,s.consumeFresh i c,consumeFresh_step h hr hc hu,?_⟩
    intro v hv
    obtain ⟨hv',hvrow⟩ := consumeFresh_verts h hr hc hv
    refine ⟨hv',?_⟩
    rcases hvrow with hn | rfl
    · have hh' := hcover v hv' hn
      dsimp [t]; omega
    · dsimp [t] at *; omega
  · have hlen : 3 ≤ (s.U.map Prod.snd).length := by rw [List.length_map]; omega
    obtain ⟨c,hc,hl,hh⟩ := candidate_meets I i (s.U.map Prod.snd) (nd_parts h).2.2.2.2.1 hlen
      (fun c hc => Or.inl ⟨hr,Or.inr (List.mem_map.mp hc)⟩) A B hlo hhi
    obtain ⟨u,hu',rfl⟩ := List.mem_map.mp hc
    let t := max B (I.lo (i,u.2))
    have htA : t ≤ A := by dsimp [t]; omega
    have htv : t ≤ I.hi (i,u.2) := by
      have := (I.valid (i,u.2) (Or.inl ⟨hr,Or.inr ⟨u,hu',rfl⟩⟩)).1
      dsimp [t]; omega
    refine ⟨t,by omega,s.consumeSingle i u,consumeSingle_step h hr hu' (by omega),?_⟩
    intro v hv
    obtain ⟨hv',hvrow⟩ := consumeSingle_verts h hr hu' hv
    refine ⟨hv',?_⟩
    rcases hvrow with hn | rfl
    · have hh' := hcover v hv' hn
      dsimp [t]; omega
    · dsimp [t] at *; omega


theorem common_window_step {s : State} (h : s.Good) (I : Model s.verts)
    {A B : Nat} (hA : A ≤ I.N) (hAB : A ≤ B)
    (hlo : Unique (fun v => s.verts v ∧ A < I.lo v))
    (hhi : Unique (fun v => s.verts v ∧ I.hi v < B)) :
    ∃ t ≤ I.N, ∃ s', Step s s' ∧ ∀ v, s'.verts v → I.bag t v := by
  classical
  let missing := fun v => s.verts v ∧ (I.hi v < A ∨ A < I.lo v)
  have hmn : ∀ x y, missing x → missing y → ¬ Adj x y := by
    intro x y hx hy ha
    rcases hx.2 with hx' | hx' <;> rcases hy.2 with hy' | hy'
    · have he := hhi x y ⟨hx.1,by omega⟩ ⟨hy.1,by omega⟩
      exact ha.1 (congrArg Prod.fst he)
    · have := (I.edge x y hx.1 hy.1 ha).2
      omega
    · have := (I.edge x y hx.1 hy.1 ha).1
      omega
    · have he := hlo x y ⟨hx.1,hx'⟩ ⟨hy.1,hy'⟩
      exact ha.1 (congrArg Prod.fst he)
  by_cases hp : ∃ v, missing v ∧ s.paired v
  · obtain ⟨x,hx,p,hp,hxp⟩ := hp
    refine ⟨A,hA,s.dropMatch p,dropMatch_step h hp,?_⟩
    intro v hv
    obtain ⟨hv',hvn⟩ := dropMatch_verts h hp hv
    refine ⟨hv',?_⟩
    by_cases hm : missing v
    · exact False.elim (hvn (pair_nonadj h hp hxp hv' (hmn x v hx hm)))
    · have hh : ¬ (I.hi v < A ∨ A < I.lo v) := fun he => hm ⟨hv',he⟩
      omega
  · obtain ⟨bad,hbad,hcov⟩ := two_bad_cover hlo hhi
    let cs := bad.map Prod.snd
    have hcs : cs.length ≤ 2 := by simpa [cs] using hbad
    refine ⟨A,hA,s.cut cs,cut_step h cs hcs,?_⟩
    intro v hv
    obtain ⟨hv',hvn⟩ := cut_verts cs hv
    refine ⟨hv',?_⟩
    by_cases hm : missing v
    · have hnotpair : ¬ s.paired v := fun hh => hp ⟨v,hm,hh⟩
      have hn : v.2 ∉ cs := hvn.resolve_left hnotpair
      apply False.elim
      apply hn
      apply List.mem_map.mpr
      refine ⟨v,hcov v ?_,rfl⟩
      rcases hm.2 with he | hl
      · exact Or.inr ⟨hm.1,by omega⟩
      · exact Or.inl ⟨hm.1,hl⟩
    · have hh : ¬ (I.hi v < A ∨ A < I.lo v) := fun he => hm ⟨hv',he⟩
      omega

theorem split_window_step {s : State} (h : s.Good) (I : Model s.verts)
    {A B : Nat} (hA : A ≤ I.N) (hBA : B < A) (hf : 3 ≤ s.D.length)
    (hlo : Unique (fun v => s.verts v ∧ A < I.lo v))
    (hhi : Unique (fun v => s.verts v ∧ I.hi v < B))
    (hE : Two (fun v => s.verts v ∧ I.hi v ≤ B))
    (hT : Two (fun v => s.verts v ∧ A ≤ I.lo v)) :
    ∃ t ≤ I.N, ∃ s', Step s s' ∧ ∀ v, s'.verts v → I.bag t v := by
  obtain ⟨e₁,e₂,he₁,he₂,hEne⟩ := hE
  obtain ⟨t₁,t₂,ht₁,ht₂,hTne⟩ := hT
  have hn11 := nonadj_of_split I he₁.1 ht₁.1 he₁.2 ht₁.2 hBA
  have hn12 := nonadj_of_split I he₁.1 ht₂.1 he₁.2 ht₂.2 hBA
  have hn21 := nonadj_of_split I he₂.1 ht₁.1 he₂.2 ht₁.2 hBA
  have hn22 := nonadj_of_split I he₂.1 ht₂.1 he₂.2 ht₂.2 hBA
  by_cases hr : e₁.1 = e₂.1
  · -- Two early vertices in one row force both late vertices into that row.
    have hc : e₁.2 ≠ e₂.2 := fun he => hEne (Prod.ext hr he)
    have hr₁ := same_row_or_column_geometry hr hc hn11 hn21
    have hr₂ := same_row_or_column_geometry hr hc hn12 hn22
    have htr : t₁.1 = t₂.1 := hr₁.trans hr₂.symm
    have htc : t₁.2 ≠ t₂.2 := fun he => hTne (Prod.ext htr he)
    have hR := active_row_of_two h he₁.1 he₂.1 hr hEne
    apply row_window_step h I hR hf hA (by omega) hlo hhi
    intro x hx hxn
    exact window_from_pairs I he₁.1 he₂.1 ht₁.1 ht₂.1 hx he₁.2 he₂.2 ht₁.2 ht₂.2
      (diff_row_adj_pair hr hc hxn) (diff_row_adj_pair htr htc (fun he => hxn (he.trans hr₁)))
  · by_cases hc : e₁.2 = e₂.2
    · -- Symmetric column case. At least three distinct vertices force an active column.
      have hc₁ := same_column_geometry hr hc hn11 hn21
      have hc₂ := same_column_geometry hr hc hn12 hn22
      have htc : t₁.2 = t₂.2 := hc₁.trans hc₂.symm
      have htr : t₁.1 ≠ t₂.1 := fun he => hTne (Prod.ext he htc)
      have hAct := active_col_of_three h he₁.1 he₂.1 ht₁.1 hEne
        (disjoint_of_split I he₁.1 he₁.2 ht₁.2 hBA)
        (disjoint_of_split I he₂.1 he₂.2 ht₁.2 hBA) hc hc₁.symm
      let cs := [e₁.2]
      have hcs : ∀ c ∈ cs, s.active c := by
        intro c hm
        have he : c = e₁.2 := by simpa [cs] using hm
        exact he.symm ▸ hAct
      refine ⟨B,by omega,s.cut cs,cut_step h cs (by simp [cs]),?_⟩
      intro v hv
      obtain ⟨hv',hvnot⟩ := cut_active_cols h cs hcs hv
      have hn : v.2 ≠ e₁.2 := by simpa [cs] using hvnot
      have hw := window_from_pairs I he₁.1 he₂.1 ht₁.1 ht₂.1 hv' he₁.2 he₂.2 ht₁.2 ht₂.2
        (diff_col_adj_pair hr hc hn) (diff_col_adj_pair htr htc (fun he => hn (he.trans hc₁)))
      exact ⟨hv',hw.1,by omega⟩
    · -- Distinct rows AND columns: the late pair is precisely the opposite corners.
      let c₁ : Vertex := (e₁.1,e₂.2)
      let c₂ : Vertex := (e₂.1,e₁.2)
      have htcase₁ : t₁ = c₁ ∨ t₁ = c₂ := opposite_corner_geometry hr hc hn11 hn21
      have htcase₂ : t₂ = c₁ ∨ t₂ = c₂ := opposite_corner_geometry hr hc hn12 hn22
      have hcorn : (s.verts c₁ ∧ A ≤ I.lo c₁) ∧ (s.verts c₂ ∧ A ≤ I.lo c₂) := by
        rcases htcase₁ with he | he <;> rcases htcase₂ with he' | he'
        · exact False.elim (hTne (he.trans he'.symm))
        · exact ⟨he ▸ ht₁,he' ▸ ht₂⟩
        · exact ⟨he' ▸ ht₂,he ▸ ht₁⟩
        · exact False.elim (hTne (he.trans he'.symm))
      have hR₁ : e₁.1 ∈ s.R := active_row_of_two h he₁.1 hcorn.1.1 rfl
        (fun he => by
          have hproj := congrArg (fun v : Vertex => v.2) he
          exact hc hproj)
      have hR₂ : e₂.1 ∈ s.R := active_row_of_two h he₂.1 hcorn.2.1 rfl
        (fun he => by
          have hproj := congrArg (fun v : Vertex => v.2) he
          exact hc hproj.symm)
      have ha := active_of_vertex_on_row h he₁.1 hR₁
      have hb := active_of_vertex_on_row h he₂.1 hR₂
      let cs := [e₁.2,e₂.2]
      have hcs : ∀ c ∈ cs, s.active c := by
        intro c hm
        have he : c = e₁.2 ∨ c = e₂.2 := by simpa [cs] using hm
        rcases he with he | he
        · exact he.symm ▸ ha
        · exact he.symm ▸ hb
      refine ⟨B,by omega,s.cut cs,cut_step h cs (by simp [cs]),?_⟩
      intro v hv
      obtain ⟨hv',hvnot⟩ := cut_active_cols h cs hcs hv
      have hna : v.2 ≠ e₁.2 := fun he => hvnot (by simp [cs,he])
      have hnb : v.2 ≠ e₂.2 := fun he => hvnot (by simp [cs,he])
      have hctr : c₁.1 ≠ c₂.1 := hr
      have hw := window_from_pairs I he₁.1 he₂.1 hcorn.1.1 hcorn.2.1 hv' he₁.2 he₂.2 hcorn.1.2 hcorn.2.2
        (distinct_rows_adj_pair hr hna hnb) (distinct_rows_adj_pair hctr hnb hna)
      exact ⟨hv',hw.1,by omega⟩

theorem descent {s : State} (h : s.Good) (I : Model s.verts)
    (hr : 0 < s.R.length) (hf : 3 ≤ s.D.length) :
    ∃ t ≤ I.N, ∃ s', Step s s' ∧ ∀ v, s'.verts v → I.bag t v := by
  have htwo := rectangle_two h hr (by omega)
  obtain ⟨A,hA,hlo,hT⟩ := second_high s.verts I.lo I.N
    (fun v hv => Nat.le_trans (I.valid v hv).1 (I.valid v hv).2) htwo
  obtain ⟨B,hB,hhi,hE⟩ := second_low s.verts I.hi I.N (fun v hv => (I.valid v hv).2) htwo
  by_cases hAB : A ≤ B
  · exact common_window_step h I hA hAB hlo hhi
  · exact split_window_step h I hA (by omega) hf hlo hhi hE hT


/-- The selected matching has the claimed lower rank, even in a larger
    state. An earliest-ending paired vertex sees every other pair. -/
def State.pairOnly (s : State) : State := ⟨[],[],[],s.M⟩

theorem pairOnly_good {s : State} (h : s.Good) : s.pairOnly.Good := by
  constructor
  · simpa [State.pairOnly,State.rowList] using (nd_parts h).2.2.1
  · simpa [State.pairOnly,State.colList] using (nd_parts h).2.2.2.2.2

theorem pairOnly_verts {s : State} {v : Vertex} (hv : s.pairOnly.verts v) : s.paired v := by
  rcases hv with hv | hv | hv
  · simp [State.pairOnly] at hv
  · simp [State.pairOnly] at hv
  · exact hv

theorem has_match_nonclique {s : State} (h : s.Good) (hm : 0 < s.M.length) : ¬ Clique s.verts := by
  obtain ⟨p,hp⟩ := List.exists_mem_of_length_pos hm
  intro hc
  have ha := hc p.first p.second (pair_has_vert hp (Or.inl rfl)) (pair_has_vert hp (Or.inr rfl))
    (pair_has_ne h hp)
  exact ha.2 rfl

theorem matching_lower (n : Nat) (s : State) (h : s.Good) (hm : n < s.M.length) :
    ¬ RankLE n s.verts := by
  induction n generalizing s with
  | zero => exact has_match_nonclique h hm
  | succ n ih =>
    intro hv
    rcases hv with hc | ⟨I,hI⟩
    · exact has_match_nonclique h (by omega) hc
    · obtain ⟨p,hp⟩ := List.exists_mem_of_length_pos (show 0 < s.M.length by omega)
      have hex : ∃ x, s.paired x := ⟨p.first,p,hp,Or.inl rfl⟩
      let P := fun t => ∃ x, s.paired x ∧ I.hi x = t
      obtain ⟨a,ha,hleast⟩ := exists_least P (I.hi p.first) ⟨p.first,⟨p,hp,Or.inl rfl⟩,rfl⟩
      obtain ⟨x,⟨q,hq,hqx⟩,hxa⟩ := ha
      have hx : s.verts x := pair_has_vert hq hqx
      let s' := (s.dropMatch q).pairOnly
      have hg : s'.Good := pairOnly_good (dropMatch_good h q)
      have hm' : n < s'.M.length := by
        simp only [s',State.pairOnly,State.dropMatch,List.length_erase_of_mem hq]
        omega
      have haN : a ≤ I.N := by have := (I.valid x hx).2; omega
      apply ih s' hg hm'
      apply rank_mono n (I.bag a) s'.verts _ (hI a haN)
      intro v hv'
      have hp' := pairOnly_verts hv'
      have hvdrop : (s.dropMatch q).verts v := Or.inr (Or.inr hp')
      obtain ⟨hv,hvn⟩ := dropMatch_verts h hq hvdrop
      have hPa : s.paired v := by
        obtain ⟨z,hz,hzv⟩ := hp'
        exact ⟨z,List.mem_of_mem_erase hz,hzv⟩
      have hadj : Adj x v := by
        by_cases he : Adj x v
        · exact he
        · exact False.elim (hvn (pair_nonadj h hq hqx hv he))
      have h1 := (I.edge x v hx hv hadj).2
      have h2 : a ≤ I.hi v := by
        by_cases he : a ≤ I.hi v
        · exact he
        · exact False.elim (hleast (I.hi v) (by omega) ⟨v,hPa,rfl⟩)
      exact ⟨hv,by omega,h2⟩

theorem two_labels (l : List Nat) (h : l.Nodup) (hlen : 2 ≤ l.length) :
    ∃ a b, a ∈ l ∧ b ∈ l ∧ a ≠ b := by
  cases l with
  | nil => simp at hlen
  | cons a l =>
    cases l with
    | nil => simp at hlen
    | cons b l =>
      refine ⟨a,b,by simp,by simp,?_⟩
      intro he
      have hnot := (List.nodup_cons.mp h).1
      exact hnot (by simp [he])

theorem three_labels (l : List Nat) (h : l.Nodup) (hlen : 3 ≤ l.length) :
    ∃ a b c, a ∈ l ∧ b ∈ l ∧ c ∈ l ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  cases l with
  | nil => simp at hlen
  | cons a l =>
    cases l with
    | nil => simp at hlen
    | cons b l =>
      cases l with
      | nil => simp at hlen
      | cons c l =>
        have ha := (List.nodup_cons.mp h).1
        have hb := (List.nodup_cons.mp (List.nodup_cons.mp h).2).1
        refine ⟨a,b,c,by simp,by simp,by simp,?_,?_,?_⟩
        · intro he; exact ha (by simp [he])
        · intro he; exact ha (by simp [he])
        · intro he; exact hb (by simp [he])

theorem row_nonclique {s : State} (h : s.Good) (hr : 0 < s.R.length) (hf : 2 ≤ s.D.length) :
    ¬ Clique s.verts := by
  obtain ⟨r,hrm⟩ := List.exists_mem_of_length_pos hr
  obtain ⟨a,b,ha,hb,hab⟩ := two_labels s.D (nd_parts h).2.2.2.1 hf
  intro hc
  have hxy : (r,a) ≠ (r,b) := fun he => hab (congrArg Prod.snd he)
  have he := hc (r,a) (r,b) (Or.inl ⟨hrm,Or.inl ha⟩) (Or.inl ⟨hrm,Or.inl hb⟩) hxy
  exact he.1 rfl

theorem col_nonclique {s : State} (h : s.Good) (hr : 2 ≤ s.R.length) (hf : 0 < s.D.length) :
    ¬ Clique s.verts := by
  obtain ⟨d,hd⟩ := List.exists_mem_of_length_pos hf
  obtain ⟨a,b,ha,hb,hab⟩ := two_labels s.R (nd_parts h).1 hr
  intro hc
  have hxy : (a,d) ≠ (b,d) := fun he => hab (congrArg Prod.fst he)
  have he := hc (a,d) (b,d) (Or.inl ⟨ha,Or.inl hd⟩) (Or.inl ⟨hb,Or.inl hd⟩) hxy
  exact he.2 rfl

theorem terminal_nonclique {s : State} (h : s.Good) (hphi : 0 < s.phi) (hf : 1 ≤ s.D.length)
    (hs : 3 ≤ s.R.length + s.D.length) : ¬ Clique s.verts := by
  by_cases hr : s.R.length = 0
  · have hm : 0 < s.M.length := by simpa [State.phi,F,hr] using hphi
    exact has_match_nonclique h hm
  · by_cases hf₂ : 2 ≤ s.D.length
    · exact row_nonclique h (by omega) hf₂
    · exact col_nonclique h (by omega) (by omega)

/-- Every 3×2 rook-complement rectangle is a chordless six-cycle. The
    direct interval proof chooses an earliest right endpoint and exhibits
    its two nonadjacent neighbors, without relying on a graph-library
    definition of a cycle or interval graph. -/
theorem rectangle_3_2 (a b c d e : Nat) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (hde : d ≠ e) :
    ¬ RankLE 1 (fun v => (v.1 = a ∨ v.1 = b ∨ v.1 = c) ∧ (v.2 = d ∨ v.2 = e)) := by
  let V : VertSet := fun v => (v.1 = a ∨ v.1 = b ∨ v.1 = c) ∧ (v.2 = d ∨ v.2 = e)
  change ¬ RankLE 1 V
  intro hv
  rcases hv with hc | ⟨I,hI⟩
  · have hxy : (a,d) ≠ (a,e) := fun he => hde (congrArg Prod.snd he)
    have he := hc (a,d) (a,e) ⟨Or.inl rfl,Or.inl rfl⟩ ⟨Or.inl rfl,Or.inr rfl⟩ hxy
    exact he.1 rfl
  · let P := fun t => ∃ v, V v ∧ I.hi v = t
    obtain ⟨t,⟨x,hx,hxt⟩,htleast⟩ := exists_least P (I.hi (a,d))
      ⟨(a,d),⟨Or.inl rfl,Or.inl rfl⟩,rfl⟩
    have htn : t ≤ I.N := by have := (I.valid x hx).2; omega
    have hbmin : ∀ v, V v → t ≤ I.hi v := by
      intro v hv
      by_cases he : t ≤ I.hi v
      · exact he
      · exact False.elim (htleast (I.hi v) (by omega) ⟨v,hv,rfl⟩)
    have hall : ∀ v, V v → Adj x v → I.bag t v := by
      intro v hv ha
      have hl := (I.edge x v hx hv ha).2
      exact ⟨hv,by omega,hbmin v hv⟩
    have htwo : ∃ y z, V y ∧ V z ∧ Adj x y ∧ Adj x z ∧ y ≠ z ∧ y.2 = z.2 := by
      rcases x with ⟨r,s⟩
      rcases hx with ⟨hr,hs⟩
      change r = a ∨ r = b ∨ r = c at hr
      change s = d ∨ s = e at hs
      rcases hr with rfl | rfl | rfl <;> rcases hs with rfl | rfl
      · exact ⟨(b,e),(c,e),⟨Or.inr (Or.inl rfl),Or.inr rfl⟩,⟨Or.inr (Or.inr rfl),Or.inr rfl⟩,
          ⟨hab,hde⟩,⟨hac,hde⟩,fun he => hbc (congrArg Prod.fst he),rfl⟩
      · exact ⟨(b,d),(c,d),⟨Or.inr (Or.inl rfl),Or.inl rfl⟩,⟨Or.inr (Or.inr rfl),Or.inl rfl⟩,
          ⟨hab,hde.symm⟩,⟨hac,hde.symm⟩,fun he => hbc (congrArg Prod.fst he),rfl⟩
      · exact ⟨(a,e),(c,e),⟨Or.inl rfl,Or.inr rfl⟩,⟨Or.inr (Or.inr rfl),Or.inr rfl⟩,
          ⟨hab.symm,hde⟩,⟨hbc,hde⟩,fun he => hac (congrArg Prod.fst he),rfl⟩
      · exact ⟨(a,d),(c,d),⟨Or.inl rfl,Or.inl rfl⟩,⟨Or.inr (Or.inr rfl),Or.inl rfl⟩,
          ⟨hab.symm,hde.symm⟩,⟨hbc,hde.symm⟩,fun he => hac (congrArg Prod.fst he),rfl⟩
      · exact ⟨(a,e),(b,e),⟨Or.inl rfl,Or.inr rfl⟩,⟨Or.inr (Or.inl rfl),Or.inr rfl⟩,
          ⟨hac.symm,hde⟩,⟨hbc.symm,hde⟩,fun he => hab (congrArg Prod.fst he),rfl⟩
      · exact ⟨(a,d),(b,d),⟨Or.inl rfl,Or.inl rfl⟩,⟨Or.inr (Or.inl rfl),Or.inl rfl⟩,
          ⟨hac.symm,hde.symm⟩,⟨hbc.symm,hde.symm⟩,fun he => hab (congrArg Prod.fst he),rfl⟩
    obtain ⟨y,z,hy,hz,hxy,hxz,hyz,hyzc⟩ := htwo
    exact (hI t htn y z (hall y hy hxy) (hall z hz hxz) hyz).2 hyzc

theorem state_3_2 {s : State} (h : s.Good) (hr : 3 ≤ s.R.length) (hf : 2 ≤ s.D.length) :
    ¬ RankLE 1 s.verts := by
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := three_labels s.R (nd_parts h).1 hr
  obtain ⟨d,e,hd,he,hde⟩ := two_labels s.D (nd_parts h).2.2.2.1 hf
  intro hv
  apply rectangle_3_2 a b c d e hab hac hbc hde
  apply rank_mono 1 s.verts _ _ hv
  intro v hv
  apply Or.inl
  constructor
  · rcases hv.1 with h' | h' | h' <;> simpa [h']
  · apply Or.inl
    rcases hv.2 with h' | h' <;> simpa [h']

/-- Main lower-bound induction, with the combined active-row/fresh-column
    budget replacing the need to reconstruct all equality-case histories. -/
theorem lower_budget (n : Nat) (s : State) (h : s.Good) (hn : 1 ≤ n)
    (hp : n < s.phi) (hf : 2*n ≤ s.D.length)
    (htotal : 2*n+3 ≤ s.R.length+s.D.length) : ¬ RankLE n s.verts := by
  induction n generalizing s with
  | zero => omega
  | succ n ih =>
    intro hv
    by_cases hr : s.R.length = 0
    · have hM : n+1 < s.M.length := by simpa [State.phi,F,hr] using hp
      exact matching_lower (n+1) s h hM hv
    · by_cases hf₃ : 3 ≤ s.D.length
      · rcases hv with hc | ⟨I,hI⟩
        · exact row_nonclique h (by omega) (by omega) hc
        · obtain ⟨t,ht,s',hstep,hsub⟩ := descent h I (by omega) hf₃
          have hv' := rank_mono n (I.bag t) s'.verts hsub (hI t ht)
          have hp' : n < s'.phi := by have := hstep.potential; omega
          have hf' : 2*n ≤ s'.D.length := by have := hstep.fresh; omega
          have hf1 : 1 ≤ s'.D.length := by have := hstep.fresh; omega
          have ht' : 2*n+3 ≤ s'.R.length+s'.D.length := by have := hstep.total; omega
          cases n with
          | zero => exact terminal_nonclique hstep.good hp' hf1 (by omega) hv'
          | succ n => exact ih s' hstep.good (by omega) hp' hf' ht' hv'
      · have hn0 : n = 0 := by omega
        subst n
        exact state_3_2 h (by omega) (by omega) hv

def Rect (k s : Nat) : VertSet := fun v => v.1 < k ∧ v.2 < s

def L (k : Nat) := k + (k-2)/2

def initial (k s : Nat) : State := ⟨List.range k,List.range s,[],[]⟩

theorem initial_good (k s : Nat) : (initial k s).Good := by
  constructor <;> simp [initial,State.rowList,State.colList,List.nodup_range]

theorem initial_verts (k s : Nat) : (initial k s).verts = Rect k s := by
  funext v
  apply propext
  simp [initial,State.verts,State.active,State.paired,Rect,List.mem_range]

theorem L_formula {k : Nat} (hk : 2 ≤ k) : L k = 3*k/2-1 := by
  unfold L
  omega

/-- Fully quantified deterministic lower bound, including the finite
    threshold s ≥ 2L(k)-2 from Agent4's theorem. -/
theorem rook_lower (k s : Nat) (hk : 3 ≤ k) (hs : 2*L k-2 ≤ s) :
    ¬ RankLE (L k-1) (Rect k s) := by
  rw [← initial_verts]
  apply lower_budget (L k-1) (initial k s) (initial_good k s)
  · unfold L; omega
  · simp [initial,State.phi,F,L]
    omega
  · simp [initial]; omega
  · simp [initial]; omega

theorem rook_lower_two (s : Nat) (hs : 3 ≤ s) : ¬ RankLE 1 (Rect 2 s) := by
  intro hv
  -- R(2,s) contains the transpose of a 3×2 rectangle. We use a
  -- coordinate-swap transport to the already formalized obstruction.
  -- Transport is proved below separately.
  have hsub : ∀ v, Rect 2 3 v → Rect 2 s v := fun v h => ⟨h.1, Nat.lt_of_lt_of_le h.2 hs⟩
  have hV := rank_mono 1 (Rect 2 s) (Rect 2 3) hsub hv
  let W : VertSet := fun v => Rect 2 3 (v.2,v.1)
  have hmap : RankLE 1 W := by
    rcases hV with hC | ⟨I,hI⟩
    · left
      intro x y hx hy hne
      have hn : (x.2,x.1) ≠ (y.2,y.1) := by
        intro he
        exact hne (Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he))
      have ha := hC _ _ hx hy hn
      exact ⟨ha.2,ha.1⟩
    · right
      let J : Model W := {
        N := I.N
        lo := fun v => I.lo (v.2,v.1)
        hi := fun v => I.hi (v.2,v.1)
        valid := fun v hv => I.valid _ hv
        edge := fun x y hx hy ha => I.edge _ _ hx hy ⟨ha.2,ha.1⟩ }
      refine ⟨J,?_⟩
      intro t ht x y hx hy hne
      have hn : (x.2,x.1) ≠ (y.2,y.1) := by
        intro he
        exact hne (Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he))
      have ha := hI t ht _ _ hx hy hn
      exact ⟨ha.2,ha.1⟩
  apply rectangle_3_2 0 1 2 0 1 (by decide) (by decide) (by decide) (by decide)
  apply rank_mono 1 W _ _ hmap
  intro v hv
  rcases hv with ⟨hr,hc⟩
  change v.2 < 2 ∧ v.1 < 3
  omega

end Rook
#print axioms Rook.rook_lower
#print axioms Rook.rook_lower_two
