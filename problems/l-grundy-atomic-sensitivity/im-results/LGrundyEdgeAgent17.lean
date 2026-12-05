import Std

/-! Independent universal certificate for Herrman--Smith Problem 4.5.
No mathlib, external computation, axioms, or finite graph census are used.
The source's L-sequence is defined below by its literal prefix-witness rule.
-/
namespace LGrundyAgent17

universe u
variable {V : Type u}
abbrev Adj (V : Type u) := V → V → Prop

def Simple (A : Adj V) : Prop :=
  (∀ x y, A x y ↔ A y x) ∧ (∀ x, ¬ A x x)

/-- The extra edge is undirected; old adjacencies are unchanged. -/
def EdgeExtension (A B : Adj V) (u v : V) : Prop :=
  ∀ x y, B x y ↔ A x y ∨ (x = u ∧ y = v) ∨ (x = v ∧ y = u)

theorem EdgeExtension.swap {A B : Adj V} {u v : V} (h : EdgeExtension A B u v) :
    EdgeExtension A B v u := by
  intro x y
  rw [h x y]
  grind

theorem EdgeExtension.mono {A B : Adj V} {u v : V} (h : EdgeExtension A B u v)
    {x y : V} (ha : A x y) : B x y := (h x y).mpr (Or.inl ha)

theorem EdgeExtension.agree {A B : Adj V} {u v : V} (h : EdgeExtension A B u v)
    {x y : V} (hyu : y ≠ u) (hyv : y ≠ v) : B x y ↔ A x y := by
  rw [h x y]
  grind

/-- A reversed L-step: t is white, x witnesses t; all other whites
    (the tail of the reversed source sequence) are nonneighbors of x. -/
def HeadOK (A : Adj V) (t : V) (ts : List V) : Prop :=
  t ∉ ts ∧ ∃ x, (x = t ∨ A x t) ∧ ∀ z ∈ ts, ¬ A x z

inductive Legal (A : Adj V) : List V → Prop
  | nil : Legal A []
  | cons {t ts} : HeadOK A t ts → Legal A ts → Legal A (t :: ts)

theorem HeadOK.shrink {A : Adj V} {t : V} {l r : List V}
    (h : HeadOK A t l) (sub : r ⊆ l) : HeadOK A t r := by
  obtain ⟨hf, x, hx, hn⟩ := h
  exact ⟨fun hm => hf (sub hm), x, hx, fun z hz => hn z (sub hz)⟩

theorem Legal.nodup {A : Adj V} {l : List V} (h : Legal A l) : l.Nodup := by
  induction h with
  | nil => exact List.nodup_nil
  | cons hh _ ih => exact List.nodup_cons.mpr ⟨hh.1, ih⟩

theorem Legal.sublist {A : Adj V} {l r : List V} (h : Legal A l)
    (s : r.Sublist l) : Legal A r := by
  induction s with
  | slnil => exact .nil
  | cons a _ ih =>
    cases h with
    | cons _ ht => exact ih ht
  | cons_cons a s ih =>
    cases h with
    | cons hh ht => exact .cons (hh.shrink s.subset) (ih ht)

theorem Legal.erase [DecidableEq V] {A : Adj V} {l : List V} (h : Legal A l) (a : V) :
    Legal A (l.erase a) := h.sublist List.erase_sublist

theorem Legal.transfer {A B : Adj V} {l : List V} (h : Legal A l)
    (agr : ∀ x y, y ∈ l → (A x y ↔ B x y)) : Legal B l := by
  induction h with
  | nil => exact .nil
  | @cons t ts hh ht ih =>
    obtain ⟨hf, x, hx, hn⟩ := hh
    apply Legal.cons
    · refine ⟨hf, x, ?_, ?_⟩
      · exact hx.imp id (fun e => (agr x t (by simp)).mp e)
      · intro z hz hb
        exact hn z hz ((agr x z (by simp [hz])).mpr hb)
    · exact ih (fun x y hy => agr x y (by simp [hy]))

/-- When both changed endpoints are absent from the white list, its
    entire legality is invariant under the edge edit. -/
theorem transfer_clean {A B : Adj V} {u v : V} {l : List V}
    (e : EdgeExtension A B u v) (hu : u ∉ l) (hv : v ∉ l) :
    Legal A l ↔ Legal B l := by
  have agr : ∀ x y, y ∈ l → (A x y ↔ B x y) := by
    intro x y hy
    exact (e.agree (fun eq => hu (eq ▸ hy)) (fun eq => hv (eq ▸ hy))).symm
  exact ⟨fun h => h.transfer agr, fun h => h.transfer (fun x y hy => (agr x y hy).symm)⟩

