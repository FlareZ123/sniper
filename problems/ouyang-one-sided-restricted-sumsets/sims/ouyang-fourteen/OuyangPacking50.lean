import Std

/-! Independent finite-list kernel for one-sided degree-one omission packing.
This does not formalize Pollard, Dyson compression, or the C++ traversal. -/
namespace OuyangPacking50

abbrev Disjoint {C : Type} (a b : List C) : Prop :=
  ∀ c ∈ a, c ∉ b

def Packed {R C : Type} (mask : R → List C) (rows : List R) : Prop :=
  rows.Nodup ∧ rows.Pairwise (fun a b => Disjoint (mask a) (mask b))

theorem disjoint_symm {C : Type} {a b : List C} (h : Disjoint a b) : Disjoint b a := by
  intro c hc ha
  exact h c ha hc

theorem pair_disjoint {R C : Type} {mask : R → List C} {rows : List R}
    (h : rows.Pairwise (fun a b => Disjoint (mask a) (mask b)))
    {a b : R} (ha : a ∈ rows) (hb : b ∈ rows) (hab : a ≠ b) :
    Disjoint (mask a) (mask b) := by
  induction rows with
  | nil => simp at ha
  | cons r rs ih =>
    have hp := List.pairwise_cons.mp h
    rcases List.mem_cons.mp ha with h | ha
    · subst a
      rcases List.mem_cons.mp hb with hh | hb
      · exact False.elim (hab hh.symm)
      · exact hp.1 b hb
    · rcases List.mem_cons.mp hb with hh | hb
      · subst b
        exact disjoint_symm (hp.1 a ha)
      · exact ih hp.2 ha hb

theorem packed_sublist {R C : Type} {mask : R → List C} {a b : List R}
    (hs : a.Sublist b) (h : Packed mask b) : Packed mask a :=
  ⟨List.Pairwise.sublist hs h.1, List.Pairwise.sublist hs h.2⟩

theorem packed_insert {R C : Type} {mask : R → List C} {a : R} {rows : List R}
    (h : Packed mask rows) (hn : a ∉ rows)
    (hd : ∀ b ∈ rows, Disjoint (mask a) (mask b)) : Packed mask (a :: rows) :=
  ⟨List.pairwise_cons.mpr ⟨fun _b hb e => hn (e ▸ hb), h.1⟩,
   List.pairwise_cons.mpr ⟨hd,h.2⟩⟩

-- Empty masks represent distinct rows and are never deduplicated.
theorem add_empty {R C : Type} {mask : R → List C} {a : R} {rows : List R}
    (h : Packed mask rows) (hn : a ∉ rows) (he : mask a = []) :
    Packed mask (a :: rows) := by
  apply packed_insert h hn
  intro _b _hb c hc
  rw [he] at hc
  simp at hc

-- The flattened list of omissions counts each color at most once.
theorem flat_nodup {R C : Type} {mask : R → List C} {rows : List R}
    (h : rows.Pairwise (fun a b => Disjoint (mask a) (mask b)))
    (hm : ∀ a ∈ rows, (mask a).Nodup) : (rows.flatMap mask).Nodup := by
  induction rows with
  | nil => simp
  | cons a rs ih =>
    rw [List.flatMap_cons, List.nodup_append]
    have hp := List.pairwise_cons.mp h
    refine ⟨hm a (by simp), ih hp.2 (fun r hr => hm r (by simp [hr])), ?_⟩
    intro c hc d hd he
    subst d
    obtain ⟨b,hb,hcb⟩ := List.mem_flatMap.mp hd
    exact hp.1 b hb c hc hcb

theorem flat_budget {R C : Type} {mask : R → List C} {rows : List R} {pool : List C}
    [DecidableEq C]
    (h : Packed mask rows) (hm : ∀ a ∈ rows, (mask a).Nodup)
    (hs : ∀ a ∈ rows, ∀ c ∈ mask a, c ∈ pool) :
    (rows.flatMap mask).length ≤ pool.length := by
  apply List.Nodup.length_le_of_subset (flat_nodup h.2 hm)
  intro c hc
  obtain ⟨a,ha,hca⟩ := List.mem_flatMap.mp hc
  exact hs a ha c hca

