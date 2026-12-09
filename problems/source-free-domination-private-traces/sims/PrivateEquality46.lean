import Private46

/-! Equality structure for the all-size external-private-neighbor theorem.
The global cap concerns every minimum dominating set; no optimality premise
is imposed on the graph. The matching lemma derives the entire internal graph. -/
namespace Private46
noncomputable section
open Classical
local instance (p : Prop) : Decidable p := Classical.propDecidable p
variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

abbrev InnerList (s : List V) := F (Internal arc s) s
abbrev GoodList (s : List V) := F (Good arc s) s
abbrev BadList (s : List V) := F (fun x => ¬ Good arc s x) s

def Cap (k : Nat) : Prop := ∀ t : List V, MinDom arc t → (GoodList arc t).length ≤ k

theorem subset_eq_mem {a b : List V} (ha : a.Nodup) (hsub : a ⊆ b)
    (hlen : b.length ≤ a.length) {x : V} (hx : x ∈ b) : x ∈ a := by
  apply Classical.byContradiction
  intro hn
  have hnd : (x::a).Nodup := List.nodup_cons.mpr ⟨hn,ha⟩
  have hs : x::a ⊆ b := by
    intro y hy
    rcases List.mem_cons.mp hy with h | h
    · simpa [h] using hx
    · exact hsub h
  have hh := hnd.length_le_of_subset hs
  simp at hh
  omega

theorem inner_subset_good (loopless : ∀ v, ¬ arc v v) {s : List V}
    (hm : MinDom arc s) : InnerList arc s ⊆ GoodList arc s := by
  intro x hx
  obtain ⟨hs,hi⟩ := mem_F.mp hx
  exact mem_F.mpr ⟨hs,internal_good arc loopless hm hs hi⟩

theorem eq_counts (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k) :
    (BadList arc s).length = k ∧ (InnerList arc s).length = k ∧ (GoodList arc s).length = k := by
  have h := optimal_counts arc loopless sourcefree ho
  have hp := partition_length (Good arc s) s
  have hc := hcap s ho.1
  change (BadList arc s).length ≤ (InnerList arc s).length ∧
    (InnerList arc s).length ≤ (GoodList arc s).length at h
  change (GoodList arc s).length + (BadList arc s).length = s.length at hp
  omega