/-- Pull a white isolate (if present) to the front of a legal list,
    preserving its entire vertex set and length. -/
theorem isolate_pull [DecidableEq V] {A : Adj V} {l : List V} {u : V}
    (nd : l.Nodup) (hn : ∀ z ∈ l, ¬ A u z)
    (h : Legal A (l.erase u)) : ∃ r, Legal A r ∧ r.Perm l := by
  by_cases hu : u ∈ l
  · refine ⟨u :: l.erase u, .cons ?_ h, (List.perm_cons_erase hu).symm⟩
    exact ⟨nd.not_mem_erase, u, Or.inl rfl, fun z hz => hn z (List.erase_subset hz)⟩
  · rw [List.erase_of_not_mem hu] at h
    exact ⟨l, h, List.Perm.refl l⟩

/-- Local repair after adding uv: all old neighbors of u are gone.
    Pull v (using u as actor), then u (if white, now isolated), then
    retain all other white vertices in their original order. -/
theorem repair_add [DecidableEq V] {A B : Adj V} {u v : V} {l : List V}
    (ne : u ≠ v) (e : EdgeExtension A B u v) (h : Legal A l)
    (hn : ∀ z ∈ l, ¬ A u z) : ∃ r, Legal B r ∧ r.Perm l := by
  let l1 := l.erase v
  let l2 := l1.erase u
  have nd1 : l1.Nodup := h.nodup.erase v
  have nv1 : v ∉ l1 := h.nodup.not_mem_erase
  have nu2 : u ∉ l2 := nd1.not_mem_erase
  have nv2 : v ∉ l2 := fun hm => nv1 (List.erase_subset hm)
  have h2 : Legal A l2 := (h.erase v).erase u
  have h2b : Legal B l2 := (transfer_clean e nu2 nv2).mp h2
  have noB : ∀ z ∈ l1, ¬ B u z := by
    intro z hz hb
    rcases (e u z).mp hb with ha | ⟨_, eq⟩ | ⟨eq, _⟩
    · exact hn z (List.erase_subset hz) ha
    · exact nv1 (eq ▸ hz)
    · exact ne eq
  obtain ⟨r, hr, hp⟩ := isolate_pull nd1 noB h2b
  by_cases hv : v ∈ l
  · refine ⟨v :: r, .cons ?_ hr, (hp.cons v).trans (List.perm_cons_erase hv).symm⟩
    refine ⟨fun hm => nv1 (hp.subset hm), u, Or.inr ((e u v).mpr (Or.inr (Or.inl ⟨rfl,rfl⟩))), ?_⟩
    exact fun z hz => noB z (hp.subset hz)
  · have eq : l1 = l := List.erase_of_not_mem hv
    exact ⟨r, hr, eq ▸ hp⟩

/-- Local repair after deleting uv: v is absent and every old neighbor
    of u is gone. Pull u as an isolate if present. -/
theorem repair_delete [DecidableEq V] {A B : Adj V} {u v : V} {l : List V}
    (e : EdgeExtension A B u v) (h : Legal B l) (hv : v ∉ l)
    (hn : ∀ z ∈ l, ¬ B u z) : ∃ r, Legal A r ∧ r.Perm l := by
  have h1 : Legal A (l.erase u) :=
    (transfer_clean e h.nodup.not_mem_erase (fun hm => hv (List.erase_subset hm))).mpr (h.erase u)
  exact isolate_pull h.nodup (fun z hz ha => hn z hz (e.mono ha)) h1

