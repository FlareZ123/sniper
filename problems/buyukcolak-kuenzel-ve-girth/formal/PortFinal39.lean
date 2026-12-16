import PortLocal39
namespace PortRigidity39
set_option maxHeartbeats 800000

/-- A duplicate-free subset of the same size is the whole target set. -/
theorem full_subset (X Y : List Nat) (hn : X.Nodup) (hs : X ⊆ Y)
    (hl : X.length = Y.length) : Y ⊆ X := by
  intro y hy
  apply Classical.byContradiction
  intro hny
  have hsub : X ⊆ Y.erase y := by
    intro x hx
    have hne : x ≠ y := by intro he; exact hny (he ▸ hx)
    exact (List.mem_erase_of_ne hne).mpr (hs hx)
  have h := hn.length_le_of_subset hsub
  have hlen := List.length_erase_of_mem hy
  have hpos := List.length_pos_of_mem hy
  omega

def partner (G : PortGraph) (e : Nat) (C : List Nat) (f : Nat) : Nat :=
  (C.filter (mono G e f)).headD f

theorem partner_spec {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) {f : Nat} (hf : f∈B) :
    partner G e C f ∈ C ∧ mono G e f (partner G e C f) = true := by
  have hn : C.filter (mono G e f) ≠ [] := by
    intro h
    have h1 := L.degreeOne f hf
    rw [h] at h1
    contradiction
  exact List.mem_filter.mp (headD_mem_of_nonempty hn f)

/-- Two cubic blocks in the opposite class already need four cubic neighbors
when the opposite class has exactly two vertices. -/
theorem no_two_by_two {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) (hXB : X ⊆ B) (hX : X.length=2) (hC : C.length≤3) : False := by
  have h0 : 0 < X.length := by omega
  have h1 : 1 < X.length := by omega
  let f := X[0]
  let g := X[1]
  have hf : f ∈ X := List.getElem_mem h0
  have hg : g ∈ X := List.getElem_mem h1
  have hfg : f ≠ g := by
    intro he
    have h := L.Xn.getElem_inj |>.mp he
    contradiction
  have hfc := L.Bc (hXB hf)
  have hgc := L.Bc (hXB hg)
  by_cases hcolor : G.P e f = G.P e g
  · let h := w f
    let k := w g
    have hh := L.w_mem f hf
    have hk := L.w_mem g hg
    have hwe := w_different_port L hf
    have hke := w_different_port L hg
    have hhf : h ≠ f := by intro he; exact hwe (congrArg (G.P e) he)
    have hhg : h ≠ g := by intro he; exact hwe ((congrArg (G.P e) he).trans hcolor.symm)
    have hkg : k ≠ g := by intro he; exact hke (congrArg (G.P e) he)
    have hkf : k ≠ f := by intro he; exact hke ((congrArg (G.P e) he).trans hcolor)
    have hhk : h ≠ k := fun he => hfg (w_same_color_injective L hf hg hcolor he)
    have hn : [f,g,h,k].Nodup := by
      simp [List.nodup_cons,hfg,hhf.symm,hkf.symm,hhg.symm,hkg.symm,hhk]
    change h∈C at hh
    change k∈C at hk
    have hs : [f,g,h,k] ⊆ C := by simp [hfc,hgc,hh,hk,List.subset_def]
    have hl := hn.length_le_of_subset hs
    simp at hl
    omega
  · let h := partner G e C f
    let k := partner G e C g
    obtain ⟨hh,hM⟩ := partner_spec L (hXB hf)
    obtain ⟨hk,hN⟩ := partner_spec L (hXB hg)
    change h∈C at hh
    change k∈C at hk
    change mono G e f h = true at hM
    change mono G e g k = true at hN
    obtain ⟨hEf,_,_,hp⟩ := mono_spec.mp hM
    obtain ⟨hEg,_,_,hq⟩ := mono_spec.mp hN
    have hhf : h ≠ f := by intro he; rw [he,G.loop] at hEf; contradiction
    have hkg : k ≠ g := by intro he; rw [he,G.loop] at hEg; contradiction
    have hhg : h ≠ g := by intro he; exact hcolor (hp.trans (congrArg (G.P e) he))
    have hkf : k ≠ f := by intro he; exact hcolor ((hq.trans (congrArg (G.P e) he)).symm)
    have hhk : h ≠ k := by intro he; exact hcolor (hp.trans ((congrArg (G.P e) he).trans hq.symm))
    have hn : [f,g,h,k].Nodup := by
      simp [List.nodup_cons,hfg,hhf.symm,hkf.symm,hhg.symm,hkg.symm,hhk]
    have hs : [f,g,h,k] ⊆ C := by simp [hfc,hgc,hh,hk,List.subset_def]
    have hl := hn.length_le_of_subset hs
    simp at hl
    omega

def nonisolated (G : PortGraph) (e : Nat) (C : List Nat) : List Nat :=
  C.filter (fun u => !(C.filter (mono G e u)).isEmpty)

theorem all_nonisolated_cubic_opposite {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) (hb : B.length=4) (hN : (nonisolated G e C).length≤4) :
    nonisolated G e C ⊆ B := by
  have hs : B ⊆ nonisolated G e C := by
    intro f hf
    apply List.mem_filter.mpr
    refine ⟨L.Bc hf,?_⟩
    simpa using Exists.intro (partner G e C f) (partner_spec L hf)
  have hl := L.Bn.length_le_of_subset hs
  exact full_subset B (nonisolated G e C) L.Bn hs (by omega)

