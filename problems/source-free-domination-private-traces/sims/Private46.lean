import Std

/-! Full finite loopless-digraph private-neighbor theorem.
The vertices are any type with a finite, duplicate-free exhaustive list.
No symmetry, connectivity, or twin-freeness is assumed. -/
namespace Private46
noncomputable section
open Classical
local instance (p : Prop) : Decidable p := Classical.propDecidable p

variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

def Dom (s : List V) : Prop := ∀ v, v ∈ s ∨ ∃ u, u ∈ s ∧ arc u v

def Good (s : List V) (x : V) : Prop :=
  ∃ v, v ∉ s ∧ arc x v ∧ ∀ u, u ∈ s → arc u v → u = x

def Internal (s : List V) (x : V) : Prop := ∃ u, u ∈ s ∧ arc u x

def Unique (s : List V) (x z : V) : Prop :=
  arc x z ∧ ∀ u, u ∈ s → arc u z → u = x

def F (p : V → Prop) (s : List V) : List V := s.filter (fun x => decide (p x))

theorem mem_F {p : V → Prop} {s : List V} {x : V} :
    x ∈ F p s ↔ x ∈ s ∧ p x := by simp [F]

theorem nodup_F {p : V → Prop} {s : List V} (h : s.Nodup) : (F p s).Nodup :=
  List.Nodup.sublist List.filter_sublist h

theorem len_F_le (p : V → Prop) (s : List V) : (F p s).length ≤ s.length :=
  List.length_filter_le _ _

theorem partition_length (p : V → Prop) (s : List V) :
    (F p s).length + (F (fun x => ¬ p x) s).length = s.length := by
  induction s with
  | nil => simp [F]
  | cons x s ih =>
    by_cases h : p x <;> simp [F, h, List.filter_cons] at ih ⊢ <;> omega

def MinDom (s : List V) : Prop :=
  s.Nodup ∧ Dom arc s ∧ ∀ t : List V, t.Nodup → Dom arc t → s.length ≤ t.length

def Optimal (s : List V) : Prop :=
  MinDom arc s ∧ ∀ t : List V, t.Nodup → Dom arc t → t.length = s.length →
    (F (Internal arc t) t).length ≤ (F (Internal arc s) s).length

theorem least_nat (p : Nat → Prop) (h : ∃ n, p n) :
    ∃ n, p n ∧ ∀ m, p m → n ≤ m := by
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hlt : ∃ m, m < n ∧ p m
    · obtain ⟨m, hm, hp⟩ := hlt
      exact ih m hm hp
    · exact ⟨n, hn, fun m hp => by apply Classical.byContradiction; intro hc; exact hlt ⟨m, by omega, hp⟩⟩

theorem exists_optimal (vertices : List V) (hu : vertices.Nodup)
    (hall : ∀ v : V, v ∈ vertices) : ∃ s : List V, Optimal arc s := by
  have hex : ∃ k : Nat, ∃ s : List V, s.Nodup ∧ Dom arc s ∧ s.length = k :=
    ⟨vertices.length, vertices, hu, fun v => Or.inl (hall v), rfl⟩
  obtain ⟨g, ⟨s0, hn0, hd0, hl0⟩, hmin⟩ := least_nat _ hex
  have hdef : ∃ d : Nat, ∃ s : List V, s.Nodup ∧ Dom arc s ∧ s.length = g ∧
      g - (F (Internal arc s) s).length = d :=
    ⟨g - (F (Internal arc s0) s0).length, s0, hn0, hd0, hl0, rfl⟩
  obtain ⟨d, ⟨s, hn, hd, hl, hdelta⟩, hbest⟩ := least_nat _ hdef
  refine ⟨s, ⟨⟨hn, hd, ?_⟩, ?_⟩⟩
  · intro t hnt hdt
    rw [hl]
    exact hmin t.length ⟨t,hnt,hdt,rfl⟩
  · intro t hnt hdt hlt
    have hb := hbest (g - (F (Internal arc t) t).length) ⟨t,hnt,hdt,hlt.trans hl,rfl⟩
    have hsle := len_F_le (Internal arc s) s
    have htle := len_F_le (Internal arc t) t
    omega