/-- Adding an edge costs at most one vertex of any reversed L-sequence. -/
theorem add_edge [DecidableEq V] {A B : Adj V} {u v : V} (ne : u ≠ v)
    (e : EdgeExtension A B u v) {l : List V} (h : Legal A l) :
    ∃ r, Legal B r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  classical
  induction h with
  | nil => exact ⟨[], .nil, fun _ => id, by simp⟩
  | @cons t ts hh ht ih =>
    by_cases ok : HeadOK B t ts
    · obtain ⟨r, hr, hs, hl⟩ := ih
      refine ⟨t :: r, .cons (ok.shrink hs) hr, ?_, ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · simp
        · exact List.mem_cons.mpr (Or.inr (hs hz))
      · simp only [List.length_cons]; omega
    · obtain ⟨fresh, x, hx, hn⟩ := hh
      have hxB : x = t ∨ B x t := hx.imp id e.mono
      have bad : ¬ ∀ z ∈ ts, ¬ B x z := fun hno => ok ⟨fresh, x, hxB, hno⟩
      have witness : ∃ z, z ∈ ts ∧ B x z := by
        apply Classical.byContradiction
        intro hnone
        apply bad
        intro z hz hb
        exact hnone ⟨z,hz,hb⟩
      obtain ⟨z, hz, hb⟩ := witness
      rcases (e x z).mp hb with ha | ⟨ex, _⟩ | ⟨ex, _⟩
      · exact False.elim (hn z hz ha)
      · subst x
        obtain ⟨r, hr, hp⟩ := repair_add ne e ht hn
        exact ⟨r, hr, fun _ hm => List.mem_cons.mpr (Or.inr (hp.subset hm)), by simp [hp.length_eq]⟩
      · subst x
        obtain ⟨r, hr, hp⟩ := repair_add (Ne.symm ne) e.swap ht hn
        exact ⟨r, hr, fun _ hm => List.mem_cons.mpr (Or.inr (hp.subset hm)), by simp [hp.length_eq]⟩

/-- Deleting an edge costs at most one vertex of any reversed L-sequence. -/
theorem delete_edge [DecidableEq V] {A B : Adj V} {u v : V}
    (e : EdgeExtension A B u v) {l : List V} (h : Legal B l) :
    ∃ r, Legal A r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  classical
  induction h with
  | nil => exact ⟨[], .nil, fun _ => id, by simp⟩
  | @cons t ts hh ht ih =>
    by_cases ok : HeadOK A t ts
    · obtain ⟨r, hr, hs, hl⟩ := ih
      refine ⟨t :: r, .cons (ok.shrink hs) hr, ?_, ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · simp
        · exact List.mem_cons.mpr (Or.inr (hs hz))
      · simp only [List.length_cons]; omega
    · obtain ⟨fresh, x, hx, hn⟩ := hh
      have noA : ∀ z ∈ ts, ¬ A x z := fun z hz ha => hn z hz (e.mono ha)
      have bad : ¬ (x = t ∨ A x t) := fun hgood => ok ⟨fresh, x, hgood, noA⟩
      have hb : B x t := hx.resolve_left (fun eq => bad (Or.inl eq))
      rcases (e x t).mp hb with ha | ⟨ex, et⟩ | ⟨ex, et⟩
      · exact False.elim (bad (Or.inr ha))
      · subst x; subst t
        obtain ⟨r, hr, hp⟩ := repair_delete e ht fresh hn
        exact ⟨r, hr, fun _ hm => List.mem_cons.mpr (Or.inr (hp.subset hm)), by simp [hp.length_eq]⟩
      · subst x; subst t
        obtain ⟨r, hr, hp⟩ := repair_delete e.swap ht fresh hn
        exact ⟨r, hr, fun _ hm => List.mem_cons.mpr (Or.inr (hp.subset hm)), by simp [hp.length_eq]⟩

/-- Literal source condition: distinct vertices, and at every list position
    some member of the closed neighborhood of that vertex belongs to none
    of the open neighborhoods of the preceding vertices. -/
def SourceL (A : Adj V) (l : List V) : Prop :=
  l.Nodup ∧ ∀ (pre : List V) (t : V) (post : List V),
    l = pre ++ t :: post → ∃ x, (x = t ∨ A t x) ∧ ∀ z ∈ pre, ¬ A z x

/-- The suffix-witness form of the recursively defined reversed model. -/
theorem legal_split {A : Adj V} {l : List V} : Legal A l ↔
    l.Nodup ∧ ∀ (pre : List V) (t : V) (post : List V),
    l = pre ++ t :: post → ∃ x, (x = t ∨ A x t) ∧ ∀ z ∈ post, ¬ A x z := by
  induction l with
  | nil =>
    constructor
    · intro _
      refine ⟨List.nodup_nil, ?_⟩
      intro pre t post eq
      have hn : (pre ++ t :: post).length = 0 := by rw [← eq]; rfl
      simp at hn
    · intro _; exact .nil
  | cons y ys ih =>
    constructor
    · intro h
      refine ⟨h.nodup, ?_⟩
      cases h with
      | cons hh ht =>
        intro pre t post eq
        cases pre with
        | nil =>
          simp only [List.nil_append] at eq
          rcases List.cons.inj eq with ⟨e1,e2⟩
          subst t; subst post
          exact hh.2
        | cons a pre =>
          simp only [List.cons_append] at eq
          exact (ih.mp ht).2 pre t post (List.cons.inj eq).2
    · rintro ⟨nd, witnesses⟩
      have hn := List.nodup_cons.mp nd
      apply Legal.cons
      · exact ⟨hn.1, witnesses [] y ys rfl⟩
      · apply ih.mpr
        refine ⟨hn.2, ?_⟩
        intro pre t post eq
        apply witnesses (y :: pre) t post
        simp [eq]