theorem partner_in_four {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) (hb : B.length=4) (hN : (nonisolated G e C).length≤4)
    {f : Nat} (hf : f∈B) : partner G e C f ∈ B.erase f := by
  obtain ⟨hh,hm⟩ := partner_spec L hf
  let h := partner G e C f
  have hm' : mono G e h f = true := (mono_sym G e h f).trans hm
  have hmem : f ∈ C.filter (mono G e h) := List.mem_filter.mpr ⟨L.Bc hf,hm'⟩
  have hne : h ≠ f := by
    intro he
    have hE := (mono_spec.mp hm).1
    change G.E f h = true at hE
    rw [he,G.loop] at hE
    contradiction
  have hpos := List.length_pos_of_mem hmem
  have hnon : h ∈ nonisolated G e C := by
    apply List.mem_filter.mpr
    exact ⟨hh, by simpa using Exists.intro f (List.mem_filter.mp hmem)⟩
  exact L.Bn.mem_erase_iff.mpr ⟨hne,all_nonisolated_cubic_opposite L hb hN hnon⟩

/-- Two different smaller-class blocks cannot use the same same-color partner
of a fixed opposite cubic block: their four repeated ports lift a C4. -/
theorem partner_cross_injective (G : PortGraph) (e e' f h : Nat)
    (hn : [e,f,e',h].Nodup) (hf : Cubic G f) (hh : Cubic G h)
    (hef : G.E e f = true) (heh : G.E e h = true)
    (he'f : G.E e' f = true) (he'h : G.E e' h = true)
    (hm : mono G e f h = true) (hm' : mono G e' f h = true) : False := by
  obtain ⟨hE,hp,hq,hr⟩ := mono_spec.mp hm
  obtain ⟨_,hp',hq',hr'⟩ := mono_spec.mp hm'
  have hfe := (G.sym f e).trans hef
  have hfe' := (G.sym f e').trans he'f
  have hhe := (G.sym h e).trans heh
  have hhe' := (G.sym h e').trans he'h
  exact G.no4 e f e' h hn hef hfe' he'h hhe hr
    (other_port_unique _ _ _ (hf h hE) (hf e hfe) (hf e' hfe') hp hp') hr'
    (other_port_unique _ _ _ (hh f ((G.sym h f).trans hE)) (hh e' hhe') (hh e hhe) hq' hq)

/-- With four cubic opposite vertices, the partners of each one are different
for all A-blocks. Hence |A|<=3; at equality all opposite pairs are edges. -/
theorem four_partner_bound (G : PortGraph) (A X B : List Nat)
    (C : Nat → List Nat) (w : Nat → Nat → Nat)
    (hAn : A.Nodup) (hdisj : ∀ a∈A, ∀ b∈B, a≠b)
    (hApos : 0<A.length) (hB : B.length=4)
    (hL : ∀ e∈A, LocalPorts G e (C e) X B (w e))
    (hN : ∀ e∈A, (nonisolated G e (C e)).length≤4) :
    A.length≤3 ∧ (A.length=3 → ∀ f∈B, ∀ h∈B, f≠h → G.E f h = true) := by
  have ha := headD_mem_of_nonempty (List.ne_nil_of_length_pos hApos) 0
  have hBpos : 0<B.length := by omega
  have hf0 := headD_mem_of_nonempty (List.ne_nil_of_length_pos hBpos) 0
  have hmap (f : Nat) (hf : f∈B) :
      (A.map (fun e => partner G e (C e) f)).Nodup ∧
      A.map (fun e => partner G e (C e) f) ⊆ B.erase f := by
    constructor
    · apply nodup_map_inj_on A _ hAn
      intro e he e' he' heq
      apply Classical.byContradiction
      intro hne
      let h := partner G e (C e) f
      have Le := hL e he
      have Le' := hL e' he'
      obtain ⟨hh,hm⟩ := partner_spec Le hf
      obtain ⟨hh',hm'⟩ := partner_spec Le' hf
      change h∈C e at hh
      change mono G e f h = true at hm
      rw [← heq] at hh' hm'
      change h∈C e' at hh'
      change mono G e' f h = true at hm'
      have hb := Le.Bn.mem_erase_iff.mp (partner_in_four Le hB (hN e he) hf)
      change h≠f ∧ h∈B at hb
      have hn : [e,f,e',h].Nodup := by
        simp [List.nodup_cons,hdisj e he f hf,hne,hdisj e he h hb.2,
          (hdisj e' he' f hf).symm,hb.1.symm,hdisj e' he' h hb.2]
      exact partner_cross_injective G e e' f h hn (Le.cubic_C f (Le.Bc hf)) (Le.cubic_C h hh)
        (Le.Ce f (Le.Bc hf)) (Le.Ce h hh) (Le'.Ce f (Le'.Bc hf)) (Le'.Ce h hh') hm hm'
    · intro h hh
      obtain ⟨e,he,rfl⟩ := List.mem_map.mp hh
      exact partner_in_four (hL e he) hB (hN e he) hf
  have hfirst := hmap (B.headD 0) hf0
  have hbound := hfirst.1.length_le_of_subset hfirst.2
  rw [List.length_map,List.length_erase_of_mem hf0,hB] at hbound
  refine ⟨hbound,?_⟩
  intro hp f hf h hh hfh
  obtain ⟨hmn,hms⟩ := hmap f hf
  have hlen : (A.map (fun e => partner G e (C e) f)).length=(B.erase f).length := by
    simp [hp,List.length_erase_of_mem hf,hB]
  have hsurj := full_subset _ _ hmn hms hlen
  have hmem := (hL (A.headD 0) ha).Bn.mem_erase_iff.mpr ⟨hfh.symm,hh⟩
  obtain ⟨e,he,heq⟩ := List.mem_map.mp (hsurj hmem)
  have hm := (partner_spec (hL e he) hf).2
  rw [heq] at hm
  exact (mono_spec.mp hm).1

#print axioms no_two_by_two
#print axioms four_partner_bound
end PortRigidity39