-- A non-private selected vertex can be removed without uncovering any old exterior vertex.
theorem bad_exterior_covered {s : List V} (hd : Dom arc s) {x z : V}
    (hb : ¬ Good arc s x) (hz : z ∉ s) : ∃ u, u ∈ s.erase x ∧ arc u z := by
  apply Classical.byContradiction
  intro h
  have heq : ∀ u, u ∈ s → arc u z → u = x := by
    intro u hu hau
    apply Classical.byContradiction
    intro hne
    exact h ⟨u, (List.mem_erase_of_ne hne).2 hu, hau⟩
  rcases hd z with hzin | ⟨u,hu,hau⟩
  · exact hz hzin
  · have e := heq u hu hau
    subst u
    exact hb ⟨z,hz,hau,heq⟩

-- If such a vertex were internally dominated, its deletion would dominate everything.
theorem bad_no_internal (loopless : ∀ v, ¬ arc v v) {s : List V}
    (hm : MinDom arc s) {x : V} (hx : x ∈ s) (hb : ¬ Good arc s x) :
    ¬ Internal arc s x := by
  rintro ⟨y,hy,hay⟩
  have hyx : y ≠ x := by intro h; subst y; exact loopless x hay
  have hd : Dom arc (s.erase x) := by
    intro z
    by_cases hz : z ∈ s
    · by_cases e : z = x
      · subst z
        exact Or.inr ⟨y,(List.mem_erase_of_ne hyx).2 hy,hay⟩
      · exact Or.inl ((List.mem_erase_of_ne e).2 hz)
    · exact Or.inr (bad_exterior_covered arc hm.2.1 hb hz)
  have hle := hm.2.2 (s.erase x) (hm.1.erase x) hd
  have hl := List.length_erase_of_mem hx
  have hp := List.length_pos_of_mem hx
  omega

theorem internal_good (loopless : ∀ v, ¬ arc v v) {s : List V}
    (hm : MinDom arc s) {x : V} (hx : x ∈ s) (hi : Internal arc s x) :
    Good arc s x := by
  apply Classical.byContradiction
  intro hb
  exact bad_no_internal arc loopless hm hx hb hi

-- The central exchange: a bad selected vertex must be the sole internal predecessor
-- of some selected vertex when the number of internally dominated vertices is maximal.
theorem bad_has_unique_internal (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) {s : List V} (ho : Optimal arc s)
    {x : V} (hx : x ∈ s) (hb : ¬ Good arc s x) :
    ∃ z, z ∈ s ∧ Unique arc s x z := by
  apply Classical.byContradiction
  intro hnone
  have hxi := bad_no_internal arc loopless ho.1 hx hb
  obtain ⟨y,hay⟩ := sourcefree x
  have hys : y ∉ s := fun h => hxi ⟨y,h,hay⟩
  let t := y :: s.erase x
  have hnt : t.Nodup := List.nodup_cons.mpr
    ⟨fun h => hys (List.mem_of_mem_erase h), ho.1.1.erase x⟩
  have hlt : t.length = s.length := by
    have hp := List.length_pos_of_mem hx
    simp [t, List.length_erase_of_mem hx]
    omega
  have hdt : Dom arc t := by
    intro z
    by_cases hz : z ∈ s
    · by_cases e : z = x
      · subst z
        exact Or.inr ⟨y,List.mem_cons_self,hay⟩
      · exact Or.inl (List.mem_cons_of_mem _ ((List.mem_erase_of_ne e).2 hz))
    · obtain ⟨u,hu,hau⟩ := bad_exterior_covered arc ho.1.2.1 hb hz
      exact Or.inr ⟨u,List.mem_cons_of_mem _ hu,hau⟩
  have hyi : Internal arc t y := by
    obtain ⟨u,hu,hau⟩ := bad_exterior_covered arc ho.1.2.1 hb hys
    exact ⟨u,List.mem_cons_of_mem _ hu,hau⟩
  have hsub : F (Internal arc s) s ⊆ F (Internal arc t) (s.erase x) := by
    intro z hz
    obtain ⟨hzs,hzi⟩ := mem_F.mp hz
    have hzx : z ≠ x := by intro e; subst z; exact hxi hzi
    refine mem_F.mpr ⟨(List.mem_erase_of_ne hzx).2 hzs, ?_⟩
    have hold : ∃ u, u ∈ s.erase x ∧ arc u z := by
      apply Classical.byContradiction
      intro hbad
      have heq : ∀ u, u ∈ s → arc u z → u = x := by
        intro u hu hau
        apply Classical.byContradiction
        intro hne
        exact hbad ⟨u,(List.mem_erase_of_ne hne).2 hu,hau⟩
      obtain ⟨u,hu,hau⟩ := hzi
      have he := heq u hu hau
      subst u
      exact hnone ⟨z,hzs,⟨hau,heq⟩⟩
    obtain ⟨u,hu,hau⟩ := hold
    exact ⟨u,List.mem_cons_of_mem _ hu,hau⟩
  have hle := (nodup_F ho.1.1).length_le_of_subset hsub
  have hopt := ho.2 t hnt hdt hlt
  have hf : F (Internal arc t) t = y :: F (Internal arc t) (s.erase x) := by
    change F (Internal arc t) (y :: s.erase x) = _
    simp [F, List.filter_cons, hyi]
  rw [hf, List.length_cons] at hopt
  omega