-- Count all rows with masks of size at least two by charging their omissions.
theorem heavy_count {R C : Type} (mask : R → List C) (rows : List R)
    (h : ∀ a ∈ rows, 2 ≤ (mask a).length) :
    2 * rows.length ≤ (rows.flatMap mask).length := by
  induction rows with
  | nil => simp
  | cons a rs ih =>
    have ha := h a (by simp)
    have ht := ih (fun r hr => h r (by simp [hr]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    omega

-- There is a row outside any chosen h-position set with at most one omitted
-- color if h + floor(available colors / 2) is smaller than the target count.
theorem anchor_exists {R C : Type} [DecidableEq R] [DecidableEq C]
    {mask : R → List C} {rows forbidden : List R} {pool : List C}
    (hp : Packed mask rows) (hm : ∀ a ∈ rows, (mask a).Nodup)
    (hc : ∀ a ∈ rows, ∀ c ∈ mask a, c ∈ pool)
    (hn : forbidden.length + pool.length / 2 < rows.length) :
    ∃ a ∈ rows, a ∉ forbidden ∧ (mask a).length ≤ 1 := by
  let outside := rows.filter (fun a => !(forbidden.contains a))
  let inside := rows.filter (fun a => forbidden.contains a)
  have subO : outside.Sublist rows := List.filter_sublist
  have subI : inside.Sublist rows := List.filter_sublist
  have hin : inside.length ≤ forbidden.length := by
    apply List.Nodup.length_le_of_subset (packed_sublist subI hp).1
    intro a ha
    simpa [inside] using (List.mem_filter.mp ha).2
  have hlen : rows.length = inside.length + outside.length := by
    simpa [inside,outside,List.countP_eq_length_filter] using
      (List.length_eq_countP_add_countP (fun a => forbidden.contains a) (l := rows))
  apply Classical.byContradiction
  intro hnone
  have hh : ∀ a ∈ outside, 2 ≤ (mask a).length := by
    intro a ha
    have ha' : a ∈ rows ∧ a ∉ forbidden := by simpa [outside] using ha
    have hnot : ¬ (mask a).length ≤ 1 := by
      intro hsmall
      exact hnone ⟨a,ha'.1,ha'.2,hsmall⟩
    omega
  have hbudget := flat_budget (packed_sublist subO hp)
    (fun a ha => hm a (subO.subset ha))
    (fun a ha c hca => hc a (subO.subset ha) c hca)
  have hcharge := heavy_count mask outside hh
  omega

-- Replacement by a nonempty submask preserves all disjointness and row count.
theorem replace_by_submask {R C : Type} [DecidableEq R]
    {mask : R → List C} {rows : List R} {a b : R}
    (hp : Packed mask rows) (hb : b ∈ rows) (hab : a ≠ b)
    (hne : mask a ≠ []) (hs : ∀ c ∈ mask a, c ∈ mask b) :
    Packed mask (a :: rows.erase b) ∧ (a :: rows.erase b).length = rows.length := by
  have ha : a ∉ rows := by
    intro ha
    cases hma : mask a with
    | nil => exact hne hma
    | cons c cs =>
      have hc : c ∈ mask a := by simp [hma]
      exact pair_disjoint hp.2 ha hb hab c hc (hs c hc)
  have hsub : (rows.erase b).Sublist rows := List.erase_sublist
  refine ⟨packed_insert (packed_sublist hsub hp) (fun h => ha (hsub.subset h)) ?_, ?_⟩
  · intro r hr c hc hcr
    have hr' := hsub.subset hr
    have hbr : b ≠ r := by
      intro e
      subst r
      exact (List.Nodup.not_mem_erase hp.1) hr
    exact pair_disjoint hp.2 hb hr' hbr c (hs c hc) hcr
  · have hlen := List.length_erase_of_mem hb
    have hn : 0 < rows.length := List.length_pos_of_mem hb
    simp only [List.length_cons,hlen]
    omega

-- A singleton may be forced, either by appending it or by substituting for
-- the unique currently selected row containing its color.
theorem force_singleton {R C : Type} [DecidableEq R] [DecidableEq C]
    {mask : R → List C} {rows : List R} {a : R} {c : C}
    (hp : Packed mask rows) (hmask : mask a = [c]) :
    ∃ out : List R, Packed mask out ∧ a ∈ out ∧ rows.length ≤ out.length ∧
      (∀ r ∈ out, r = a ∨ r ∈ rows) := by
  by_cases ha : a ∈ rows
  · exact ⟨rows,hp,ha,Nat.le_refl _,fun _ hr => Or.inr hr⟩
  by_cases hc : ∃ b ∈ rows, c ∈ mask b
  · obtain ⟨b,hb,hcb⟩ := hc
    have hab : a ≠ b := by intro e; exact ha (e ▸ hb)
    have hs : ∀ d ∈ mask a, d ∈ mask b := by
      intro d hd
      have hd' : d = c := by simpa [hmask] using hd
      simpa [hd'] using hcb
    obtain ⟨hpack,hlen⟩ := replace_by_submask hp hb hab (by simp [hmask]) hs
    refine ⟨a :: rows.erase b,hpack,by simp,by omega,?_⟩
    intro r hr
    rcases List.mem_cons.mp hr with hr | hr
    · exact Or.inl hr
    · exact Or.inr (List.erase_sublist.subset hr)
  · refine ⟨a :: rows, packed_insert hp ha ?_, by simp, by simp, ?_⟩
    · intro r hr d hd hrd
      have hd' : d = c := by simpa [hmask] using hd
      exact hc ⟨r,hr,hd' ▸ hrd⟩
    · intro r hr
      exact List.mem_cons.mp hr

-- Submask compression for a whole collection of nonempty masks: replacing
-- each row by a retained row with a nonempty contained mask cannot identify
-- two disjoint original rows, even if the representative map is noninjective
-- on the entire universe of rows.
theorem compress_pack {R C : Type} {mask : R → List C} {rows : List R}
    (hp : Packed mask rows) (rep : R → R)
    (hne : ∀ a ∈ rows, mask (rep a) ≠ [])
    (hs : ∀ a ∈ rows, ∀ c ∈ mask (rep a), c ∈ mask a) :
    Packed mask (rows.map rep) ∧ (rows.map rep).length = rows.length := by
  have hd : (rows.map rep).Pairwise (fun a b => Disjoint (mask a) (mask b)) := by
    have hp' : rows.Pairwise (fun a b => Disjoint (mask (rep a)) (mask (rep b))) := by
      apply hp.2.imp_of_mem
      intro a b ha hb h c hca hcb
      exact h c (hs a ha c hca) (hs b hb c hcb)
    exact List.Pairwise.map rep (fun _ _ h => h) hp'
  refine ⟨⟨?_,hd⟩,List.length_map rep⟩
  apply hd.imp_of_mem
  intro a b ha hb h hab
  subst b
  obtain ⟨r,hr,hra⟩ := List.mem_map.mp ha
  have hn := hne r hr
  rw [hra] at hn
  cases hma : mask a with
  | nil => exact hn hma
  | cons c cs =>
    have hc : c ∈ mask a := by simp [hma]
    exact h c hc hc

-- Literal modular columns: a forbidden pair is forced whenever its sum
-- is outside X.  This establishes the exact packing bridge, independent of
-- all correlation and gap relaxations.
def omissions (p : Nat) (B X : List Nat) (a : Nat) : List Nat :=
  B.filter (fun b => !(X.contains ((a+b)%p)))

theorem mem_omissions {p a b : Nat} {B X : List Nat} :
    b ∈ omissions p B X a ↔ b ∈ B ∧ (a+b)%p ∉ X := by
  simp [omissions]

theorem omissions_nodup (p : Nat) (B X : List Nat) (a : Nat)
    (hB : B.Nodup) : (omissions p B X a).Nodup :=
  List.Pairwise.sublist List.filter_sublist hB

def DegreeOne (A B : List Nat) (R : Nat → Nat → Prop) : Prop :=
  ∀ b ∈ B, ∀ a ∈ A, ∀ a' ∈ A, R a b → R a' b → a = a'

def Covered (p : Nat) (A B X : List Nat) (R : Nat → Nat → Prop) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, ¬ R a b → (a+b)%p ∈ X

theorem packed_iff_relation (p : Nat) (A B X : List Nat) :
    Packed (omissions p B X) A ↔
    A.Nodup ∧ ∃ R : Nat → Nat → Prop, DegreeOne A B R ∧ Covered p A B X R := by
  constructor
  · intro hp
    refine ⟨hp.1, fun a b => (a+b)%p ∉ X, ?_, ?_⟩
    · intro b hb a ha a' ha' h h'
      by_cases he : a = a'
      · exact he
      · exact False.elim (pair_disjoint hp.2 ha ha' he b
          (mem_omissions.mpr ⟨hb,h⟩) (mem_omissions.mpr ⟨hb,h'⟩))
    · intro a _ha b _hb h
      exact Classical.byContradiction h
  · rintro ⟨hn,R,hd,hcov⟩
    refine ⟨hn, ?_⟩
    apply hn.imp_of_mem
    intro a a' ha ha' hne b hb hb'
    obtain ⟨hB,hX⟩ := mem_omissions.mp hb
    obtain ⟨_,hX'⟩ := mem_omissions.mp hb'
    have hR : R a b := Classical.byContradiction (fun h => hX (hcov a ha b hB h))
    have hR' : R a' b := Classical.byContradiction (fun h => hX' (hcov a' ha' b hB h))
    exact hne (hd b hB a ha a' ha' hR hR')

-- A singleton can be forced without displacing any previously selected
-- row whose mask avoids its color. This also protects earlier distinct
-- singleton choices and all empty rows.
theorem force_singleton_protected {R C : Type} [DecidableEq R] [DecidableEq C]
    {mask : R → List C} {rows : List R} {a : R} {c : C}
    (hp : Packed mask rows) (hmask : mask a = [c]) :
    ∃ out : List R, Packed mask out ∧ a ∈ out ∧ rows.length ≤ out.length ∧
      (∀ r ∈ out, r = a ∨ r ∈ rows) ∧
      (∀ r ∈ rows, c ∉ mask r → r ∈ out) := by
  by_cases ha : a ∈ rows
  · exact ⟨rows,hp,ha,Nat.le_refl _,fun _ hr => Or.inr hr,fun _ hr _ => hr⟩
  by_cases hc : ∃ b ∈ rows, c ∈ mask b
  · obtain ⟨b,hb,hcb⟩ := hc
    have hab : a ≠ b := by intro e; exact ha (e ▸ hb)
    have hs : ∀ d ∈ mask a, d ∈ mask b := by
      intro d hd
      have hd' : d = c := by simpa [hmask] using hd
      simpa [hd'] using hcb
    obtain ⟨hpack,hlen⟩ := replace_by_submask hp hb hab (by simp [hmask]) hs
    refine ⟨a :: rows.erase b,hpack,by simp,by omega,?_,?_⟩
    · intro r hr
      rcases List.mem_cons.mp hr with hr | hr
      · exact Or.inl hr
      · exact Or.inr (List.erase_sublist.subset hr)
    · intro r hr hrc
      have hrb : r ≠ b := by intro e; subst r; exact hrc hcb
      exact List.mem_cons.mpr (Or.inr ((List.mem_erase_of_ne hrb).mpr hr))
  · refine ⟨a :: rows, packed_insert hp ha ?_, by simp, by simp, ?_, ?_⟩
    · intro r hr d hd hrd
      have hd' : d = c := by simpa [hmask] using hd
      exact hc ⟨r,hr,hd' ▸ hrd⟩
    · intro r hr
      exact List.mem_cons.mp hr
    · intro r hr _
      exact List.mem_cons.mpr (Or.inr hr)

-- Color-pivot packing recurrence: a solution either avoids color c in
-- every row, or has exactly one row b using c and a residual solution
-- avoiding all of b's colors. The residual row count is exactly one less.
theorem color_split {R C : Type} [DecidableEq R] [DecidableEq C]
    {mask : R → List C} {rows : List R} (hp : Packed mask rows) (c : C) :
    (∀ a ∈ rows, c ∉ mask a) ∨
    ∃ b ∈ rows, c ∈ mask b ∧ Packed mask (rows.erase b) ∧
      (rows.erase b).length + 1 = rows.length ∧
      (∀ a ∈ rows.erase b, Disjoint (mask a) (mask b)) := by
  by_cases h : ∃ b ∈ rows, c ∈ mask b
  · obtain ⟨b,hb,hcb⟩ := h
    have sub : (rows.erase b).Sublist rows := List.erase_sublist
    refine Or.inr ⟨b,hb,hcb,packed_sublist sub hp,?_,?_⟩
    · have hlen := List.length_erase_of_mem hb
      have hpos := List.length_pos_of_mem hb
      omega
    · intro a ha
      exact pair_disjoint hp.2 (sub.subset ha) hb ((hp.1.mem_erase_iff.mp ha).1)
  · exact Or.inl (fun a ha hca => h ⟨a,ha,hca⟩)

-- The packing of compulsory bad masks is a sound necessary relaxation of
-- packing the true omissions, including empty compulsory masks.
theorem compulsory_relaxation {R C : Type} {mask forced : R → List C}
    {rows : List R} (hp : Packed mask rows)
    (h : ∀ a ∈ rows, ∀ c ∈ forced a, c ∈ mask a) : Packed forced rows := by
  refine ⟨hp.1,?_⟩
  apply hp.2.imp_of_mem
  intro a b ha hb hd c hca hcb
  exact hd c (h a ha c hca) (h b hb c hcb)

#print axioms packed_iff_relation
#print axioms force_singleton_protected
#print axioms color_split
#print axioms compulsory_relaxation

#print axioms flat_budget
#print axioms anchor_exists
#print axioms add_empty
#print axioms replace_by_submask
#print axioms force_singleton
#print axioms compress_pack

end OuyangPacking50
