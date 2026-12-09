import Std

set_option linter.unusedSectionVars false

namespace PrivateHalf82

variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

def Dom (s : List V) : Prop := ∀ v, v ∈ s ∨ ∃ u ∈ s, arc u v

def MinDom (s : List V) : Prop := s.Nodup ∧ Dom arc s ∧
  ∀ t : List V, t.Nodup → Dom arc t → s.length ≤ t.length

def External (s : List V) (x : V) : Prop :=
  ∃ v, v ∉ s ∧ arc x v ∧ ∀ u ∈ s, arc u v → u = x

def Inner (s : List V) (x : V) : Prop := ∃ u ∈ s, arc u x

def InnerPrivate (s : List V) (x v : V) : Prop :=
  v ∈ s ∧ arc x v ∧ ∀ u ∈ s, arc u v → u = x

noncomputable def cut (s : List V) (p : V → Prop) : List V := by
  classical
  exact s.filter (fun v => decide (p v))

theorem mem_cut {s : List V} {p : V → Prop} {v : V} :
    v ∈ cut s p ↔ v ∈ s ∧ p v := by
  classical
  simp [cut]

theorem cut_nodup {s : List V} (hs : s.Nodup) (p : V → Prop) : (cut s p).Nodup := by
  classical
  unfold cut
  exact List.Nodup.sublist List.filter_sublist hs

theorem cut_le (s : List V) (p : V → Prop) : (cut s p).length ≤ s.length := by
  classical
  unfold cut
  exact List.length_filter_le _ _

theorem cut_partition (s : List V) (p : V → Prop) :
    (cut s p).length + (cut s (fun v => ¬ p v)).length = s.length := by
  classical
  induction s with
  | nil => simp [cut]
  | cons v s ih =>
    by_cases h : p v
    · simp [cut, h] at ih ⊢; omega
    · simp [cut, h] at ih ⊢; omega

noncomputable def inners (s : List V) := cut s (Inner arc s)
noncomputable def privates (s : List V) := cut s (External arc s)
noncomputable def nonprivates (s : List V) := cut s (fun v => ¬ External arc s v)

-- If x has no private external neighbor, deleting x still covers the old exterior.
theorem old_exterior {s : List V} (hs : Dom arc s) {x v : V}
    (hx : ¬ External arc s x) (hv : v ∉ s) : ∃ u ∈ s, u ≠ x ∧ arc u v := by
  classical
  obtain ⟨u,hu,huv⟩ := (hs v).resolve_left hv
  by_cases e : u = x
  · subst u
    by_cases h : ∃ w ∈ s, w ≠ x ∧ arc w v
    · exact h
    · exfalso
      apply hx
      refine ⟨v,hv,huv,?_⟩
      intro w hw hwv
      by_cases he : w = x
      · exact he
      · exact False.elim (h ⟨w,hw,he,hwv⟩)
  · exact ⟨u,hu,e,huv⟩

