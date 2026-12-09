import Std

/-! Core graph-theoretic obstruction in Bartnicki et al., Conjecture 4.
All vertices are Fin n. Edges are represented once, with ordered endpoints.
Reach is undirected connectivity (equivalence closure of listed edges).
Strong forbids a monochromatic connection across any edge after removing that
edge itself: in a simple graph this is exactly absence of monochromatic
broken cycles, as proved by strong_iff_literal below.
The high-girth Hamilton-cycle switching construction is proved separately. -/
namespace StrongArboricity61

abbrev Edge (n : Nat) := Fin n × Fin n

inductive Reach {n : Nat} (E : List (Edge n)) : Fin n → Fin n → Prop where
  | refl (u) : Reach E u u
  | edge {e : Edge n} (h : e ∈ E) : Reach E e.1 e.2
  | symm {u v} : Reach E u v → Reach E v u
  | trans {u v w} : Reach E u v → Reach E v w → Reach E u w

theorem Reach.mono {n : Nat} {E F : List (Edge n)} {u v : Fin n}
    (h : Reach E u v) (sub : ∀ e ∈ E, e ∈ F) : Reach F u v := by
  induction h with
  | refl u => exact .refl u
  | edge h => exact .edge (sub _ h)
  | symm _ ih => exact .symm ih
  | trans _ _ ih₁ ih₂ => exact .trans ih₁ ih₂

def Forest {n : Nat} : List (Edge n) → Prop
  | [] => True
  | e :: E => Forest E ∧ ¬ Reach E e.1 e.2

-- A forest's equivalence classes are represented by distinct vertex labels.
structure Components {n : Nat} (E : List (Edge n)) where
  label : Fin n → Fin n
  roots : List (Fin n)
  unique : roots.Nodup
  present : ∀ x, label x ∈ roots
  exactRoots : ∀ r ∈ roots, ∃ x, label x = r
  correct : ∀ x y, label x = label y ↔ Reach E x y
  count : roots.length + E.length = n

def merge {n : Nat} (a b x : Fin n) : Fin n := if x = b then a else x

theorem merge_eq_iff {n : Nat} {a b x y : Fin n} (_hab : a ≠ b) :
    merge a b x = merge a b y ↔ x = y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a) := by
  by_cases hx : x = b <;> by_cases hy : y = b <;> simp_all [merge]
  all_goals grind

theorem merge_ne_right {n : Nat} {a b : Fin n} (hab : a ≠ b) (x : Fin n) :
    merge a b x ≠ b := by
  by_cases h : x = b <;> simp_all [merge]

def emptyComponents (n : Nat) : Components ([] : List (Edge n)) where
  label := id
  roots := List.finRange n
  unique := List.nodup_finRange n
  present := List.mem_finRange
  exactRoots := fun r _ => ⟨r, rfl⟩
  correct := by
    intro x y
    constructor
    · intro h; change x = y at h; subst y; exact Reach.refl x
    · intro h; induction h with
      | refl => rfl
      | edge h => simp at h
      | symm _ ih => exact ih.symm
      | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  count := by simp