/-- Full semantic correspondence, not merely a one-way model implication. -/
theorem source_iff_reverse {A : Adj V} (sym : ∀ x y, A x y ↔ A y x)
    {l : List V} : SourceL A l ↔ Legal A l.reverse := by
  rw [legal_split]
  constructor
  · rintro ⟨nd, wit⟩
    refine ⟨(List.reverse_perm l).nodup_iff.mpr nd, ?_⟩
    intro pre t post eq
    have revEq : l = post.reverse ++ t :: pre.reverse := by
      have h := congrArg List.reverse eq
      simpa [List.reverse_append, List.reverse_cons, List.append_assoc] using h
    obtain ⟨x, hx, hn⟩ := wit post.reverse t pre.reverse revEq
    exact ⟨x, hx.imp id (fun e => (sym t x).mp e),
      fun z hz e => hn z (List.mem_reverse.mpr hz) ((sym x z).mp e)⟩
  · rintro ⟨nd, wit⟩
    refine ⟨(List.reverse_perm l).nodup_iff.mp nd, ?_⟩
    intro pre t post eq
    have revEq : l.reverse = post.reverse ++ t :: pre.reverse := by
      rw [eq]; simp [List.reverse_append, List.reverse_cons, List.append_assoc]
    obtain ⟨x, hx, hn⟩ := wit post.reverse t pre.reverse revEq
    exact ⟨x, hx.imp id (fun e => (sym x t).mp e),
      fun z hz e => hn z (List.mem_reverse.mpr hz) ((sym z x).mp e)⟩

/-- Stronger than a numerical bound: each literal source sequence admits
    a new legal sequence on a subset of its vertices with loss at most one. -/
theorem source_add_edge [DecidableEq V] {A B : Adj V} {u v : V}
    (sa : Simple A) (sb : Simple B) (ne : u ≠ v)
    (e : EdgeExtension A B u v) {l : List V} (h : SourceL A l) :
    ∃ r, SourceL B r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  obtain ⟨r, hr, sub, len⟩ := add_edge ne e ((source_iff_reverse sa.1).mp h)
  refine ⟨r.reverse, (source_iff_reverse sb.1).mpr (by simpa using hr), ?_, ?_⟩
  · intro x hx
    exact List.mem_reverse.mp (sub (List.mem_reverse.mp hx))
  · simpa using len

theorem source_delete_edge [DecidableEq V] {A B : Adj V} {u v : V}
    (sa : Simple A) (sb : Simple B) (e : EdgeExtension A B u v)
    {l : List V} (h : SourceL B l) :
    ∃ r, SourceL A r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  obtain ⟨r, hr, sub, len⟩ := delete_edge e ((source_iff_reverse sb.1).mp h)
  refine ⟨r.reverse, (source_iff_reverse sa.1).mpr (by simpa using hr), ?_, ?_⟩
  · intro x hx
    exact List.mem_reverse.mp (sub (List.mem_reverse.mp hx))
  · simpa using len

/-- A natural number is the literal source invariant exactly if it is
    attained by a legal source sequence and bounds all such lengths. -/
def IsLNumber (A : Adj V) (k : Nat) : Prop :=
  (∃ l, SourceL A l ∧ l.length = k) ∧ ∀ l, SourceL A l → l.length ≤ k

