import PortCounting39

namespace PortRigidity39
set_option maxHeartbeats 400000

/-- The non-d port graph. A short cycle whose incident ports are all repeated
lifts to the same short cycle of actual leaves. -/
structure PortGraph where
  E : Nat → Nat → Bool
  P : Nat → Nat → Nat
  sym : ∀ x y, E x y = E y x
  loop : ∀ x, E x x = false
  no4 : ∀ a b c d, [a,b,c,d].Nodup →
    E a b = true → E b c = true → E c d = true → E d a = true →
    P a b = P a d → P b a = P b c → P c b = P c d → P d c = P d a → False
  no5 : ∀ a b c d e, [a,b,c,d,e].Nodup →
    E a b = true → E b c = true → E c d = true → E d e = true → E e a = true →
    P a b = P a e → P b a = P b c → P c b = P c d → P d c = P d e →
    P e d = P e a → False
  noTriangleTwo : ∀ a b c, [a,b,c].Nodup →
    E a b = true → E b c = true → E c a = true →
    P a b = P a c → P b a = P b c → False

theorem other_port_unique (a b c : Nat) (ha : a<2) (hb : b<2) (hc : c<2)
    (hab : a≠b) (hac : a≠c) : b=c := by omega

/-- A cubic block has exactly two non-d port labels; only existing links matter. -/
def Cubic (G : PortGraph) (u : Nat) : Prop :=
  ∀ v, G.E u v = true → G.P u v < 2

/-- Adjacency of the two extra leaves, restricted to a single port color at e. -/
def mono (G : PortGraph) (e u v : Nat) : Bool :=
  G.E u v && (G.P u v != G.P u e) && (G.P v u != G.P v e) && (G.P e u == G.P e v)

theorem mono_spec {G : PortGraph} {e u v : Nat} : mono G e u v = true ↔
    G.E u v = true ∧ G.P u v ≠ G.P u e ∧ G.P v u ≠ G.P v e ∧ G.P e u = G.P e v := by
  simp [mono, Bool.and_eq_true, and_assoc]

theorem mono_sym (G : PortGraph) (e u v : Nat) : mono G e u v = mono G e v u := by
  apply Bool.eq_iff_iff.mpr
  simp only [mono_spec]
  rw [G.sym u v, eq_comm (a := G.P e u) (b := G.P e v)]
  constructor <;> intro ⟨h0,h1,h2,h3⟩ <;> exact ⟨h0,h2,h1,h3⟩

/-- The exact cubic blocker for the alternate port at i of the cross pair i,j. -/
def Blocker (G : PortGraph) (i j k h : Nat) : Prop :=
  G.E i h = true ∧ G.E j h = true ∧ G.P i h = k ∧
  G.P j h = G.P j i ∧ G.P h i ≠ G.P h j

/-- For a cubic f adjacent to e, the same-color extra neighbors in C are
exactly the alternate blockers for f, not a relaxation of that condition. -/
theorem mono_iff_blocker (G : PortGraph) (e f h : Nat)
    (hf : Cubic G f) (hfe : G.E f e = true) (hEh : G.E e h = true) :
    mono G e f h = true ↔ Blocker G f e (1-G.P f e) h := by
  have hfeb := hf e hfe
  constructor
  · intro hm
    obtain ⟨h1,h2,h3,h4⟩ := mono_spec.mp hm
    have hfb := hf h h1
    exact ⟨h1,hEh,by omega,h4.symm,h3⟩
  · intro hm
    obtain ⟨h1,_,h2,h3,h4⟩ := hm
    have hfb := hf h h1
    exact mono_spec.mpr ⟨h1,by omega,h4,h3.symm⟩