def addComponents {n : Nat} {E : List (Edge n)} (P : Components E)
    (e : Edge n) (h : ¬ Reach E e.1 e.2) : Components (e :: E) := by
  let a := P.label e.1
  let b := P.label e.2
  have hab : a ≠ b := fun he => h ((P.correct _ _).mp he)
  let lab : Fin n → Fin n := fun x => merge a b (P.label x)
  refine {
    label := lab
    roots := P.roots.erase b
    unique := P.unique.erase b
    present := ?_
    exactRoots := ?_
    correct := ?_
    count := ?_ }
  · intro x
    apply P.unique.mem_erase_iff.mpr
    refine ⟨merge_ne_right hab _, ?_⟩
    by_cases hx : P.label x = b
    · simp [lab, merge, hx, a, P.present]
    · simp [lab, merge, hx, P.present]
  · intro r hr
    obtain ⟨hrb, hrmem⟩ := P.unique.mem_erase_iff.mp hr
    obtain ⟨x, hx⟩ := P.exactRoots r hrmem
    exact ⟨x, by simp [lab, merge, hx, hrb]⟩
  · intro x y
    constructor
    · intro hxy
      have hm := (merge_eq_iff hab).mp hxy
      have sub : ∀ f ∈ E, f ∈ e :: E := fun f hf => List.mem_cons.mpr (Or.inr hf)
      rcases hm with hs | ⟨hxa, hyb⟩ | ⟨hxb, hya⟩
      · exact Reach.mono ((P.correct _ _).mp hs) sub
      · exact .trans (Reach.mono ((P.correct _ _).mp hxa) sub)
          (.trans (.edge (List.mem_cons.mpr (Or.inl rfl)))
            (Reach.mono ((P.correct _ _).mp hyb.symm) sub))
      · exact .trans (Reach.mono ((P.correct _ _).mp hxb) sub)
          (.trans (.symm (.edge (List.mem_cons.mpr (Or.inl rfl))))
            (Reach.mono ((P.correct _ _).mp hya.symm) sub))
    · intro hxy
      induction hxy with
      | refl => rfl
      | edge hm =>
        rcases List.mem_cons.mp hm with he | he
        · subst he
          simp [lab, merge, a, b]
        · exact congrArg (merge a b) ((P.correct _ _).mpr (.edge he))
      | symm _ ih => exact ih.symm
      | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  · have hb : b ∈ P.roots := P.present e.2
    rw [List.length_erase_of_mem hb]
    have hp := P.count
    have hl : 0 < P.roots.length := List.length_pos_of_mem hb
    simp only [List.length_cons]
    omega

theorem forest_components {n : Nat} (E : List (Edge n)) (h : Forest E) :
    Nonempty (Components E) := by
  induction E with
  | nil => exact ⟨emptyComponents n⟩
  | cons e E ih =>
    obtain ⟨P⟩ := ih h.1
    exact ⟨addComponents P e h.2⟩

theorem forest_edge_bound {n : Nat} (hn : 0 < n) {E : List (Edge n)}
    (h : Forest E) : E.length ≤ n - 1 := by
  obtain ⟨P⟩ := forest_components E h
  have hp := P.count
  have hl : 0 < P.roots.length := List.length_pos_of_mem (P.present ⟨0, hn⟩)
  omega

theorem full_forest_connected {n : Nat} (hn : 0 < n) {E : List (Edge n)}
    (h : Forest E) (hm : E.length = n - 1) : ∀ x y, Reach E x y := by
  obtain ⟨P⟩ := forest_components E h
  have hp := P.count
  have hl : P.roots.length = 1 := by omega
  obtain ⟨r, hr⟩ := List.length_eq_one_iff.mp hl
  intro x y
  apply (P.correct x y).mp
  have hx := P.present x
  have hy := P.present y
  rw [hr] at hx hy
  exact (List.mem_singleton.mp hx).trans (List.mem_singleton.mp hy).symm

def Valid {n : Nat} (G : List (Edge n)) : Prop :=
  G.Nodup ∧ ∀ e ∈ G, e.1 < e.2

def Strong {n : Nat} (G : List (Edge n)) (c : Edge n → Nat) (k : Nat) : Prop :=
  (∀ e ∈ G, c e < k) ∧
  ∀ e ∈ G, ∀ i < k,
    ¬ Reach (G.filter (fun f => c f == i && f != e)) e.1 e.2

def Ordinary {n : Nat} (G : List (Edge n)) (c : Edge n → Nat) (k : Nat) : Prop :=
  (∀ e ∈ G, c e < k) ∧
  ∀ e ∈ G, ¬ Reach (G.filter (fun f => c f == c e && f != e)) e.1 e.2

-- A reversed vertex list of a simple path, including both endpoints.
def Adj {n : Nat} (E : List (Edge n)) (v w : Fin n) : Prop :=
  (v,w) ∈ E ∨ (w,v) ∈ E

inductive SimplePath {n : Nat} (E : List (Edge n)) (u : Fin n) :
    Fin n → List (Fin n) → Prop where
  | base : SimplePath E u u [u]
  | extend {v w vs} : SimplePath E u v vs → Adj E v w →
      w ∉ vs → SimplePath E u w (w :: vs)

theorem SimplePath.endpoint {n : Nat} {E : List (Edge n)} {u v vs}
    (p : SimplePath E u v vs) : v ∈ vs := by cases p <;> simp