theorem eq_good_iff_internal (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {x : V} (hx : x ∈ s) : Good arc s x ↔ Internal arc s x := by
  constructor
  · intro hg
    have hc := eq_counts arc loopless sourcefree ho hcap hlen
    have hmem : x ∈ GoodList arc s := mem_F.mpr ⟨hx,hg⟩
    have he := subset_eq_mem (nodup_F ho.1.1) (inner_subset_good arc loopless ho.1)
      (show (GoodList arc s).length ≤ (InnerList arc s).length by omega) hmem
    exact (mem_F.mp he).2
  · exact internal_good arc loopless ho.1 hx

-- The internal graph at equality is exactly a directed matching. Every arc is
-- from a nonprivate member to its sole internally dominated partner.
theorem eq_internal_source (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {z : V} (hz : z ∈ s) (hzi : Internal arc s z) :
    ∃ b, b ∈ s ∧ ¬ Good arc s b ∧ Unique arc s b z ∧
      ∀ w, w ∈ s → arc b w → w = z := by
  let bad := BadList arc s
  have hw : ∀ b, b ∈ bad → ∃ z, z ∈ s ∧ Unique arc s b z := by
    intro b hb
    have h := mem_F.mp hb
    exact bad_has_unique_internal arc loopless sourcefree ho h.1 h.2
  let f : V → V := fun b => if h : b ∈ bad then Classical.choose (hw b h) else b
  have hf : ∀ b, b ∈ bad → f b ∈ s ∧ Unique arc s b (f b) := by
    intro b hb
    simp only [f, dif_pos hb]
    exact Classical.choose_spec (hw b hb)
  have hinj : ∀ a, a ∈ bad → ∀ b, b ∈ bad → f a = f b → a = b := by
    intro a ha b hb he
    exact ((hf a ha).2.2 b (mem_F.mp hb).1 (he.symm ▸ (hf b hb).2.1)).symm
  have hnd := nodup_map_local (nodup_F ho.1.1) f hinj
  have hsub : bad.map f ⊆ InnerList arc s := by
    intro w hw'
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hw'
    subst w
    exact mem_F.mpr ⟨(hf b hb).1,⟨b,(mem_F.mp hb).1,(hf b hb).2.1⟩⟩
  have hc := eq_counts arc loopless sourcefree ho hcap hlen
  have hle : (InnerList arc s).length ≤ (bad.map f).length := by
    simp [bad,List.length_map]
    omega
  have hs : ∀ w, w ∈ s → Internal arc s w → w ∈ bad.map f := by
    intro w hws hwi
    exact subset_eq_mem hnd hsub hle (mem_F.mpr ⟨hws,hwi⟩)
  obtain ⟨b,hb,he⟩ := List.mem_map.mp (hs z hz hzi)
  have hfb := hf b hb
  rw [he] at hfb
  refine ⟨b,(mem_F.mp hb).1,(mem_F.mp hb).2,hfb.2,?_⟩
  intro w hws hbw
  obtain ⟨b',hb',he'⟩ := List.mem_map.mp (hs w hws ⟨b,(mem_F.mp hb).1,hbw⟩)
  have hfb' := hf b' hb'
  rw [he'] at hfb'
  have hbe := hfb'.2.2 b (mem_F.mp hb).1 hbw
  subst b'
  exact he'.symm.trans he

theorem eq_bad_partner (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) :
    ∃ c, c ∈ s ∧ Unique arc s b c ∧ ∀ w, w ∈ s → arc b w → w = c := by
  obtain ⟨c,hcs,huc⟩ := bad_has_unique_internal arc loopless sourcefree ho hb hbad
  obtain ⟨b',hb',_,hu',hout⟩ := eq_internal_source arc loopless sourcefree ho hcap hlen
    hcs ⟨b,hb,huc.1⟩
  have h := huc.2 b' hb' hu'.1
  subst b'
  exact ⟨c,hcs,huc,hout⟩

def Swap (s : List V) (x y : V) := y :: s.erase x

theorem swap_min {s : List V} (hm : MinDom arc s) {x y : V}
    (hx : x ∈ s) (hb : ¬ Good arc s x) (hy : y ∉ s) (hyx : arc y x) :
    MinDom arc (Swap s x y) ∧ (Swap s x y).length = s.length := by
  let t := Swap s x y
  have hnd : t.Nodup := List.nodup_cons.mpr ⟨fun h => hy (List.mem_of_mem_erase h),hm.1.erase x⟩
  have hlen : t.length = s.length := by
    have hp := List.length_pos_of_mem hx
    simp [t,Swap,List.length_erase_of_mem hx]
    omega
  have hdom : Dom arc t := by
    intro z
    by_cases hz : z ∈ s
    · by_cases e : z = x
      · subst z
        exact Or.inr ⟨y,List.mem_cons_self,hyx⟩
      · exact Or.inl (List.mem_cons_of_mem _ ((List.mem_erase_of_ne e).2 hz))
    · obtain ⟨u,hu,hau⟩ := bad_exterior_covered arc hm.2.1 hb hz
      exact Or.inr ⟨u,List.mem_cons_of_mem _ hu,hau⟩
  exact ⟨⟨hnd,hdom,fun u hu hd => hlen.symm ▸ hm.2.2 u hu hd⟩,hlen⟩

-- A swap of a bad b having partner c preserves optimality. The exact
-- new internal set is y plus the old internal set with c removed.
theorem eq_swap (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b c y : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) (hc : c ∈ s)
    (hbc : Unique arc s b c) (hyb : arc y b) :
    let t := Swap s b y
    Optimal arc t ∧ t.length = 2*k ∧ y ∉ s ∧ c ∈ t ∧
      ¬ Good arc t c ∧ Internal arc t y ∧
      (∀ z, z ∈ t → (Internal arc t z ↔ z = y ∨ (z ∈ InnerList arc s ∧ z ≠ c))) := by
  intro t
  have hbi := bad_no_internal arc loopless ho.1 hb hbad
  have hys : y ∉ s := fun h => hbi ⟨y,h,hyb⟩
  have hcb : c ≠ b := fun he => hbi ⟨b,hb,he ▸ hbc.1⟩
  have hct : c ∈ t := List.mem_cons_of_mem _ ((List.mem_erase_of_ne hcb).2 hc)
  obtain ⟨hm,htlen⟩ := swap_min arc ho.1 hb hbad hys hyb
  have hm' : MinDom arc t := hm
  have htlen' : t.length = 2*k := htlen.trans hlen
  have hyi : Internal arc t y := by
    obtain ⟨u,hu,hau⟩ := bad_exterior_covered arc ho.1.2.1 hbad hys
    exact ⟨u,List.mem_cons_of_mem _ hu,hau⟩
  let l := y :: (InnerList arc s).erase c
  have hci : c ∈ InnerList arc s := mem_F.mpr ⟨hc,⟨b,hb,hbc.1⟩⟩
  have hnd : l.Nodup := List.nodup_cons.mpr ⟨fun h => hys (mem_F.mp (List.mem_of_mem_erase h)).1,(nodup_F ho.1.1).erase c⟩
  have hllen : l.length = k := by
    have hn := (eq_counts arc loopless sourcefree ho hcap hlen).2.1
    have hp := List.length_pos_of_mem hci
    simp [l,List.length_erase_of_mem hci]
    omega
  have hsub : l ⊆ InnerList arc t := by
    intro z hz
    rcases List.mem_cons.mp hz with he|he
    · subst z
      exact mem_F.mpr ⟨List.mem_cons_self,hyi⟩
    · have hzis := List.mem_of_mem_erase he
      have hzc : z ≠ c := fun heq => by subst z; exact ((nodup_F ho.1.1).not_mem_erase) he
      obtain ⟨hzs,hzi⟩ := mem_F.mp hzis
      have hzb : z ≠ b := fun heq => hbi (heq ▸ hzi)
      obtain ⟨u,hu,huv⟩ := hzi
      have hub : u ≠ b := by
        intro heq
        subst u
        obtain ⟨b',hb',_,huc,hout⟩ := eq_internal_source arc loopless sourcefree ho hcap hlen
          hc ⟨b,hb,hbc.1⟩
        have h := hbc.2 b' hb' huc.1
        subst b'
        exact hzc (hout z hzs huv)
      exact mem_F.mpr ⟨List.mem_cons_of_mem _ ((List.mem_erase_of_ne hzb).2 hzs),
        ⟨u,List.mem_cons_of_mem _ ((List.mem_erase_of_ne hub).2 hu),huv⟩⟩
  have hupper : (InnerList arc t).length ≤ k :=
    Nat.le_trans ((nodup_F hm'.1).length_le_of_subset (inner_subset_good arc loopless hm')) (hcap t hm')
  have hlower := hnd.length_le_of_subset hsub
  have hieq : (InnerList arc t).length = k := by omega
  have hot : Optimal arc t := by
    refine ⟨hm',?_⟩
    intro u hu hd hul
    have hmu : MinDom arc u := ⟨hu,hd,fun v hv hdom => by rw [hul]; exact hm'.2.2 v hv hdom⟩
    have hle := (nodup_F hu).length_le_of_subset (inner_subset_good arc loopless hmu)
    change (InnerList arc u).length <= (GoodList arc u).length at hle
    have hup := hcap u hmu
    change (InnerList arc u).length ≤ (InnerList arc t).length
    omega
  have hmem : ∀ z, z ∈ InnerList arc t → z ∈ l := fun z hz => subset_eq_mem hnd hsub (by omega) hz
  have hiff : ∀ z, z ∈ t → (Internal arc t z ↔ z = y ∨ (z ∈ InnerList arc s ∧ z ≠ c)) := by
    intro z hz
    constructor
    · intro hi
      have hmz := hmem z (mem_F.mpr ⟨hz,hi⟩)
      rcases List.mem_cons.mp hmz with he|he
      · exact Or.inl he
      · refine Or.inr ⟨List.mem_of_mem_erase he,?_⟩
        intro e
        subst z
        exact ((nodup_F ho.1.1).not_mem_erase) he
    · intro h
      have hlz : z ∈ l := by
        rcases h with he|⟨h1,h2⟩
        · subst z
          exact List.mem_cons_self
        · exact List.mem_cons_of_mem _ ((List.mem_erase_of_ne h2).2 h1)
      exact (mem_F.mp (hsub hlz)).2
  have hci' : ¬ Internal arc t c := by
    intro hi
    rcases (hiff c hct).mp hi with he|⟨_,hne⟩
    · exact hys (he ▸ hc)
    · exact hne rfl
  exact ⟨hot,htlen',hys,hct,fun h => hci' ((eq_good_iff_internal arc loopless sourcefree hot hcap htlen' hct).mp h),hyi,hiff⟩

-- No internally dominated selected vertex has an outgoing internal arc
-- in the equality matching.
theorem eq_internal_no_out (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {x : V} (hx : x ∈ s) (hxi : Internal arc s x) {z : V} (hz : z ∈ s) : ¬ arc x z := by
  intro hxz
  obtain ⟨b,hb,hbad,hu,_⟩ := eq_internal_source arc loopless sourcefree ho hcap hlen hz ⟨x,hx,hxz⟩
  have he := hu.2 x hx hxz
  subst b
  exact hbad (internal_good arc loopless ho.1 hx hxi)

-- The new internal edge after swapping b for y is precisely c -> y.
theorem eq_swap_edge (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b c y : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) (hc : c ∈ s)
    (hbc : Unique arc s b c) (hyb : arc y b) :
    let t := Swap s b y
    Optimal arc t ∧ t.length = 2*k ∧ y ∉ s ∧ c ∈ t ∧
      ¬ Good arc t c ∧ Unique arc t c y ∧
      (∀ z, z ∈ t → ¬ arc y z) := by
  intro t
  obtain ⟨hot,htlen,hys,hct,hcbad,hyi,hiff⟩ := eq_swap arc loopless sourcefree ho hcap hlen hb hbad hc hbc hyb
  have hyt : y ∈ t := List.mem_cons_self
  obtain ⟨d,hdt,hdbad,hdu,hdout⟩ := eq_internal_source arc loopless sourcefree hot hcap htlen hyt hyi
  have hdc : d = c := by
    apply Classical.byContradiction
    intro hne
    have hdi : ¬ Internal arc t d := bad_no_internal arc loopless hot.1 hdt hdbad
    have hdy : d ≠ y := fun he => hdi (he ▸ hyi)
    have hds' : d ∈ s.erase b := (List.mem_cons.mp hdt).resolve_left hdy
    have hds := List.mem_of_mem_erase hds'
    have hdb : d ≠ b := fun he => by subst d; exact ho.1.1.not_mem_erase hds'
    have hdis : ¬ Internal arc s d := fun hi => hdi ((hiff d hdt).mpr (Or.inr ⟨mem_F.mpr ⟨hds,hi⟩,hne⟩))
    have hdbads : ¬ Good arc s d := fun h => hdis ((eq_good_iff_internal arc loopless sourcefree ho hcap hlen hds).mp h)
    obtain ⟨w,hws,huw,_⟩ := eq_bad_partner arc loopless sourcefree ho hcap hlen hds hdbads
    have hwb : w ≠ b := fun he => bad_no_internal arc loopless ho.1 hb hbad ⟨d,hds,he ▸ huw.1⟩
    have hwt : w ∈ t := List.mem_cons_of_mem _ ((List.mem_erase_of_ne hwb).2 hws)
    exact hys (hdout w hwt huw.1 ▸ hws)
  subst d
  exact ⟨hot,htlen,hys,hct,hcbad,hdu,fun z hz => eq_internal_no_out arc loopless sourcefree hot hcap htlen hyt hyi hz⟩

theorem mem_swap_iff {s : List V} (hn : s.Nodup) {b y z : V} :
    z ∈ Swap s b y ↔ z = y ∨ (z ∈ s ∧ z ≠ b) := by
  simp [Swap, List.mem_cons, hn.mem_erase_iff, and_comm]

-- Two exchanges rotate a matched pair around an induced directed triangle.
-- In the old S, y has exactly one selected predecessor, c.
theorem rotate_triangle (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    {s : List V} {k : Nat} (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b c y : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) (hc : c ∈ s)
    (hbc : Unique arc s b c) (hyb : arc y b) :
    let t1 := Swap s b y
    let t2 := Swap t1 c b
    Optimal arc t1 ∧ t1.length = 2*k ∧ Optimal arc t2 ∧ t2.length = 2*k ∧
      y ∉ s ∧ c ∈ t1 ∧ ¬ Good arc t1 c ∧ y ∈ t2 ∧ ¬ Good arc t2 y ∧
      Unique arc s c y ∧ c ∉ t2 ∧ b ∉ t1 ∧
      (∀ z, z ∈ t2 → z = y ∨ (z ∈ s ∧ z ≠ c)) := by
  intro t1 t2
  obtain ⟨ho1,h1len,hys,hc1,hcbad,hcy,hyout⟩ := eq_swap_edge arc loopless sourcefree ho hcap hlen hb hbad hc hbc hyb
  have hbcne : b ≠ c := fun he => loopless b (he.symm ▸ hbc.1)
  have hyc : y ≠ c := fun he => hys (he.symm ▸ hc)
  have hy1 : y ∈ t1 := List.mem_cons_self
  have hb1 : b ∉ t1 := by
    intro h
    rcases (mem_swap_iff ho.1.1).mp h with he|⟨_,hne⟩
    · exact hys (he ▸ hb)
    · exact hne rfl
  obtain ⟨ho2,h2len,_,hy2,hybad,hyb',hbout⟩ := eq_swap_edge arc loopless sourcefree ho1 hcap h1len hc1 hcbad hy1 hcy hbc.1
  have htrace : Unique arc s c y := by
    refine ⟨hcy.1,?_⟩
    intro u hus huy
    by_cases hub : u = b
    · subst u
      exact False.elim (hbout y hy2 huy)
    · have hu1 : u ∈ t1 := (mem_swap_iff ho.1.1).mpr (Or.inr ⟨hus,hub⟩)
      exact hcy.2 u hu1 huy
  have hc2 : c ∉ t2 := by
    intro h
    rcases (mem_swap_iff ho1.1.1).mp h with he|⟨_,hne⟩
    · exact hbcne he.symm
    · exact hne rfl
  have ht2s : ∀ z, z ∈ t2 → z = y ∨ (z ∈ s ∧ z ≠ c) := by
    intro z hz
    rcases (mem_swap_iff ho1.1.1).mp hz with he|⟨hz1,hne⟩
    · subst z
      exact Or.inr ⟨hb,hbcne⟩
    · rcases (mem_swap_iff ho.1.1).mp hz1 with he|⟨hzs,_⟩
      · exact Or.inl he
      · exact Or.inr ⟨hzs,hne⟩
  exact ⟨ho1,h1len,ho2,h2len,hys,hc1,hcbad,hy2,hybad,htrace,hc2,hb1,ht2s⟩

-- The bad member has indegree exactly one in the entire digraph.
theorem equality_bad_unique_predecessor (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) {s : List V} {k : Nat}
    (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b y : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) (hyb : arc y b) :
    ∀ y', arc y' b → y' = y := by
  intro y' hy'b
  apply Classical.byContradiction
  intro hne
  obtain ⟨c,hc,hbc,_⟩ := eq_bad_partner arc loopless sourcefree ho hcap hlen hb hbad
  let t1 := Swap s b y
  let t2 := Swap t1 c b
  obtain ⟨ho1,h1len,ho2,h2len,hys,hc1,hcbad,hy2,hybad,htrace,hc2,hb1,ht2s⟩ :=
    rotate_triangle arc loopless sourcefree ho hcap hlen hb hbad hc hbc hyb
  obtain ⟨_,_,_,_,hy's,_,_,_,_,htrace',_,_,_⟩ :=
    rotate_triangle arc loopless sourcefree ho hcap hlen hb hbad hc hbc hy'b
  have hy'1 : y' ∉ t1 := by
    intro h
    rcases (mem_swap_iff ho.1.1).mp h with he|⟨hs,_⟩
    · exact hne he
    · exact hy's hs
  have hy'2 : y' ∉ t2 := by
    intro h
    rcases ht2s y' h with he|⟨hs,_⟩
    · exact hne he
    · exact hy's hs
  have hyy' : arc y y' := by
    obtain ⟨u,hu,huy'⟩ := bad_exterior_covered arc ho1.1.2.1 hcbad hy'1
    have huc : u ≠ c := fun he => by subst u; exact ho1.1.1.not_mem_erase hu
    rcases (mem_swap_iff ho.1.1).mp (List.mem_of_mem_erase hu) with he|⟨hus,_⟩
    · exact he ▸ huy'
    · exact False.elim (huc (htrace'.2 u hus huy'))
  apply hybad
  refine ⟨y',hy'2,hyy',?_⟩
  intro u hu huy'
  rcases ht2s u hu with he|⟨hus,hne'⟩
  · exact he
  · exact False.elim (hne' (htrace'.2 u hus huy'))

-- Full local structural conclusion: every bad member belongs to an indegree-one
-- directed triangle, with the other selected member its directed partner.
theorem equality_source_triangle (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) {s : List V} {k : Nat}
    (ho : Optimal arc s) (hcap : Cap arc k) (hlen : s.length = 2*k)
    {b : V} (hb : b ∈ s) (hbad : ¬ Good arc s b) :
    ∃ c y, c ∈ s ∧ y ∉ s ∧ b ≠ c ∧ arc b c ∧ arc c y ∧ arc y b ∧
      (∀ u, arc u b → u = y) ∧ (∀ u, arc u c → u = b) ∧ (∀ u, arc u y → u = c) := by
  obtain ⟨c,hc,hbc,_⟩ := eq_bad_partner arc loopless sourcefree ho hcap hlen hb hbad
  obtain ⟨y,hyb⟩ := sourcefree b
  obtain ⟨ho1,h1len,ho2,h2len,hys,hc1,hcbad,hy2,hybad,htrace,_,_,_⟩ :=
    rotate_triangle arc loopless sourcefree ho hcap hlen hb hbad hc hbc hyb
  have hne : b ≠ c := fun he => loopless b (he.symm ▸ hbc.1)
  exact ⟨c,y,hc,hys,hne,hbc.1,htrace.1,hyb,
    equality_bad_unique_predecessor arc loopless sourcefree ho hcap hlen hb hbad hyb,
    equality_bad_unique_predecessor arc loopless sourcefree ho1 hcap h1len hc1 hcbad hbc.1,
    equality_bad_unique_predecessor arc loopless sourcefree ho2 hcap h2len hy2 hybad htrace.1⟩

#print axioms eq_counts
#print axioms eq_good_iff_internal
#print axioms eq_internal_source
#print axioms eq_bad_partner
#print axioms swap_min
#print axioms eq_swap
#print axioms eq_internal_no_out
#print axioms eq_swap_edge
#print axioms rotate_triangle
#print axioms equality_bad_unique_predecessor
#print axioms equality_source_triangle
end
end Private46