theorem greatest_bounded (P : Nat → Prop) (h0 : P 0) (n : Nat) :
    ∃ k, k ≤ n ∧ P k ∧ ∀ m, m ≤ n → P m → m ≤ k := by
  classical
  induction n with
  | zero => exact ⟨0, Nat.le_refl _, h0, fun m hm _ => hm⟩
  | succ n ih =>
    by_cases h : P (n+1)
    · exact ⟨n+1, Nat.le_refl _, h, fun m hm _ => hm⟩
    · obtain ⟨k,hk,hp,hmax⟩ := ih
      refine ⟨k, by omega, hp, ?_⟩
      intro m hm hp'
      apply hmax m ?_ hp'
      by_cases eq : m = n+1
      · subst m; exact False.elim (h hp')
      · omega

/-- Every finite graph, including the empty graph, has the source maximum. -/
theorem exists_l_number {n : Nat} (A : Adj (Fin n)) : ∃ k, IsLNumber A k := by
  let P : Nat → Prop := fun k => ∃ l, SourceL A l ∧ l.length = k
  have p0 : P 0 := by
    refine ⟨[], ⟨List.nodup_nil, ?_⟩, rfl⟩
    intro pre t post eq
    have hn : (pre ++ t :: post).length = 0 := by rw [← eq]; rfl
    simp at hn
  obtain ⟨k,_,hp,hm⟩ := greatest_bounded P p0 n
  refine ⟨k,hp,?_⟩
  intro l hl
  apply hm l.length ?_ ⟨l,hl,rfl⟩
  have sub : l ⊆ List.finRange n := by intro x _; exact List.mem_finRange x
  simpa using hl.1.length_le_of_subset sub

/-- The sharp symmetric bound on the actual maximum. -/
theorem l_number_bound [DecidableEq V] {A B : Adj V} {u v : V} {a b : Nat}
    (sa : Simple A) (sb : Simple B) (ne : u ≠ v) (e : EdgeExtension A B u v)
    (ha : IsLNumber A a) (hb : IsLNumber B b) : a ≤ b+1 ∧ b ≤ a+1 := by
  obtain ⟨⟨l,hl,el⟩,ma⟩ := ha
  obtain ⟨⟨s,hs,es⟩,mb⟩ := hb
  obtain ⟨r,hr,_,lr⟩ := source_add_edge sa sb ne e hl
  obtain ⟨t,ht,_,lt⟩ := source_delete_edge sa sb e hs
  have br := mb r hr
  have al := ma t ht
  omega

/-- Graph deletion removes exactly the one unordered edge {u,v}. -/
def DeleteEdge (B : Adj V) (u v : V) : Adj V :=
  fun x y => B x y ∧ ¬ ((x = u ∧ y = v) ∨ (x = v ∧ y = u))

theorem delete_edge_simple {B : Adj V} (sb : Simple B) (u v : V) :
    Simple (DeleteEdge B u v) := by
  constructor
  · intro x y
    have h := sb.1 x y
    unfold DeleteEdge
    grind
  · intro x h
    exact sb.2 x h.1

theorem delete_edge_extension {B : Adj V} (sb : Simple B) {u v : V}
    (uv : B u v) : EdgeExtension (DeleteEdge B u v) B u v := by
  intro x y
  unfold DeleteEdge
  have vu := (sb.1 u v).mp uv
  grind

/-- Exact source theorem, with the original graph and an actual edge.
    No extra graph constraints, exclusions, or surrogate invariant. -/
theorem source_maximum_edge_deletion {n : Nat} {B : Adj (Fin n)}
    (sb : Simple B) {u v : Fin n} (uv : B u v) {k m : Nat}
    (hk : IsLNumber B k) (hm : IsLNumber (DeleteEdge B u v) m) :
    m ≤ k+1 ∧ k ≤ m+1 := by
  have ne : u ≠ v := fun eq => sb.2 u (eq ▸ uv)
  exact l_number_bound (delete_edge_simple sb u v) sb ne (delete_edge_extension sb uv) hm hk

/-- The exact negative answer to Herrman--Smith Problem 4.5:
    no graph can realize all four requested changes, since +2 is impossible. -/
theorem problem_4_5_negative (n : Nat) :
    ¬ ∃ (B : Adj (Fin n)) (k : Nat), Simple B ∧ IsLNumber B k ∧
      ∀ d : Int, -1 ≤ d → d ≤ 2 → ∃ u v : Fin n, B u v ∧
        ∃ m : Nat, IsLNumber (DeleteEdge B u v) m ∧ (m : Int) = (k : Int) + d := by
  rintro ⟨B,k,sb,hk,all⟩
  obtain ⟨u,v,uv,m,hm,eq⟩ := all 2 (by decide) (by decide)
  have h := (source_maximum_edge_deletion sb uv hk hm).1
  omega

#print axioms source_iff_reverse
#print axioms source_add_edge
#print axioms source_delete_edge
#print axioms exists_l_number
#print axioms source_maximum_edge_deletion
#print axioms problem_4_5_negative

end LGrundyAgent17