theorem SimplePath.nodup {n : Nat} {E : List (Edge n)} {u v vs}
    (p : SimplePath E u v vs) : vs.Nodup := by
  induction p with
  | base => simp
  | extend p a hn ih => exact List.nodup_cons.mpr ⟨hn, ih⟩

theorem SimplePath.member_path {n : Nat} {E : List (Edge n)} {u v vs}
    (p : SimplePath E u v vs) {w : Fin n} (hw : w ∈ vs) :
    ∃ ws, SimplePath E u w ws := by
  induction p with
  | base => simp at hw; subst w; exact ⟨_, .base⟩
  | @extend v w' vs p a hn ih =>
    rcases List.mem_cons.mp hw with he | he
    · subst w; exact ⟨_, .extend p a hn⟩
    · exact ih he

theorem SimplePath.reach {n : Nat} {E : List (Edge n)} {u v vs}
    (p : SimplePath E u v vs) : Reach E u v := by
  induction p with
  | base => exact .refl _
  | extend p a hn ih =>
    rcases a with h | h
    · exact .trans ih (.edge h)
    · exact .trans ih (.symm (.edge h))

def HasPath {n : Nat} (E : List (Edge n)) (u v : Fin n) : Prop :=
  ∃ vs, SimplePath E u v vs

theorem hasPath_step {n : Nat} {E : List (Edge n)} {u v w : Fin n}
    (p : HasPath E u v) (a : Adj E v w) : HasPath E u w := by
  obtain ⟨vs, hp⟩ := p
  by_cases hm : w ∈ vs
  · exact hp.member_path hm
  · exact ⟨_, .extend hp a hm⟩

theorem reach_preserves_path {n : Nat} {E : List (Edge n)} {u v : Fin n}
    (h : Reach E u v) (s : Fin n) : HasPath E s u ↔ HasPath E s v := by
  induction h with
  | refl => rfl
  | edge h =>
    exact ⟨fun p => hasPath_step p (Or.inl h), fun p => hasPath_step p (Or.inr h)⟩
  | symm h ih => exact ih.symm
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem reach_iff_hasPath {n : Nat} {E : List (Edge n)} {u v : Fin n} :
    Reach E u v ↔ HasPath E u v := by
  exact ⟨fun h => (reach_preserves_path h u).mp ⟨_, .base⟩,
    fun ⟨_, p⟩ => p.reach⟩

theorem SimplePath.long_of_nonadj {n : Nat} {E : List (Edge n)} {u v vs}
    (p : SimplePath E u v vs) (hne : u ≠ v) (hna : ¬ Adj E u v) : 3 ≤ vs.length := by
  cases p with
  | base => exact False.elim (hne rfl)
  | extend p a hn =>
    cases p with
    | base => exact False.elim (hna a)
    | extend p' a' hn' =>
      cases p' <;> simp_all

-- Literal broken-cycle witness: an edge e closes a simple path of at least
-- two edges, all of color i, that does not use e itself.
def BrokenCycle {n : Nat} (G : List (Edge n)) (c : Edge n → Nat) (k : Nat) : Prop :=
  ∃ e ∈ G, ∃ i < k, ∃ vs,
    SimplePath (G.filter (fun f => c f == i && f != e)) e.1 e.2 vs ∧ 3 ≤ vs.length

theorem filtered_nonadj {n : Nat} {G : List (Edge n)} (hg : Valid G)
    {c : Edge n → Nat} {i : Nat} {e : Edge n} (he : e ∈ G) :
    ¬ Adj (G.filter (fun f => c f == i && f != e)) e.1 e.2 := by
  intro ha
  rcases ha with ha | ha
  · have hh := (List.mem_filter.mp ha).2
    simp at hh
  · have hh := (List.mem_filter.mp ha).1
    have hl := hg.2 _ hh
    change e.2 < e.1 at hl
    have hr := hg.2 _ he
    omega

theorem strong_iff_literal {n : Nat} {G : List (Edge n)} (hg : Valid G)
    {c : Edge n → Nat} {k : Nat} :
    Strong G c k ↔ (∀ e ∈ G, c e < k) ∧ ¬ BrokenCycle G c k := by
  constructor
  · intro hs
    refine ⟨hs.1, ?_⟩
    rintro ⟨e, he, i, hi, vs, p, hl⟩
    exact hs.2 e he i hi p.reach
  · intro ⟨hr, hn⟩
    refine ⟨hr, ?_⟩
    intro e he i hi hc
    obtain ⟨vs, p⟩ := reach_iff_hasPath.mp hc
    apply hn
    exact ⟨e, he, i, hi, vs, p, p.long_of_nonadj (by have hh := hg.2 e he; omega) (filtered_nonadj hg he)⟩