-- Finite injection cardinality lemma, proved here over duplicate-free lists.
theorem nodup_map_local {l : List V} (h : l.Nodup) (f : V → V)
    (hinj : ∀ a, a ∈ l → ∀ b, b ∈ l → f a = f b → a = b) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨hna,hnl⟩ := List.nodup_cons.mp h
    apply List.nodup_cons.mpr
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have hba := hinj b (List.mem_cons_of_mem _ hb) a List.mem_cons_self he
      subst b
      exact hna hb
    · exact ih hnl (fun b hb c hc he => hinj b (List.mem_cons_of_mem _ hb) c (List.mem_cons_of_mem _ hc) he)

-- Quantitative stronger property: bad <= internal <= good.
theorem optimal_counts (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) {s : List V} (ho : Optimal arc s) :
    (F (fun x => ¬ Good arc s x) s).length ≤ (F (Internal arc s) s).length ∧
    (F (Internal arc s) s).length ≤ (F (Good arc s) s).length := by
  let bad := F (fun x => ¬ Good arc s x) s
  have hw : ∀ b, b ∈ bad → ∃ z, z ∈ s ∧ Unique arc s b z := by
    intro b hb
    have hh := mem_F.mp hb
    exact bad_has_unique_internal arc loopless sourcefree ho hh.1 hh.2
  let f : V → V := fun b => if h : b ∈ bad then Classical.choose (hw b h) else b
  have hf : ∀ b, b ∈ bad → f b ∈ s ∧ Unique arc s b (f b) := by
    intro b hb
    simp only [f, dif_pos hb]
    exact Classical.choose_spec (hw b hb)
  have hinj : ∀ a, a ∈ bad → ∀ b, b ∈ bad → f a = f b → a = b := by
    intro a ha b hb he
    have hbs := (mem_F.mp hb).1
    have hua := (hf a ha).2
    have hub := (hf b hb).2
    exact (hua.2 b hbs (he.symm ▸ hub.1)).symm
  have hsub : bad.map f ⊆ F (Internal arc s) s := by
    intro z hz
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hz
    subst z
    exact mem_F.mpr ⟨(hf b hb).1,⟨b,(mem_F.mp hb).1,(hf b hb).2.1⟩⟩
  constructor
  · have hle := (nodup_map_local (nodup_F ho.1.1) f hinj).length_le_of_subset hsub
    simpa [bad] using hle
  · apply (nodup_F ho.1.1).length_le_of_subset
    intro z hz
    have hh := mem_F.mp hz
    exact mem_F.mpr ⟨hh.1,internal_good arc loopless ho.1 hh.1 hh.2⟩

-- Full source-faithful universal theorem; no optimality premise beyond finite vertices.
theorem external_private_half (vertices : List V) (hu : vertices.Nodup)
    (hall : ∀ v : V, v ∈ vertices) (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) :
    ∃ s : List V, MinDom arc s ∧ s.length ≤ 2 * (F (Good arc s) s).length := by
  obtain ⟨s,ho⟩ := exists_optimal arc vertices hu hall
  have hc := optimal_counts arc loopless sourcefree ho
  have hp := partition_length (Good arc s) s
  exact ⟨s,ho.1,by omega⟩

#print axioms exists_optimal
#print axioms bad_exterior_covered
#print axioms bad_no_internal
#print axioms bad_has_unique_internal
#print axioms optimal_counts
#print axioms external_private_half
end
end Private46