theorem nodup_map_inj_on (L : List Nat) (f : Nat → Nat)
    (hn : L.Nodup) (hi : ∀ x ∈ L, ∀ y ∈ L, f x = f y → x=y) : (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons x L ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hyx := hi y (by simp [hy]) x (by simp) he
      exact hn.1 (hyx ▸ hy)
    · exact ih hn.2 (fun u hu v hv => hi u (by simp [hu]) v (by simp [hv]))

/-- Local interface after the exact four-leaf exchange and the independent-set
savings argument. The opposite class X contains all its cubic members B.
C is the list of cubic neighbors of e among the two classes, excluding e.
w chooses the unique alternate-e blocker for every cross edge e--f. -/
structure LocalPorts (G : PortGraph) (e : Nat) (C X B : List Nat) (w : Nat → Nat) : Prop where
  Xn : X.Nodup
  Bn : B.Nodup
  Bx : B ⊆ X
  Bc : B ⊆ C
  Cne : ∀ u ∈ C, u ≠ e
  Xne : ∀ u ∈ X, u ≠ e
  Ce : ∀ u ∈ C, G.E e u = true
  Xe : ∀ u ∈ X, G.E e u = true
  cubic_e : Cubic G e
  cubic_C : ∀ u ∈ C, Cubic G u
  w_mem : ∀ f ∈ X, w f ∈ C
  w_alt : ∀ f ∈ X, Blocker G e f (1-G.P e f) (w f)
  maxdeg : ∀ u ∈ C, (C.filter (mono G e u)).length ≤ 2
  degreeOne : ∀ f ∈ B, (C.filter (mono G e f)).length = 1

theorem w_different_port {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) {f : Nat} (hf : f ∈ X) : G.P e (w f) ≠ G.P e f := by
  have h := L.cubic_e f (L.Xe f hf)
  have he := (L.w_alt f hf).2.2.1
  omega

theorem w_same_color_injective {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) {f g : Nat} (hf : f ∈ X) (hg : g ∈ X)
    (hcolor : G.P e f = G.P e g) (hw : w f = w g) : f=g := by
  apply Classical.byContradiction
  intro hfg
  let h := w f
  have hh : h ∈ C := L.w_mem f hf
  have hwe : G.P e h ≠ G.P e f := w_different_port L hf
  have hhf : h ≠ f := by intro he; exact hwe (congrArg (G.P e) he)
  have hhg : h ≠ g := by intro he; exact hwe ((congrArg (G.P e) he).trans hcolor.symm)
  have af := L.w_alt f hf
  have ag := L.w_alt g hg
  change Blocker G e f (1-G.P e f) h at af
  rw [← hw] at ag
  change Blocker G e g (1-G.P e g) h at ag
  obtain ⟨hef,hfh,_,hpf,hdf⟩ := af
  obtain ⟨_,hgh,_,hpg,hdg⟩ := ag
  have h1 := L.cubic_C h hh e ((G.sym h e).trans hef)
  have h2 := L.cubic_C h hh f ((G.sym h f).trans hfh)
  have h3 := L.cubic_C h hh g ((G.sym h g).trans hgh)
  have hhe := L.Cne h hh
  have hfe := L.Xne f hf
  have hge := L.Xne g hg
  have hnodup : [e,f,h,g].Nodup := by
    simp [List.nodup_cons, Ne.symm hfe, Ne.symm hhe, Ne.symm hge, Ne.symm hhf, hfg, hhg]
  exact G.no4 e f h g hnodup (L.Xe f hf) hfh ((G.sym h g).trans hgh)
    ((G.sym g e).trans (L.Xe g hg)) hcolor hpf.symm (other_port_unique _ _ _ h1 h2 h3 hdf hdg) hpg

theorem w_same_color_independent {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) {f g : Nat} (hf : f ∈ X) (hg : g ∈ X)
    (hcolor : G.P e f = G.P e g) : mono G e (w f) (w g) = false := by
  cases hM : mono G e (w f) (w g) with
  | false => rfl
  | true =>
    exfalso
    let h := w f
    let k := w g
    have hh := L.w_mem f hf
    have hk := L.w_mem g hg
    change mono G e h k = true at hM
    obtain ⟨hE,hp1,hp2,_⟩ := mono_spec.mp hM
    have hhk : h ≠ k := by intro he; rw [he,G.loop] at hE; contradiction
    have hfg : f ≠ g := by intro he; exact hhk (congrArg w he)
    have hwe := w_different_port L hf
    have hke := w_different_port L hg
    have hhf : h ≠ f := by intro he; exact hwe (congrArg (G.P e) he)
    have hhg : h ≠ g := by intro he; exact hwe ((congrArg (G.P e) he).trans hcolor.symm)
    have hkg : k ≠ g := by intro he; exact hke (congrArg (G.P e) he)
    have hkf : k ≠ f := by intro he; exact hke ((congrArg (G.P e) he).trans hcolor)
    have hhe := L.Cne h hh
    have hke' := L.Cne k hk
    have hfe := L.Xne f hf
    have hge := L.Xne g hg
    have af := L.w_alt f hf
    have ag := L.w_alt g hg
    change Blocker G e f (1-G.P e f) h at af
    change Blocker G e g (1-G.P e g) k at ag
    obtain ⟨heh,hfh,_,hpf,hdf⟩ := af
    obtain ⟨hek,hgk,_,hpg,hdg⟩ := ag
    have h1 := L.cubic_C h hh e ((G.sym h e).trans heh)
    have h2 := L.cubic_C h hh f ((G.sym h f).trans hfh)
    have h3 := L.cubic_C h hh k hE
    have h4 := L.cubic_C k hk e ((G.sym k e).trans hek)
    have h5 := L.cubic_C k hk g ((G.sym k g).trans hgk)
    have h6 := L.cubic_C k hk h ((G.sym k h).trans hE)
    have hnodup : [e,f,h,k,g].Nodup := by
      simp [List.nodup_cons, Ne.symm hfe, Ne.symm hhe, Ne.symm hke', Ne.symm hge,
        Ne.symm hhf, Ne.symm hkf, hfg, hhk, hhg, hkg]
    exact G.no5 e f h k g hnodup (L.Xe f hf) hfh hE ((G.sym k g).trans hgk)
      ((G.sym g e).trans (L.Xe g hg)) hcolor hpf.symm
      (other_port_unique _ _ _ h1 h2 h3 hdf hp1.symm)
      (other_port_unique _ _ _ h4 h6 h5 hp2.symm hdg) hpg

/-- Boolean color encoding agrees with equality of the two legal cubic ports. -/
def color (G : PortGraph) (e u : Nat) : Bool := G.P e u == 0

theorem same_of_color {G : PortGraph} {e f g : Nat} (hf : G.P e f < 2) (hg : G.P e g < 2)
    (h : color G e f = color G e g) : G.P e f = G.P e g := by
  have hh : (G.P e f = 0) ↔ (G.P e g = 0) := by
    constructor
    · intro he
      simpa [color,he] using h.symm
    · intro he
      simpa [color,he] using h
  by_cases he : G.P e f = 0
  · have := hh.mp he
    omega
  · have hg0 : G.P e g ≠ 0 := fun h => he (hh.mpr h)
    omega

theorem opposite_color {G : PortGraph} {e f g : Nat} (hf : G.P e f < 2) (hg : G.P e g < 2)
    (hne : G.P e f ≠ G.P e g) : color G e f = !color G e g := by
  unfold color
  by_cases he : G.P e f = 0
  · have hh : G.P e g ≠ 0 := by omega
    simp [he,hh]
  · have hh : G.P e g = 0 := by omega
    simp [he,hh]

theorem color_fiber_neighbors (G : PortGraph) (e u : Nat) (C : List Nat) (z : Bool)
    (hu : color G e u = z) :
    ((C.filter (fun v => color G e v == z)).filter (mono G e u)).length =
      (C.filter (mono G e u)).length := by
  rw [List.filter_filter]
  congr 1
  apply List.filter_congr
  intro v hv
  cases h : mono G e u v with
  | false => simp
  | true =>
    have he := (mono_spec.mp h).2.2.2
    have hv' : color G e v = z := by unfold color at *; rw [← he]; exact hu
    simp [hv']

/-- New sharp numerical bound, from the literal port model and blocker maps. -/
theorem local_savings {G : PortGraph} {e : Nat} {C X B : List Nat} {w : Nat → Nat}
    (L : LocalPorts G e C X B w) : B.length + 2*X.length ≤ 2*C.length := by
  have hcolor (z : Bool) :
      (B.filter (fun v => color G e v == z)).length +
      2*(X.filter (fun v => color G e v != z)).length ≤
      2*(C.filter (fun v => color G e v == z)).length := by
    let Cz := C.filter (fun v => color G e v == z)
    let Bz := B.filter (fun v => color G e v == z)
    let Xo := X.filter (fun v => color G e v != z)
    let I := Xo.map w
    have hXn : Xo.Nodup := L.Xn.sublist List.filter_sublist
    have hBn : Bz.Nodup := L.Bn.sublist List.filter_sublist
    have hX (f : Nat) (hf : f ∈ Xo) : f∈X ∧ color G e f ≠ z := by
      simpa [Xo] using List.mem_filter.mp hf
    have hcol (f g : Nat) (hf : f ∈ Xo) (hg : g ∈ Xo) : G.P e f = G.P e g := by
      have h1 := hX f hf
      have h2 := hX g hg
      apply same_of_color (L.cubic_e f (L.Xe f h1.1)) (L.cubic_e g (L.Xe g h2.1))
      cases z <;> cases h3 : color G e f <;> cases h4 : color G e g <;> simp_all
    have hI : I.Nodup := nodup_map_inj_on Xo w hXn (fun f hf g hg he =>
      w_same_color_injective L (hX f hf).1 (hX g hg).1 (hcol f g hf hg) he)
    have hBsub : Bz ⊆ Cz := by
      intro u hu
      have hu' := List.mem_filter.mp hu
      exact List.mem_filter.mpr ⟨L.Bc hu'.1,hu'.2⟩
    have hIsub : I ⊆ Cz := by
      intro u hu
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hu
      have hf' := hX f hf
      have hw := L.w_mem f hf'.1
      have he := opposite_color (L.cubic_e (w f) (L.Ce (w f) hw))
        (L.cubic_e f (L.Xe f hf'.1)) (w_different_port L hf'.1)
      have hcz : color G e (w f) = z := by
        rw [he]
        cases z <;> cases h : color G e f <;> simp_all
      exact List.mem_filter.mpr ⟨hw,by simpa using hcz⟩
    have hInd : ∀ u∈I, ∀ v∈I, mono G e u v = false := by
      intro u hu v hv
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hu
      obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hv
      exact w_same_color_independent L (hX f hf).1 (hX g hg).1 (hcol f g hf hg)
    have hdeg : ∀ u∈Cz, (Cz.filter (mono G e u)).length ≤ 2 := by
      intro u hu
      have hu' := List.mem_filter.mp hu
      have hu'' : color G e u = z := by simpa using hu'.2
      exact (color_fiber_neighbors G e u C z hu'') ▸ L.maxdeg u hu'.1
    have hone : ∀ u∈Bz, (Cz.filter (mono G e u)).length = 1 := by
      intro u hu
      have hu' := List.mem_filter.mp hu
      have hu'' : color G e u = z := by simpa using hu'.2
      exact (color_fiber_neighbors G e u C z hu'') ▸ L.degreeOne u hu'.1
    have hc := degree_one_charge Cz Bz I (mono G e) hBn hI hBsub hIsub (mono_sym G e) hInd hdeg hone
    simpa [I,Xo,Bz,Cz] using hc
  have h0 := hcolor false
  have h1 := hcolor true
  simp at h0 h1
  change (B.filter (fun v => !color G e v)).length + 2*(X.filter (color G e)).length ≤ 2*(C.filter (fun v => !color G e v)).length at h0
  change (B.filter (color G e)).length + 2*(X.filter (fun v => !color G e v)).length ≤ 2*(C.filter (color G e)).length at h1
  have hb := filter_partition B (color G e)
  have hx := filter_partition X (color G e)
  have hc := filter_partition C (color G e)
  omega

#print axioms mono_iff_blocker
#print axioms w_same_color_injective
#print axioms w_same_color_independent
#print axioms local_savings
end PortRigidity39