theorem strong_implies_ordinary {n : Nat} {G : List (Edge n)}
    {c : Edge n → Nat} {k : Nat} (h : Strong G c k) : Ordinary G c k :=
  ⟨h.1, fun e he => h.2 e he (c e) (h.1 e he)⟩

theorem forest_of_ordinary_subset {n : Nat} {G F : List (Edge n)}
    {c : Edge n → Nat} {k i : Nat} (h : Ordinary G c k)
    (hf : F.Nodup) (sub : ∀ f ∈ F, f ∈ G ∧ c f = i) : Forest F := by
  induction F with
  | nil => exact True.intro
  | cons e F ih =>
    obtain ⟨hne, hn⟩ := List.nodup_cons.mp hf
    obtain ⟨heg, hec⟩ := sub e (by simp)
    refine ⟨ih hn (fun f hf => sub f (List.mem_cons.mpr (Or.inr hf))), ?_⟩
    intro hc
    apply h.2 e heg
    apply Reach.mono hc
    intro f hff
    obtain ⟨hfg, hfc⟩ := sub f (List.mem_cons.mpr (Or.inr hff))
    apply List.mem_filter.mpr
    refine ⟨hfg, ?_⟩
    simp [hfc, hec, show f ≠ e from fun hfe => hne (hfe ▸ hff)]

theorem color_forest {n : Nat} {G : List (Edge n)} {c : Edge n → Nat} {k : Nat}
    (h : Ordinary G c k) (hg : G.Nodup) (i : Nat) :
    Forest (G.filter (fun f => c f == i)) := by
  apply forest_of_ordinary_subset h (hg.filter _)
  intro f hf
  simpa using List.mem_filter.mp hf