-- Every internally dominated member of a minimum set has a private exterior neighbor.
theorem nonprivate_no_inner {s : List V} (hs : MinDom arc s)
    (loopless : ∀ v, ¬ arc v v) {x : V} (hx : x ∈ s) (hn : ¬ External arc s x) :
    ¬ Inner arc s x := by
  rintro ⟨u,hu,hux⟩
  have hne : u ≠ x := by
    intro eq; subst u; exact loopless x hux
  have hd : Dom arc (s.erase x) := by
    intro v
    by_cases hv : v ∈ s
    · by_cases eq : v = x
      · subst v; exact Or.inr ⟨u,(List.mem_erase_of_ne hne).mpr hu,hux⟩
      · exact Or.inl ((List.mem_erase_of_ne eq).mpr hv)
    · obtain ⟨w,hw,hne',hwv⟩ := old_exterior arc hs.2.1 hn hv
      exact Or.inr ⟨w,(List.mem_erase_of_ne hne').mpr hw,hwv⟩
  have hh := hs.2.2 (s.erase x) (hs.1.erase x) hd
  have he := List.length_erase_of_mem hx
  have hp := List.length_pos_of_mem hx
  omega

-- A predecessor of a nonprivate x can replace x in a minimum dominating set.
theorem swap_min {s : List V} (hs : MinDom arc s) {x y : V}
    (hx : x ∈ s) (hn : ¬ External arc s x) (hy : y ∉ s) (hyx : arc y x) :
    MinDom arc (y :: s.erase x) := by
  have hnd : (y :: s.erase x).Nodup := List.nodup_cons.mpr
    ⟨fun h => hy (List.mem_of_mem_erase h),hs.1.erase x⟩
  have hd : Dom arc (y :: s.erase x) := by
    intro v
    by_cases hv : v ∈ s
    · by_cases eq : v = x
      · subst v; exact Or.inr ⟨y,List.mem_cons_self,hyx⟩
      · exact Or.inl (List.mem_cons_of_mem _ ((List.mem_erase_of_ne eq).mpr hv))
    · obtain ⟨w,hw,hne,hwv⟩ := old_exterior arc hs.2.1 hn hv
      exact Or.inr ⟨w,List.mem_cons_of_mem _ ((List.mem_erase_of_ne hne).mpr hw),hwv⟩
  refine ⟨hnd,hd,?_⟩
  intro t ht hd'
  have h := hs.2.2 t ht hd'
  have he := List.length_erase_of_mem hx
  have hp := List.length_pos_of_mem hx
  simp only [List.length_cons]; omega

-- If no internal member is privately dominated by x, every old internally
-- dominated member survives the swap and the newly inserted y is also internal.
theorem improvement {s : List V} (hs : MinDom arc s)
    (loopless : ∀ v, ¬ arc v v) {x y : V} (hx : x ∈ s)
    (hn : ¬ External arc s x) (hy : y ∉ s) (_hyx : arc y x)
    (hno : ¬ ∃ v, InnerPrivate arc s x v) :
    (inners arc s).length < (inners arc (y :: s.erase x)).length := by
  classical
  have hnx := nonprivate_no_inner arc hs loopless hx hn
  have hny : y ∉ inners arc s := by
    intro h; exact hy (mem_cut.mp h).1
  have hd : (y :: inners arc s).Nodup := List.nodup_cons.mpr
    ⟨hny,cut_nodup hs.1 _⟩
  have hsub : y :: inners arc s ⊆ inners arc (y :: s.erase x) := by
    intro v hv
    rcases List.mem_cons.mp hv with e | hv
    · subst v
      obtain ⟨u,hu,hne,huy⟩ := old_exterior arc hs.2.1 hn hy
      exact mem_cut.mpr ⟨List.mem_cons_self,⟨u,List.mem_cons_of_mem _ ((List.mem_erase_of_ne hne).mpr hu),huy⟩⟩
    · obtain ⟨hvS,hiv⟩ := mem_cut.mp hv
      have hvx : v ≠ x := by
        intro e; subst v; exact hnx hiv
      have hret : ∃ u ∈ s, u ≠ x ∧ arc u v := by
        obtain ⟨u,hu,huv⟩ := hiv
        by_cases e : u = x
        · subst u
          by_cases h : ∃ w ∈ s, w ≠ x ∧ arc w v
          · exact h
          · exfalso; apply hno
            refine ⟨v,hvS,huv,?_⟩
            intro w hw hwv
            by_cases hwe : w = x
            · exact hwe
            · exact False.elim (h ⟨w,hw,hwe,hwv⟩)
        · exact ⟨u,hu,e,huv⟩
      obtain ⟨u,hu,hux,huv⟩ := hret
      exact mem_cut.mpr ⟨List.mem_cons_of_mem _ ((List.mem_erase_of_ne hvx).mpr hvS),
        ⟨u,List.mem_cons_of_mem _ ((List.mem_erase_of_ne hux).mpr hu),huv⟩⟩
  have h := hd.length_le_of_subset hsub
  simp only [List.length_cons] at h
  omega

-- The extremal choice forces a distinct internal private witness for each
-- nonprivate selected vertex. Only the standard source-free assumption is used.
theorem internal_witness {s : List V} (hs : MinDom arc s)
    (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    (maxi : ∀ t, MinDom arc t → (inners arc t).length ≤ (inners arc s).length)
    {x : V} (hx : x ∈ s) (hn : ¬ External arc s x) :
    ∃ v, InnerPrivate arc s x v := by
  classical
  obtain ⟨y,hyx⟩ := sourcefree x
  have hy : y ∉ s := by
    intro hm; exact nonprivate_no_inner arc hs loopless hx hn ⟨y,hm,hyx⟩
  by_cases h : ∃ v, InnerPrivate arc s x v
  · exact h
  · have hm := swap_min arc hs hx hn hy hyx
    have hl := improvement arc hs loopless hx hn hy hyx h
    have hu := maxi _ hm
    omega

-- Map the nonprivate members injectively to internally dominated members.
theorem half_for_maximizer {s : List V} (hs : MinDom arc s)
    (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    (maxi : ∀ t, MinDom arc t → (inners arc t).length ≤ (inners arc s).length) :
    s.length ≤ 2*(privates arc s).length := by
  classical
  have hw : ∀ x, x ∈ nonprivates arc s → ∃ v, InnerPrivate arc s x v := by
    intro x hx
    exact internal_witness arc hs loopless sourcefree maxi (mem_cut.mp hx).1 (mem_cut.mp hx).2
  let f (x : V) : V := if h : x ∈ nonprivates arc s then Classical.choose (hw x h) else x
  have hf : ∀ x ∈ nonprivates arc s, InnerPrivate arc s x (f x) := by
    intro x hx; simp only [f,dite_eq_left hx]; exact Classical.choose_spec (hw x hx)
  have hInj : ∀ x ∈ nonprivates arc s, ∀ y ∈ nonprivates arc s, f x = f y → x = y := by
    intro x hx y hy he
    have hfx := hf x hx
    have hfy := hf y hy
    exact hfy.2.2 x (mem_cut.mp hx).1 (he ▸ hfx.2.1)
  have hnd : ((nonprivates arc s).map f).Nodup := by
    apply List.pairwise_map.mpr
    -- strengthen pairwise inequality by keeping membership information
    have hh : ∀ l : List V, l.Nodup → l ⊆ nonprivates arc s →
        List.Pairwise (fun a b => f a ≠ f b) l := by
      intro l; induction l with
      | nil => intro _ _; exact List.Pairwise.nil
      | cons a l ih =>
        intro hn hsub
        apply List.pairwise_cons.mpr
        refine ⟨?_,ih (List.nodup_cons.mp hn).2 (fun z hz => hsub (List.mem_cons_of_mem _ hz))⟩
        intro b hb he
        exact (List.nodup_cons.mp hn).1 (hInj a (hsub List.mem_cons_self) b (hsub (List.mem_cons_of_mem _ hb)) he ▸ hb)
    exact hh _ (cut_nodup hs.1 _) (fun _ h => h)
  have hsub : (nonprivates arc s).map f ⊆ inners arc s := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    have h := hf x hx
    exact mem_cut.mpr ⟨h.1,⟨x,(mem_cut.mp hx).1,h.2.1⟩⟩
  have hcount := hnd.length_le_of_subset hsub
  simp only [List.length_map] at hcount
  have hsub2 : inners arc s ⊆ privates arc s := by
    intro v hv
    obtain ⟨hvs,hiv⟩ := mem_cut.mp hv
    refine mem_cut.mpr ⟨hvs,?_⟩
    by_cases he : External arc s v
    · exact he
    · exact False.elim (nonprivate_no_inner arc hs loopless hvs he hiv)
  have hcount2 := (cut_nodup hs.1 (Inner arc s)).length_le_of_subset hsub2
  have hpart := cut_partition s (External arc s)
  change (privates arc s).length + (nonprivates arc s).length = s.length at hpart
  change (inners arc s).length ≤ (privates arc s).length at hcount2
  omega

-- Elementary bounded extremum lemmas, so no finite-type or Mathlib axiom is hidden.
theorem nat_min (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k, P k → n ≤ k := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hh : ∀ k, P k → n ≤ k
    · exact ⟨n,hn,hh⟩
    · have hsmall : ∃ k, P k ∧ k < n := by
        by_cases he : ∃ k, P k ∧ k < n
        · exact he
        · exfalso; apply hh; intro k hk
          by_cases hle : n ≤ k
          · exact hle
          · exact False.elim (he ⟨k,hk,by omega⟩)
      obtain ⟨k,hk,hkn⟩ := hsmall
      exact ih k hkn hk

theorem nat_max (P : Nat → Prop) (bound : Nat) (hb : ∀ n, P n → n ≤ bound)
    (h : ∃ n, P n) : ∃ n, P n ∧ ∀ k, P k → k ≤ n := by
  classical
  let Q (i : Nat) : Prop := ∃ n, P n ∧ i = bound-n
  obtain ⟨i,hi,hmin⟩ := nat_min Q (by obtain ⟨n,hn⟩ := h; exact ⟨bound-n,n,hn,rfl⟩)
  obtain ⟨n,hn,hin⟩ := hi
  refine ⟨n,hn,?_⟩
  intro k hk
  have hh := hmin (bound-k) ⟨k,hk,rfl⟩
  have hbn := hb n hn
  have hbk := hb k hk
  omega

-- Literal all-size theorem. An exhaustive nodup universe is the finite-set
-- witness. This includes the empty graph and arbitrary bidirectional arcs.
theorem source_free_half (univ : List V) (huniv : univ.Nodup)
    (hall : ∀ v : V, v ∈ univ) (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) :
    ∃ s : List V, MinDom arc s ∧ s.length ≤ 2*(privates arc s).length := by
  classical
  let P (k : Nat) : Prop := ∃ s : List V, s.Nodup ∧ Dom arc s ∧ s.length = k
  obtain ⟨g,hg,hmin⟩ := nat_min P ⟨univ.length,univ,huniv,fun v => Or.inl (hall v),rfl⟩
  obtain ⟨s,hsn,hsd,hsl⟩ := hg
  have hs : MinDom arc s := ⟨hsn,hsd,fun t ht hd => hsl.symm ▸ hmin t.length ⟨t,ht,hd,rfl⟩⟩
  let Q (k : Nat) : Prop := ∃ t : List V, MinDom arc t ∧ (inners arc t).length = k
  have hb : ∀ k, Q k → k ≤ g := by
    intro k hk
    obtain ⟨t,ht,he⟩ := hk
    have hlen := ht.2.2 s hs.1 hs.2.1
    have hcut := cut_le t (Inner arc t)
    change (inners arc t).length ≤ t.length at hcut
    omega
  obtain ⟨k,hk,hmax⟩ := nat_max Q g hb ⟨(inners arc s).length,s,hs,rfl⟩
  obtain ⟨t,ht,he⟩ := hk
  have hm : ∀ r, MinDom arc r → (inners arc r).length ≤ (inners arc t).length := by
    intro r hr
    rw [he]
    exact hmax _ ⟨r,hr,rfl⟩
  exact ⟨t,ht,half_for_maximizer arc ht loopless sourcefree hm⟩

#print axioms old_exterior
#print axioms nonprivate_no_inner
#print axioms swap_min
#print axioms improvement
#print axioms internal_witness
#print axioms half_for_maximizer
#print axioms source_free_half
end PrivateHalf82