theorem color_strict_bound {n : Nat} (hn : 2 ≤ n) {G : List (Edge n)}
    (hg : G.Nodup) (hm : n - 1 < G.length) {c : Edge n → Nat} {k i : Nat}
    (h : Strong G c k) (hi : i < k) :
    (G.filter (fun f => c f == i)).length ≤ n - 2 := by
  let F := G.filter (fun f => c f == i)
  have hf : Forest F := color_forest (strong_implies_ordinary h) hg i
  have hn' : 0 < n := by omega
  have hb := forest_edge_bound hn' hf
  change F.length ≤ n - 2
  by_cases hgood : F.length ≤ n - 2
  · exact hgood
  exfalso
  have heq : F.length = n - 1 := by omega
  have hlt : F.length < G.length := by omega
  obtain ⟨e, he, hce⟩ := List.length_filter_lt_length_iff_exists.mp hlt
  have hne : c e ≠ i := by simpa using hce
  have hr := full_forest_connected hn' hf heq e.1 e.2
  apply h.2 e he i hi
  apply Reach.mono hr
  intro f hff
  obtain ⟨hfg, hfc⟩ := List.mem_filter.mp hff
  have hfc' : c f = i := by simpa using hfc
  have hfe : f ≠ e := fun hfe => hne (hfe ▸ hfc')
  simp [hfg, hfc', hfe]

theorem palette_bound {α : Type} (G : List α) (c : α → Nat) (k B : Nat)
    (hr : ∀ e ∈ G, c e < k)
    (hb : ∀ i < k, (G.filter (fun f => c f == i)).length ≤ B) :
    G.length ≤ k * B := by
  induction k generalizing G with
  | zero =>
    cases G with
    | nil => simp
    | cons e E => have := hr e (by simp); omega
  | succ k ih =>
    let p : α → Bool := fun f => c f == k
    let F := G.filter (fun f => !p f)
    have hlen : G.length = (G.filter p).length + F.length := by
      have hh := List.length_eq_countP_add_countP p (l := G)
      rw [List.countP_eq_length_filter, List.countP_eq_length_filter] at hh
      have hp : (fun a => decide (¬p a)) = (fun a => !p a) := by
        funext a
        cases p a <;> rfl
      rw [hp] at hh
      exact hh
    have hF : F.length ≤ k * B := by
      apply ih
      · intro e he
        obtain ⟨heg, hep⟩ := List.mem_filter.mp he
        have hr' := hr e heg
        have hne : c e ≠ k := by simpa [p] using hep
        omega
      · intro i hi
        have hsub : (F.filter (fun f => c f == i)).Sublist (G.filter (fun f => c f == i)) :=
          List.Sublist.filter _ List.filter_sublist
        exact Nat.le_trans hsub.length_le (hb i (by omega))
    have htop : (G.filter p).length ≤ B := hb k (by omega)
    rw [Nat.succ_mul]
    omega

theorem ordinary_density_bound {n : Nat} (hn : 0 < n) {G : List (Edge n)}
    (hg : G.Nodup) {c : Edge n → Nat} {k : Nat} (h : Ordinary G c k) :
    G.length ≤ k * (n - 1) := by
  exact palette_bound G c k (n-1) h.1 (fun i _ => forest_edge_bound hn (color_forest h hg i))

-- Stronger than the saturated obstruction: no strongly woody k-coloring
-- of a graph with more than n-1 edges can have density above k(n-2).
theorem strong_density_bound {n : Nat} (hn : 2 ≤ n) {G : List (Edge n)}
    (hg : G.Nodup) (hm : n - 1 < G.length) {c : Edge n → Nat} {k : Nat}
    (h : Strong G c k) : G.length ≤ k * (n - 2) := by
  exact palette_bound G c k (n-2) h.1 (fun i hi => color_strict_bound hn hg hm h hi)

theorem saturated_no_strong {n k : Nat} (hn : 2 ≤ n) (hk : 2 ≤ k)
    {G : List (Edge n)} (hg : Valid G) (hm : G.length = k * (n-1)) :
    ¬ ∃ c : Edge n → Nat, Strong G c k := by
  intro ⟨c, hc⟩
  have hpos : 0 < n-1 := by omega
  have hmore : n-1 < G.length := by
    rw [hm]
    calc n-1 = 1*(n-1) := by simp
      _ < k*(n-1) := Nat.mul_lt_mul_of_pos_right (by omega) hpos
  have hbound := strong_density_bound hn hg.1 hmore hc
  have hlt : k*(n-2) < k*(n-1) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  omega

-- Direct statement using the literal source predicate.
theorem saturated_has_broken_cycle {n k : Nat} (hn : 2 ≤ n) (hk : 2 ≤ k)
    {G : List (Edge n)} (hg : Valid G) (hm : G.length = k * (n-1))
    (c : Edge n → Nat) (hc : ∀ e ∈ G, c e < k) : BrokenCycle G c k := by
  apply Classical.byContradiction
  intro hb
  exact saturated_no_strong hn hk hg hm
    ⟨c, (strong_iff_literal hg).mpr ⟨hc, hb⟩⟩

-- The arithmetic of two marked-edge intervals in a 2-switch. The
-- old unmarked intervals have length L-1, and the deleted edges have
-- offsets a and b from the preceding marks. The replacement intervals
-- consist of two prefixes or two suffixes and one new edge each.
theorem marked_switch_lengths (L a b : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hab : a+b=L) :
    (a-1)+(b-1)+1=L-1 ∧ (L-1-a)+(L-1-b)+1=L-1 := by omega

theorem switch_two_local_paths_long (h p q : Nat)
    (_hh : 2 ≤ h) (_hp : h ≤ p+1) (hq : h ≤ q+1) : h < p+q+2 := by omega

theorem switch_cross_path_long (h p q : Nat) (hp : h < p) : h < p+q+2 := by omega

#print axioms reach_iff_hasPath
#print axioms strong_iff_literal
#print axioms forest_components
#print axioms forest_edge_bound
#print axioms full_forest_connected
#print axioms strong_implies_ordinary
#print axioms color_forest
#print axioms ordinary_density_bound
#print axioms strong_density_bound
#print axioms saturated_no_strong
#print axioms saturated_has_broken_cycle
#print axioms marked_switch_lengths
#print axioms switch_two_local_paths_long
#print axioms switch_cross_path_long

end StrongArboricity61
