import Std

/-! Agent 10, 2026-12-10. Finite-list graph formalization of the new block
exchange argument for Büyükçolak--Kuenzel Conjecture 5.5. No mathlib.
The three source results are explicit input hypotheses, not axioms. -/
set_option linter.unusedSimpArgs false
namespace WellVeGirth
universe u
variable {V : Type u}

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {a b}, adj a b → adj b a
  loopless : ∀ a, ¬ adj a a
  nbr : V → List V
  nbr_nodup : ∀ a, (nbr a).Nodup
  nbr_spec : ∀ a b, b ∈ nbr a ↔ adj a b

namespace Graph
variable (G : Graph V)

def Close (s v : V) : Prop := s = v ∨ G.adj s v

def Indep (S : List V) : Prop := ∀ s ∈ S, ∀ t ∈ S, ¬ G.adj s t

def Dom (S : List V) : Prop := ∀ v, ∃ s ∈ S, G.Close s v

def VeDom (S : List V) : Prop :=
  ∀ a b, G.adj a b → ∃ s ∈ S, G.Close s a ∨ G.Close s b

def Private (S : List V) (s : V) : Prop := ∃ a b, G.adj a b ∧
  (G.Close s a ∨ G.Close s b) ∧
  ∀ t ∈ S, (G.Close t a ∨ G.Close t b) → t = s

def Efficient (S : List V) : Prop :=
  ∀ v, ∃ s ∈ S, G.Close s v ∧ ∀ t ∈ S, G.Close t v → t = s

def WellVe (m : Nat) : Prop := ∀ S : List V,
  S.Nodup → G.Indep S → G.VeDom S → (∀ s ∈ S, G.Private S s) → S.length = m

def Deg2 (v : V) : Prop := (G.nbr v).length = 2

def MinDeg2 : Prop := ∀ v, 2 ≤ (G.nbr v).length

def ClosedWalk (first cur : V) : List V → Prop
  | [] => G.adj cur first
  | v :: vs => G.adj cur v ∧ ClosedWalk first v vs

def Cycle (first : V) (rest : List V) : Prop :=
  (first :: rest).Nodup ∧ 2 ≤ rest.length ∧ G.ClosedWalk first first rest

def Girth8 : Prop := ∀ a xs, G.Cycle a xs → 7 ≤ xs.length

def Has8 : Prop := ∃ a xs, G.Cycle a xs ∧ xs.length = 7

inductive Reach : V → V → Prop
  | refl (a : V) : Reach a a
  | step {a b c : V} : Reach a b → G.adj b c → Reach a c

def Connected : Prop := ∀ a b, G.Reach a b

theorem close_symm {a b : V} (h : G.Close a b) : G.Close b a := by
  rcases h with h | h
  · exact Or.inl h.symm
  · exact Or.inr (G.symm h)

theorem dom_vedom {S : List V} (h : G.Dom S) : G.VeDom S := by
  intro a b hab
  obtain ⟨s, hs, ha⟩ := h a
  exact ⟨s, hs, Or.inl ha⟩

end Graph
open Graph
noncomputable section
open Classical

def pick (L : List V) (P : V → Prop) : List V := L.filter (fun v => decide (P v))

@[simp] theorem mem_pick {L : List V} {P : V → Prop} {v : V} :
  v ∈ pick L P ↔ v ∈ L ∧ P v := by simp [pick]

theorem pick_nodup {L : List V} (h : L.Nodup) (P : V → Prop) : (pick L P).Nodup :=
  List.Nodup.sublist List.filter_sublist h

theorem length_pick_split (L : List V) (P : V → Prop) :
  (pick L P).length + (pick L (fun v => ¬ P v)).length = L.length := by
  induction L with
  | nil => simp [pick]
  | cons a L ih =>
    by_cases h : P a <;> simp [pick, h] at * <;> omega

def cut (L R : List V) : List V := pick L (fun v => v ∉ R)

@[simp] theorem mem_cut {L R : List V} {v : V} : v ∈ cut L R ↔ v ∈ L ∧ v ∉ R := mem_pick

theorem cut_nodup {L R : List V} (h : L.Nodup) : (cut L R).Nodup := pick_nodup h _

theorem equal_length {L R : List V} (hl : L.Nodup) (hr : R.Nodup)
    (h : ∀ v, v ∈ L ↔ v ∈ R) : L.length = R.length := by
  apply Nat.le_antisymm
  · exact hl.length_le_of_subset (fun x hx => (h x).mp hx)
  · exact hr.length_le_of_subset (fun x hx => (h x).mpr hx)

theorem cut_length {L R : List V} (hl : L.Nodup) (hr : R.Nodup) (hsub : R ⊆ L) :
    (cut L R).length + R.length = L.length := by
  have he : (pick L (fun v => v ∈ R)).length = R.length := by
    apply equal_length (pick_nodup hl _) hr
    intro v
    simp only [mem_pick]
    exact ⟨fun h => h.2, fun h => ⟨hsub h, h⟩⟩
  have hs := length_pick_split L (fun v => v ∈ R)
  change (pick L (fun v => v ∈ R)).length + (cut L R).length = L.length at hs
  omega

theorem nodup_map_on {A B : Type u} {L : List A} {f : A → B} (h : L.Nodup)
    (hf : ∀ x ∈ L, ∀ y ∈ L, f x = f y → x = y) : (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons a L ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    constructor
    · rintro ⟨x, hx, he⟩
      have := hf x (List.mem_cons_of_mem _ hx) a (by simp) he
      exact h.1 (this ▸ hx)
    · exact ih h.2 (fun x hx y hy => hf x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))

/-- The lower bound follows from private-edge minimality; the use of lists
is immaterial because every list here is duplicate-free. -/
theorem lower_of_wellVe (G : Graph V) {m : Nat} (hw : G.WellVe m) {S : List V}
    (hn : S.Nodup) (hi : G.Indep S) (hv : G.VeDom S) : m ≤ S.length := by
  classical
  induction hlen : S.length using Nat.strongRecOn generalizing S with
  | ind k ih =>
    by_cases hp : ∀ s ∈ S, G.Private S s
    · have he := hw S hn hi hv hp
      omega
    · obtain ⟨s, hsnot⟩ := Classical.not_forall.mp hp
      have hs : s ∈ S := Classical.byContradiction (fun h => hsnot (fun hmem => False.elim (h hmem)))
      have hpr : ¬ G.Private S s := fun h => hsnot (fun _ => h)
      let R := cut S [s]
      have hrn : R.Nodup := cut_nodup hn
      have hri : G.Indep R := fun a ha b hb => hi a (mem_cut.mp ha).1 b (mem_cut.mp hb).1
      have hrv : G.VeDom R := by
        intro a b hab
        obtain ⟨t, ht, hc⟩ := hv a b hab
        by_cases hts : t = s
        · apply Classical.byContradiction
          intro hex
          apply hpr
          refine ⟨a,b,hab,hts ▸ hc,?_⟩
          intro z hz hzc
          apply Classical.byContradiction
          intro hzs
          exact hex ⟨z, mem_cut.mpr ⟨hz, by simpa using hzs⟩, hzc⟩
        · exact ⟨t,mem_cut.mpr ⟨ht,by simpa using hts⟩,hc⟩
      have hl := cut_length hn (by simp : [s].Nodup) (by simpa using hs : [s] ⊆ S)
      have hl' : R.length + 1 = S.length := by simpa [R] using hl
      have hlt : R.length < k := by omega
      have hm := ih R.length hlt hrn hri hrv rfl
      omega

/-- Inclusion-minimality, on finite lists representing sets. Subsets of
an independent set are independent, so restricting minimization to
independent subsets gives precisely this condition. -/
def Graph.MinimalVe (G : Graph V) (S : List V) : Prop :=
  G.VeDom S ∧ ∀ T : List V, T ⊆ S → G.VeDom T → S ⊆ T

theorem Graph.private_iff_minimal (G : Graph V) {S : List V} (hv : G.VeDom S) :
    (∀ s ∈ S, G.Private S s) ↔ G.MinimalVe S := by
  constructor
  · intro hp
    refine ⟨hv,?_⟩
    intro T hsub ht s hs
    obtain ⟨a,b,hab,_,huniq⟩ := hp s hs
    obtain ⟨t,htm,hcover⟩ := ht a b hab
    have he := huniq t (hsub htm) hcover
    exact he ▸ htm
  · intro hm s hs
    apply Classical.byContradiction
    intro hnp
    let R := cut S [s]
    have hsub : R ⊆ S := fun _ h => (mem_cut.mp h).1
    have hr : G.VeDom R := by
      intro a b hab
      obtain ⟨t,ht,hcov⟩ := hv a b hab
      by_cases hts : t = s
      · apply Classical.byContradiction
        intro hex
        apply hnp
        refine ⟨a,b,hab,hts ▸ hcov,?_⟩
        intro z hz hzc
        apply Classical.byContradiction
        intro hzs
        exact hex ⟨z,mem_cut.mpr ⟨hz,by simpa using hzs⟩,hzc⟩
      · exact ⟨t,mem_cut.mpr ⟨ht,by simpa using hts⟩,hcov⟩
    have hsr := hm.2 R hsub hr hs
    exact (mem_cut.mp hsr).2 (by simp)

/-- Source-style definition of well-ve-covered, equivalent to the
private-edge formulation used in the proof. -/
def Graph.WellVeMinimal (G : Graph V) (m : Nat) : Prop := ∀ S : List V,
  S.Nodup → G.Indep S → G.MinimalVe S → S.length = m

theorem Graph.wellVe_iff_minimal (G : Graph V) (m : Nat) :
    G.WellVe m ↔ G.WellVeMinimal m := by
  constructor
  · intro h S hn hi hm
    exact h S hn hi hm.1 ((G.private_iff_minimal hm.1).mpr hm)
  · intro h S hn hi hv hp
    exact h S hn hi ((G.private_iff_minimal hv).mp hp)

/-- A concrete efficient partition and the hypotheses supplied by the source.
No extra structural conjecture is assumed. The center map simply records
which member of the efficient set uniquely covers a vertex. -/
structure Context (G : Graph V) where
  D : List V
  nodup : D.Nodup
  center : V → V
  center_mem : ∀ v, center v ∈ D
  center_close : ∀ v, G.Close (center v) v
  center_unique : ∀ d ∈ D, ∀ v, G.Close d v → d = center v
  well : G.WellVe D.length
  equalEff : ∀ S : List V, S.Nodup → G.Indep S → G.Dom S → S.length = D.length → G.Efficient S
  minDeg : G.MinDeg2
  girth : G.Girth8
  degreeTwo : ∃ d ∈ D, G.Deg2 d

namespace Context
variable {G : Graph V}
variable (H : Context G)

def Port (d v : V) : Prop := H.center v = d ∧ v ≠ d

theorem center_self {d : V} (hd : d ∈ H.D) : H.center d = d :=
  (H.center_unique d hd d (Or.inl rfl)).symm

theorem port_center {d v : V} (hp : H.Port d v) : d ∈ H.D := hp.1 ▸ H.center_mem v

theorem port_not_center {d v : V} (hp : H.Port d v) : v ∉ H.D := by
  intro hv
  exact hp.2 ((H.center_self hv).symm.trans hp.1)

theorem port_adj {d v : V} (hp : H.Port d v) : G.adj d v := by
  have hc := H.center_close v
  rw [hp.1] at hc
  exact hc.resolve_left (Ne.symm hp.2)

theorem adj_port {d v : V} (hd : d ∈ H.D) (ha : G.adj d v) : H.Port d v :=
  ⟨(H.center_unique d hd v (Or.inr ha)).symm, fun h => G.loopless d (h ▸ ha)⟩

theorem port_neq {d e a b : V} (ha : H.Port d a) (hb : H.Port e b) (hde : d ≠ e) : a ≠ b := by
  intro h; exact hde (ha.1.symm.trans (h ▸ hb.1))

theorem port_ne_center {d a e : V} (ha : H.Port d a) (he : e ∈ H.D) : a ≠ e := by
  intro h; exact H.port_not_center ha (h ▸ he)

theorem centers_indep : G.Indep H.D := by
  intro d hd e he hde
  have hp := H.adj_port hd hde
  exact H.port_not_center hp he

theorem center_no_contact {d e p : V} (hd : d ∈ H.D) (hp : H.Port e p) (hde : d ≠ e) : ¬ G.adj d p := by
  intro h
  exact hde ((H.adj_port hd h).1.symm.trans hp.1)

theorem port_same_no_edge {d a b : V} (ha : H.Port d a) (hb : H.Port d b) : ¬ G.adj a b := by
  intro hab
  have hne : a ≠ b := fun h => G.loopless a (h ▸ hab)
  have hd := H.port_center ha
  have hc : G.Cycle d [a,b] := by
    simp [Cycle, ClosedWalk, List.nodup_cons, ha.2, hb.2, Ne.symm ha.2, Ne.symm hb.2, hne,
      H.port_adj ha, H.port_adj hb, G.symm (H.port_adj hb), hab]
  have := H.girth d [a,b] hc
  simp at this

theorem cross_unique {d e a b x y : V} (hde : d ≠ e)
    (ha : H.Port d a) (hb : H.Port e b) (hab : G.adj a b)
    (hx : H.Port d x) (hy : H.Port e y) (hxy : G.adj x y) : a = x ∧ b = y := by
  have hd := H.port_center ha
  have he := H.port_center hb
  have a_d := H.port_ne_center ha hd
  have a_e := H.port_ne_center ha he
  have b_d := H.port_ne_center hb hd
  have b_e := H.port_ne_center hb he
  have x_d := H.port_ne_center hx hd
  have x_e := H.port_ne_center hx he
  have y_d := H.port_ne_center hy hd
  have y_e := H.port_ne_center hy he
  have ab := H.port_neq ha hb hde
  have ay := H.port_neq ha hy hde
  have xb := H.port_neq hx hb hde
  have xy := H.port_neq hx hy hde
  have da := H.port_adj ha
  have eb := H.port_adj hb
  have dx := H.port_adj hx
  have ey := H.port_adj hy
  by_cases hax : a = x
  · subst x
    by_cases hby : b = y
    · exact ⟨rfl,hby⟩
    · have hc : G.Cycle a [b,e,y] := by
        simp [Cycle, ClosedWalk, List.nodup_cons, ab, a_e, ay, b_e, hby, Ne.symm y_e,
          hab, G.symm eb, ey, G.symm hxy]
      have := H.girth a [b,e,y] hc
      simp at this
  · by_cases hby : b = y
    · subst y
      have hc : G.Cycle b [a,d,x] := by
        simp [Cycle, ClosedWalk, List.nodup_cons, Ne.symm ab, b_d, Ne.symm xb,
          a_d, hax, Ne.symm x_d, G.symm hab, G.symm da, dx, hxy]
      have := H.girth b [a,d,x] hc
      simp at this
    · have hc : G.Cycle a [b,e,y,x,d] := by
        simp [Cycle, ClosedWalk, List.nodup_cons, ab, a_e, ay, hax, a_d, b_e, hby,
          Ne.symm xb, b_d, Ne.symm y_e, Ne.symm x_e, Ne.symm hde, Ne.symm xy,
          y_d, x_d, hab, G.symm eb, ey, G.symm hxy, G.symm dx, da]
      have := H.girth a [b,e,y,x,d] hc
      simp at this

/-- Port-neighborhood uniqueness is a local consequence of efficient domination. -/
theorem block_contact_unique {d e p u v : V} (hd : d ≠ e) (hp : H.Port d p)
    (hu : H.Port e u) (hv : H.Port e v) (hpu : G.adj p u) (hpv : G.adj p v) : u = v :=
  (H.cross_unique hd hp hu hpu hp hv hpv).2

/-- A degree-two center has exactly the specified pair of ports. -/
theorem pair_ports {d a b : V} (ha : H.Port d a) (hb : H.Port d b) (hab : a ≠ b)
    (hdeg : G.Deg2 d) : ∀ z, H.Port d z → z = a ∨ z = b := by
  intro z hz
  apply Classical.byContradiction
  intro hn
  have hza : z ≠ a := fun h => hn (Or.inl h)
  have hzb : z ≠ b := fun h => hn (Or.inr h)
  have hnd : [z,a,b].Nodup := by simp [List.nodup_cons, hza, hzb, hab]
  have hs : [z,a,b] ⊆ G.nbr d := by
    intro w hw
    simp at hw
    rcases hw with rfl | rfl | rfl
    · exact (G.nbr_spec _ _).mpr (H.port_adj hz)
    · exact (G.nbr_spec _ _).mpr (H.port_adj ha)
    · exact (G.nbr_spec _ _).mpr (H.port_adj hb)
  have hle := hnd.length_le_of_subset hs
  simp [Deg2] at hdeg
  simp at hle
  omega


/-- The selected ports come only from the removed closed blocks. -/
def From (R P : List V) : Prop := ∀ p ∈ P, H.center p ∈ R ∧ p ∉ H.D

def Replace (R P : List V) : List V := cut H.D R ++ P

@[simp] theorem mem_replace {R P : List V} {v : V} :
    v ∈ H.Replace R P ↔ (v ∈ H.D ∧ v ∉ R) ∨ v ∈ P := by
  simp [Replace]

theorem from_port {R P : List V} (hf : H.From R P) {p : V} (hp : p ∈ P) : H.Port (H.center p) p :=
  ⟨rfl, fun he => (hf p hp).2 (he ▸ H.center_mem p)⟩

theorem replacement_nodup {R P : List V} (hf : H.From R P) (hpn : P.Nodup) :
    (H.Replace R P).Nodup := by
  rw [Replace, List.nodup_append]
  refine ⟨cut_nodup H.nodup, hpn, ?_⟩
  intro a ha b hb he
  exact (hf b hb).2 (he ▸ (mem_cut.mp ha).1)

theorem replacement_indep {R P : List V} (hf : H.From R P) (hpi : G.Indep P) :
    G.Indep (H.Replace R P) := by
  intro a ha b hb hab
  rcases H.mem_replace.mp ha with ha | ha <;> rcases H.mem_replace.mp hb with hb | hb
  · exact H.centers_indep a ha.1 b hb.1 hab
  · exact ha.2 ((H.center_unique a ha.1 b (Or.inr hab)) ▸ (hf b hb).1)
  · exact hb.2 ((H.center_unique b hb.1 a (Or.inr (G.symm hab))) ▸ (hf a ha).1)
  · exact hpi a ha b hb hab

theorem replacement_vedom {R P : List V}
    (hlocal : ∀ a b, G.adj a b → H.center a ∈ R → H.center b ∈ R →
      ∃ p ∈ P, G.Close p a ∨ G.Close p b) : G.VeDom (H.Replace R P) := by
  intro a b hab
  by_cases ha : H.center a ∈ R
  · by_cases hb : H.center b ∈ R
    · obtain ⟨p,hp,hc⟩ := hlocal a b hab ha hb
      exact ⟨p,H.mem_replace.mpr (Or.inr hp),hc⟩
    · exact ⟨H.center b,H.mem_replace.mpr (Or.inl ⟨H.center_mem b,hb⟩),Or.inr (H.center_close b)⟩
  · exact ⟨H.center a,H.mem_replace.mpr (Or.inl ⟨H.center_mem a,ha⟩),Or.inl (H.center_close a)⟩

theorem replacement_dom {R P : List V}
    (hlocal : ∀ v, H.center v ∈ R → ∃ p ∈ P, G.Close p v) : G.Dom (H.Replace R P) := by
  intro v
  by_cases h : H.center v ∈ R
  · obtain ⟨p,hp,hc⟩ := hlocal v h
    exact ⟨p,H.mem_replace.mpr (Or.inr hp),hc⟩
  · exact ⟨H.center v,H.mem_replace.mpr (Or.inl ⟨H.center_mem v,h⟩),H.center_close v⟩

theorem replacement_length {R P : List V} (hr : R.Nodup) (hs : R ⊆ H.D) :
    (H.Replace R P).length + R.length = H.D.length + P.length := by
  have h := cut_length H.nodup hr hs
  simp [Replace]
  omega

theorem two_ports {d : V} (hd : d ∈ H.D) : ∃ a b, H.Port d a ∧ H.Port d b ∧ a ≠ b := by
  have hm := H.minDeg d
  cases hn : G.nbr d with
  | nil => simp [hn] at hm
  | cons a xs =>
    cases hn' : xs with
    | nil => simp [hn,hn'] at hm
    | cons b ys =>
      have hnd := G.nbr_nodup d
      rw [hn,hn'] at hnd
      have hab : a ≠ b := fun he => (List.nodup_cons.mp hnd).1 (by simp [he])
      exact ⟨a,b,H.adj_port hd ((G.nbr_spec _ _).mp (by simp [hn,hn'])),
        H.adj_port hd ((G.nbr_spec _ _).mp (by simp [hn,hn'])),hab⟩

theorem outside_neighbor {d a : V} (ha : H.Port d a) : ∃ e x, e ≠ d ∧ H.Port e x ∧ G.adj a x := by
  have hnd := G.nbr_nodup a
  have hm := H.minDeg a
  have hd := H.port_center ha
  have hex : ∃ x ∈ G.nbr a, x ≠ d := by
    apply Classical.byContradiction
    intro h
    have hs : G.nbr a ⊆ [d] := by
      intro x hx
      have hxd : x = d := Classical.byContradiction (fun hh => h ⟨x,hx,hh⟩)
      simp [hxd]
    have hl := hnd.length_le_of_subset hs
    simp at hl
    omega
  obtain ⟨x,hx,hxd⟩ := hex
  have hax := (G.nbr_spec _ _).mp hx
  have hxn : x ∉ H.D := by
    intro hxm
    exact hxd ((H.center_unique x hxm a (Or.inr (G.symm hax))).trans ha.1)
  have hp : H.Port (H.center x) x := ⟨rfl,fun he => hxn (he ▸ H.center_mem x)⟩
  refine ⟨H.center x,x,?_,hp,hax⟩
  intro he
  exact H.port_same_no_edge ha (he ▸ hp) hax

/-- The three cross edges of a nine-cycle, with three distinct efficient centers. -/
structure Nine where
  d : V
  e : V
  f : V
  a : V
  b : V
  x : V
  p : V
  q : V
  y : V
  de : d ≠ e
  df : d ≠ f
  ef : e ≠ f
  pa : H.Port d a
  pb : H.Port d b
  px : H.Port e x
  pp : H.Port e p
  pq : H.Port f q
  py : H.Port f y
  ab : a ≠ b
  xp : x ≠ p
  qy : q ≠ y
  ax : G.adj a x
  pqEdge : G.adj p q
  byEdge : G.adj b y

namespace Nine
variable {H}
variable (N : H.Nine)

theorem hd : N.d ∈ H.D := H.port_center N.pa
theorem he : N.e ∈ H.D := H.port_center N.px
theorem hf : N.f ∈ H.D := H.port_center N.py

def centers : List V := [N.d,N.e,N.f]

theorem centers_nodup : N.centers.Nodup := by simp [centers,List.nodup_cons,N.de,N.df,N.ef]

theorem centers_sub : N.centers ⊆ H.D := by
  intro c hc
  simp [centers] at hc
  rcases hc with rfl | rfl | rfl
  · exact N.hd
  · exact N.he
  · exact N.hf

theorem de_edge {u v : V} (hu : H.Port N.d u) (hv : H.Port N.e v) (ha : G.adj u v) :
    u = N.a ∧ v = N.x := by
  have h := H.cross_unique N.de N.pa N.px N.ax hu hv ha
  exact ⟨h.1.symm,h.2.symm⟩

theorem df_edge {u v : V} (hu : H.Port N.d u) (hv : H.Port N.f v) (ha : G.adj u v) :
    u = N.b ∧ v = N.y := by
  have h := H.cross_unique N.df N.pb N.py N.byEdge hu hv ha
  exact ⟨h.1.symm,h.2.symm⟩

theorem ef_edge {u v : V} (hu : H.Port N.e u) (hv : H.Port N.f v) (ha : G.adj u v) :
    u = N.p ∧ v = N.q := by
  have h := H.cross_unique N.ef N.pp N.pq N.pqEdge hu hv ha
  exact ⟨h.1.symm,h.2.symm⟩

def flip : H.Nine where
  d := N.e; e := N.d; f := N.f
  a := N.x; b := N.p; x := N.a; p := N.b; q := N.y; y := N.q
  de := N.de.symm; df := N.ef; ef := N.df
  pa := N.px; pb := N.pp; px := N.pa; pp := N.pb; pq := N.py; py := N.pq
  ab := N.xp; xp := N.ab; qy := N.qy.symm
  ax := G.symm N.ax; pqEdge := N.byEdge; byEdge := N.pqEdge

end Nine


def Covered (_H : Context G) (P : List V) (v : V) : Prop := ∃ p ∈ P, G.Close p v

theorem covered_sel {P : List V} {v : V} (hv : v ∈ P) : H.Covered P v := ⟨v,hv,Or.inl rfl⟩
theorem covered_adj {P : List V} {p v : V} (hp : p ∈ P) (ha : G.adj p v) : H.Covered P v := ⟨p,hp,Or.inr ha⟩

theorem covered_edge {P : List V} {a b : V} (h : H.Covered P a ∨ H.Covered P b) :
    ∃ p ∈ P, G.Close p a ∨ G.Close p b := by
  rcases h with ⟨p,hp,hc⟩ | ⟨p,hp,hc⟩
  · exact ⟨p,hp,Or.inl hc⟩
  · exact ⟨p,hp,Or.inr hc⟩

theorem center_or_port (v : V) : v = H.center v ∨ H.Port (H.center v) v := by
  by_cases hv : v = H.center v
  · exact Or.inl hv
  · exact Or.inr ⟨rfl,hv⟩

theorem local_edges_of_ports {R P : List V}
    (hstar : ∀ d ∈ R, ∀ u, H.Port d u → H.Covered P d ∨ H.Covered P u)
    (hcross : ∀ d ∈ R, ∀ e ∈ R, ∀ u v, H.Port d u → H.Port e v → G.adj u v →
      H.Covered P u ∨ H.Covered P v) :
    ∀ a b, G.adj a b → H.center a ∈ R → H.center b ∈ R →
       ∃ p ∈ P, G.Close p a ∨ G.Close p b := by
  intro a b hab ha hb
  apply H.covered_edge
  rcases H.center_or_port a with he | hp
  · have hmem : a ∈ H.D := he ▸ H.center_mem a
    have har : a ∈ R := he ▸ ha
    exact hstar a har b (H.adj_port hmem hab)
  · rcases H.center_or_port b with he | hq
    · have hmem : b ∈ H.D := he ▸ H.center_mem b
      have hbr : b ∈ R := he ▸ hb
      exact (hstar b hbr a (H.adj_port hmem (G.symm hab))).symm
    · exact hcross _ ha _ hb a b hp hq hab

/-- The two-port exchange: the common size forces a nine-cycle around
any degree-two center. No distance-four matching assertion is used. -/
theorem nine_at_deg2 {d : V} (hd : d ∈ H.D) (hdeg : G.Deg2 d) :
    ∃ N : H.Nine, N.d = d := by
  obtain ⟨a,b,ha,hb,hab⟩ := H.two_ports hd
  obtain ⟨e,x,hed,hx,hax⟩ := H.outside_neighbor ha
  obtain ⟨f,y,hfd,hy,hby⟩ := H.outside_neighbor hb
  have hde := Ne.symm hed
  have hdf := Ne.symm hfd
  have hef : e ≠ f := by
    intro h
    have he := H.cross_unique hde ha hx hax hb (h ▸ hy) hby
    exact hab he.1
  have he := H.port_center hx
  have hf := H.port_center hy
  have hxy : x ≠ y := H.port_neq hx hy hef
  have hxyAdj : ¬ G.adj x y := by
    intro h
    have hxa := H.port_neq hx ha hed
    have hxb := H.port_neq hx hb hed
    have hya := H.port_neq hy ha hfd
    have hyb := H.port_neq hy hb hfd
    have hxd := H.port_ne_center hx hd
    have hyd := H.port_ne_center hy hd
    have hc : G.Cycle x [a,d,b,y] := by
      simp [Cycle,ClosedWalk,List.nodup_cons,hxa,hxd,hxb,hxy,ha.2,hab,Ne.symm hya,
        Ne.symm hb.2,Ne.symm hyd,Ne.symm hyb,G.symm hax,G.symm (H.port_adj ha),
        H.port_adj hb,hby,G.symm h]
    have := H.girth x [a,d,b,y] hc
    simp at this
  have hex : ∃ p q, H.Port e p ∧ H.Port f q ∧ p ≠ x ∧ q ≠ y ∧ G.adj p q := by
    apply Classical.byContradiction
    intro hno
    let R := [d,e,f]
    let P := [x,y]
    have hr : R.Nodup := by simp [R,List.nodup_cons,hde,hdf,hef]
    have hrs : R ⊆ H.D := by
      intro c hc
      simp [R] at hc
      rcases hc with rfl | rfl | rfl <;> assumption
    have hpn : P.Nodup := by simp [P,List.nodup_cons,hxy]
    have hfrom : H.From R P := by
      intro p hp
      simp [P] at hp
      rcases hp with rfl | rfl
      · exact ⟨by simp [R,hx.1],H.port_not_center hx⟩
      · exact ⟨by simp [R,hy.1],H.port_not_center hy⟩
    have hpi : G.Indep P := by
      intro s hs t ht hadj
      simp [P] at hs ht
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl
      · exact G.loopless _ hadj
      · exact hxyAdj hadj
      · exact hxyAdj (G.symm hadj)
      · exact G.loopless _ hadj
    have hdc : ∀ u, H.Port d u → H.Covered P u := by
      intro u hu
      rcases H.pair_ports ha hb hab hdeg u hu with rfl | rfl
      · exact H.covered_adj (by simp [P]) (G.symm hax)
      · exact H.covered_adj (by simp [P]) (G.symm hby)
    have hec : H.Covered P e := H.covered_adj (by simp [P]) (G.symm (H.port_adj hx))
    have hfc : H.Covered P f := H.covered_adj (by simp [P]) (G.symm (H.port_adj hy))
    have hlocal := H.local_edges_of_ports (R := R) (P := P)
      (by
        intro c hc u hu
        simp [R] at hc
        rcases hc with rfl | rfl | rfl
        · exact Or.inr (hdc u hu)
        · exact Or.inl hec
        · exact Or.inl hfc)
      (by
        intro c hc c' hc' u v hu hv huv
        simp [R] at hc hc'
        rcases hc with rfl | rfl | rfl <;> rcases hc' with rfl | rfl | rfl
        all_goals first
          | exact Or.inl (hdc u hu)
          | exact Or.inr (hdc v hv)
          | exact False.elim (H.port_same_no_edge hu hv huv)
          | (by_cases hu' : u = x
             · exact Or.inl (H.covered_sel (by simp [P,hu']))
             · by_cases hv' : v = y
               · exact Or.inr (H.covered_sel (by simp [P,hv']))
               · exact False.elim (hno ⟨u,v,hu,hv,hu',hv',huv⟩))
          | (by_cases hv' : v = x
             · exact Or.inr (H.covered_sel (by simp [P,hv']))
             · by_cases hu' : u = y
               · exact Or.inl (H.covered_sel (by simp [P,hu']))
               · exact False.elim (hno ⟨v,u,hv,hu,hv',hu',G.symm huv⟩)))
    have hlow := lower_of_wellVe G H.well (H.replacement_nodup hfrom hpn)
      (H.replacement_indep hfrom hpi) (H.replacement_vedom hlocal)
    have hlen := H.replacement_length (P := P) hr hrs
    change (H.Replace R P).length + 3 = H.D.length + 2 at hlen
    omega
  obtain ⟨p,q,hp,hq,hpx,hqy,hpq⟩ := hex
  exact ⟨⟨d,e,f,a,b,x,p,q,y,hde,hdf,hef,ha,hb,hx,hp,hq,hy,hab,hpx.symm,hqy,hax,hpq,hby⟩,rfl⟩



/-- An outside center is blocked precisely when every one of its ports
is adjacent to a selected port. All such centers may be dropped together. -/
def Blocked (P : List V) (h : V) : Prop :=
  ∀ u, H.Port h u → ∃ p ∈ P, G.adj p u

def BlockedCenters (R P : List V) : List V := pick (cut H.D R) (H.Blocked P)

@[simp] theorem mem_blockedCenters {R P : List V} {h : V} :
  h ∈ H.BlockedCenters R P ↔ (h ∈ H.D ∧ h ∉ R) ∧ H.Blocked P h := by simp [BlockedCenters]

def LocalPrivate (R P : List V) (p : V) : Prop := ∃ a b,
  H.center a ∈ R ∧ H.center b ∈ R ∧ G.adj a b ∧
  (G.Close p a ∨ G.Close p b) ∧
  ∀ t ∈ P, (G.Close t a ∨ G.Close t b) → t = p

/-- Exact cardinal balance for a local exchange, with *all* blocked
outside centers removed simultaneously. This is the girth-eight repair. -/
theorem blocked_count {R P : List V} (hr : R.Nodup) (hrs : R ⊆ H.D)
    (hfrom : H.From R P) (hpn : P.Nodup) (hpi : G.Indep P)
    (hlocal : ∀ a b, G.adj a b → H.center a ∈ R → H.center b ∈ R →
       ∃ p ∈ P, G.Close p a ∨ G.Close p b)
    (hpriv : ∀ p ∈ P, H.LocalPrivate R P p) :
    (H.BlockedCenters R P).length + R.length = P.length := by
  let B := H.BlockedCenters R P
  let R' := R ++ B
  have hbn : B.Nodup := pick_nodup (cut_nodup H.nodup) _
  have hRn : R'.Nodup := by
    change (R ++ B).Nodup
    rw [List.nodup_append]
    refine ⟨hr,hbn,?_⟩
    intro a ha b hb he
    exact (H.mem_blockedCenters.mp hb).1.2 (he ▸ ha)
  have hRs : R' ⊆ H.D := by
    intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · exact hrs ha
    · exact (H.mem_blockedCenters.mp ha).1.1
  have hFrom : H.From R' P := by
    intro p hp
    exact ⟨List.mem_append.mpr (Or.inl (hfrom p hp).1),(hfrom p hp).2⟩
  have hEdgeB : ∀ a b, G.adj a b → H.center a ∈ B →
      ∃ p ∈ P, G.Close p a ∨ G.Close p b := by
    intro a b hab ha
    have hb := (H.mem_blockedCenters.mp ha).2
    rcases H.center_or_port a with he | hp
    · have hdm : a ∈ H.D := he ▸ H.center_mem a
      have hpb : H.Port a b := H.adj_port hdm hab
      obtain ⟨p,hp,hpa⟩ := hb b (he ▸ hpb)
      exact ⟨p,hp,Or.inr (Or.inr hpa)⟩
    · obtain ⟨p,hp',hpa⟩ := hb a hp
      exact ⟨p,hp',Or.inl (Or.inr hpa)⟩
  have hLocal : ∀ a b, G.adj a b → H.center a ∈ R' → H.center b ∈ R' →
      ∃ p ∈ P, G.Close p a ∨ G.Close p b := by
    intro a b hab ha hb
    rcases List.mem_append.mp ha with ha | ha
    · rcases List.mem_append.mp hb with hb | hb
      · exact hlocal a b hab ha hb
      · obtain ⟨p,hp,hc⟩ := hEdgeB b a (G.symm hab) hb
        exact ⟨p,hp,hc.symm⟩
    · exact hEdgeB a b hab ha
  have hPrivate : ∀ s ∈ H.Replace R' P, G.Private (H.Replace R' P) s := by
    intro s hs
    rcases H.mem_replace.mp hs with ⟨hsD,hsR⟩ | hsP
    · have hsNotBlocked : ¬ H.Blocked P s := by
        intro h
        have hsB : s ∈ B := H.mem_blockedCenters.mpr ⟨⟨hsD,fun h' => hsR (List.mem_append.mpr (Or.inl h'))⟩,h⟩
        exact hsR (List.mem_append.mpr (Or.inr hsB))
      obtain ⟨u,huNot⟩ := Classical.not_forall.mp hsNotBlocked
      have hu : H.Port s u := Classical.byContradiction (fun h => huNot (fun hp => False.elim (h hp)))
      have huP : ¬ ∃ p ∈ P, G.adj p u := fun h => huNot (fun _ => h)
      refine ⟨s,u,H.port_adj hu,Or.inl (Or.inl rfl),?_⟩
      intro t ht hc
      rcases H.mem_replace.mp ht with ⟨htD,htR⟩ | htP
      · rcases hc with h | h
        · exact (H.center_unique t htD s h).trans (H.center_self hsD)
        · exact (H.center_unique t htD u h).trans hu.1
      · exfalso
        have htp := H.from_port hFrom htP
        rcases hc with h | h
        · rcases h with he | he
          · exact (hFrom t htP).2 (he ▸ hsD)
          · have hsc := H.center_unique s hsD t (Or.inr (G.symm he))
            exact hsR (hsc ▸ (hFrom t htP).1)
        · rcases h with he | he
          · have htC := (hFrom t htP).1
            rw [he,hu.1] at htC
            exact hsR htC
          · exact huP ⟨t,htP,he⟩
    · obtain ⟨a,b,ha,hb,hab,hc,huniq⟩ := hpriv s hsP
      refine ⟨a,b,hab,hc,?_⟩
      intro t ht hcov
      rcases H.mem_replace.mp ht with ⟨htD,htR⟩ | htP
      · exfalso
        rcases hcov with h | h
        · exact htR (List.mem_append.mpr (Or.inl ((H.center_unique t htD a h) ▸ ha)))
        · exact htR (List.mem_append.mpr (Or.inl ((H.center_unique t htD b h) ▸ hb)))
      · exact huniq t htP hcov
  have he := H.well _ (H.replacement_nodup hFrom hpn) (H.replacement_indep hFrom hpi)
    (H.replacement_vedom hLocal) hPrivate
  have hl := H.replacement_length (P := P) hRn hRs
  have hrlen : R'.length = R.length + B.length := by simp [R']
  change B.length + R.length = P.length
  omega



/-- A length-three path through two blocks cannot be joined at both ends
to the same outside block: the resulting cycle has length five or seven. -/
theorem no_two_contacts {d e h a x p u v : V}
    (hde : d ≠ e) (hdh : d ≠ h) (heh : e ≠ h)
    (ha : H.Port d a) (hx : H.Port e x) (hp : H.Port e p) (hxp : x ≠ p)
    (hu : H.Port h u) (hv : H.Port h v) (hax : G.adj a x)
    (hau : G.adj a u) (hpv : G.adj p v) : False := by
  have hd := H.port_center ha
  have he := H.port_center hx
  have hh := H.port_center hu
  have ax := H.port_neq ha hx hde
  have ap := H.port_neq ha hp hde
  have au := H.port_neq ha hu hdh
  have av := H.port_neq ha hv hdh
  have xu := H.port_neq hx hu heh
  have xv := H.port_neq hx hv heh
  have pu := H.port_neq hp hu heh
  have pv := H.port_neq hp hv heh
  have ae := H.port_ne_center ha he
  have ah := H.port_ne_center ha hh
  have xe := H.port_ne_center hx he
  have xh := H.port_ne_center hx hh
  have pe := H.port_ne_center hp he
  have ph := H.port_ne_center hp hh
  have ue := H.port_ne_center hu he
  have uh := H.port_ne_center hu hh
  have ve := H.port_ne_center hv he
  have vh := H.port_ne_center hv hh
  have ex := H.port_adj hx
  have ep := H.port_adj hp
  have huAdj := H.port_adj hu
  have hvAdj := H.port_adj hv
  by_cases huv : u = v
  · subst v
    have hc : G.Cycle a [x,e,p,u] := by
      simp [Cycle,ClosedWalk,List.nodup_cons,ax,ae,ap,au,xe,hxp,xu,
        Ne.symm pe,Ne.symm ue,pu,hax,G.symm ex,ep,hpv,G.symm hau]
    have := H.girth a [x,e,p,u] hc
    simp at this
  · have hc : G.Cycle a [x,e,p,v,h,u] := by
      simp [Cycle,ClosedWalk,List.nodup_cons,ax,ae,ap,av,ah,au,xe,hxp,xv,xh,xu,
        Ne.symm pe,Ne.symm ve,heh,Ne.symm ue,pv,ph,pu,vh,Ne.symm huv,Ne.symm uh,
        hax,G.symm ex,ep,hpv,G.symm hvAdj,huAdj,G.symm hau]
    have := H.girth a [x,e,p,v,h,u] hc
    simp at this

theorem exact_deg2 {h u v : V} (hu : H.Port h u) (hv : H.Port h v) (huv : u ≠ v)
    (hall : ∀ w, H.Port h w → w = u ∨ w = v) : G.Deg2 h := by
  have hh := H.port_center hu
  have he : (G.nbr h).length = [u,v].length := by
    apply equal_length (G.nbr_nodup h) (by simp [List.nodup_cons,huv])
    intro w
    constructor
    · intro hw
      have hp := H.adj_port hh ((G.nbr_spec _ _).mp hw)
      simpa using hall w hp
    · intro hw
      simp at hw
      rcases hw with rfl | rfl
      · exact (G.nbr_spec _ _).mpr (H.port_adj hu)
      · exact (G.nbr_spec _ _).mpr (H.port_adj hv)
  exact he

namespace Nine
variable {H}
variable (N : H.Nine)

def ports4 (t : V) : List V := [N.a,N.b,N.p,t]

theorem ports4_nd {t : V} (ht : H.Port N.f t) : (N.ports4 t).Nodup := by
  simp [ports4,List.nodup_cons,N.ab,H.port_neq N.pa N.pp N.de,H.port_neq N.pa ht N.df,
    H.port_neq N.pb N.pp N.de,H.port_neq N.pb ht N.df,H.port_neq N.pp ht N.ef]

theorem ports4_from {t : V} (ht : H.Port N.f t) : H.From N.centers (N.ports4 t) := by
  intro v hv
  simp [ports4] at hv
  rcases hv with rfl | rfl | rfl | rfl
  · exact ⟨by simp [centers,N.pa.1],H.port_not_center N.pa⟩
  · exact ⟨by simp [centers,N.pb.1],H.port_not_center N.pb⟩
  · exact ⟨by simp [centers,N.pp.1],H.port_not_center N.pp⟩
  · exact ⟨by simp [centers,ht.1],H.port_not_center ht⟩

theorem ports4_indep {t : V} (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y) :
    G.Indep (N.ports4 t) := by
  have hap : ¬ G.adj N.a N.p := fun he => N.xp (N.de_edge N.pa N.pp he).2.symm
  have hbp : ¬ G.adj N.b N.p := fun he => N.ab (N.de_edge N.pb N.pp he).1.symm
  have hat : ¬ G.adj N.a t := fun he => N.ab (N.df_edge N.pa ht he).1
  have hbt : ¬ G.adj N.b t := fun he => hty (N.df_edge N.pb ht he).2
  have hpt : ¬ G.adj N.p t := fun he => htq (N.ef_edge N.pp ht he).2
  intro u hu v hv huv
  simp [ports4] at hu hv
  rcases hu with rfl | rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl | rfl
  all_goals first
    | exact G.loopless _ huv
    | exact H.port_same_no_edge N.pa N.pb huv
    | exact H.port_same_no_edge N.pb N.pa huv
    | exact hap huv
    | exact hap (G.symm huv)
    | exact hbp huv
    | exact hbp (G.symm huv)
    | exact hat huv
    | exact hat (G.symm huv)
    | exact hbt huv
    | exact hbt (G.symm huv)
    | exact hpt huv
    | exact hpt (G.symm huv)

theorem ports4_local {t : V} (ht : H.Port N.f t) :
    ∀ a b, G.adj a b → H.center a ∈ N.centers → H.center b ∈ N.centers →
       ∃ p ∈ N.ports4 t, G.Close p a ∨ G.Close p b := by
  let P := N.ports4 t
  have hdc : H.Covered P N.d := H.covered_adj (by simp [P,ports4]) (G.symm (H.port_adj N.pa))
  have hec : H.Covered P N.e := H.covered_adj (by simp [P,ports4]) (G.symm (H.port_adj N.pp))
  have hfc : H.Covered P N.f := H.covered_adj (by simp [P,ports4]) (G.symm (H.port_adj ht))
  have hac : H.Covered P N.a := H.covered_sel (by simp [P,ports4])
  have hbc : H.Covered P N.b := H.covered_sel (by simp [P,ports4])
  have hpc : H.Covered P N.p := H.covered_sel (by simp [P,ports4])
  apply H.local_edges_of_ports
  · intro c hc u hu
    simp [centers] at hc
    rcases hc with rfl | rfl | rfl
    · exact Or.inl hdc
    · exact Or.inl hec
    · exact Or.inl hfc
  · intro c hc c' hc' u v hu hv huv
    simp [centers] at hc hc'
    rcases hc with rfl | rfl | rfl <;> rcases hc' with rfl | rfl | rfl
    all_goals first
      | exact False.elim (H.port_same_no_edge hu hv huv)
      | exact Or.inl ((N.de_edge hu hv huv).1.symm ▸ hac)
      | exact Or.inr ((N.de_edge hv hu (G.symm huv)).1.symm ▸ hac)
      | exact Or.inl ((N.df_edge hu hv huv).1.symm ▸ hbc)
      | exact Or.inr ((N.df_edge hv hu (G.symm huv)).1.symm ▸ hbc)
      | exact Or.inl ((N.ef_edge hu hv huv).1.symm ▸ hpc)
      | exact Or.inr ((N.ef_edge hv hu (G.symm huv)).1.symm ▸ hpc)

/-- Any selected port covers its own center and no other center. -/
theorem close_center_of_port {c d p : V} (hp : H.Port d p) (hc : c ∈ H.D)
    (hclose : G.Close p c) : c = d := by
  exact (H.center_unique c hc p (G.close_symm hclose)).trans hp.1

/-- Exact private edges for the four selected ports: the cross edges ax,by,
and the star edges ep,ft, respectively. -/
theorem ports4_private {t : V} (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y) :
    ∀ p ∈ N.ports4 t, H.LocalPrivate N.centers (N.ports4 t) p := by
  have hi := N.ports4_indep ht htq hty
  have hca : H.center N.a ∈ N.centers := by simp [centers,N.pa.1]
  have hcb : H.center N.b ∈ N.centers := by simp [centers,N.pb.1]
  have hcx : H.center N.x ∈ N.centers := by simp [centers,N.px.1]
  have hcy : H.center N.y ∈ N.centers := by simp [centers,N.py.1]
  have hce : H.center N.e ∈ N.centers := by simp [centers,H.center_self N.he]
  have hcp : H.center N.p ∈ N.centers := by simp [centers,N.pp.1]
  have hcf : H.center N.f ∈ N.centers := by simp [centers,H.center_self N.hf]
  have hct : H.center t ∈ N.centers := by simp [centers,ht.1]
  have hma : N.a ∈ N.ports4 t := by simp [ports4]
  have hmb : N.b ∈ N.ports4 t := by simp [ports4]
  have hmp : N.p ∈ N.ports4 t := by simp [ports4]
  have hmt : t ∈ N.ports4 t := by simp [ports4]
  have atsel : ∀ u ∈ N.ports4 t, ∀ v ∈ N.ports4 t, G.Close u v → u = v := by
    intro u hu v hv h
    exact h.resolve_right (hi u hu v hv)
  intro s hs
  simp [ports4] at hs
  rcases hs with rfl | rfl | rfl | rfl
  · refine ⟨N.a,N.x,hca,hcx,N.ax,Or.inl (Or.inl rfl),?_⟩
    intro u hu h
    rcases h with ha | hx
    · exact atsel u hu _ hma ha
    · simp [ports4] at hu
      rcases hu with rfl | rfl | rfl | rfl
      · rfl
      · exfalso
        rcases hx with he | he
        · exact H.port_neq N.pb N.px N.de he
        · exact N.ab (N.de_edge N.pb N.px he).1.symm
      · exfalso
        rcases hx with he | he
        · exact N.xp he.symm
        · exact H.port_same_no_edge N.pp N.px he
      · exfalso
        rcases hx with he | he
        · exact H.port_neq ht N.px N.ef.symm he
        · exact N.xp (N.ef_edge N.px ht (G.symm he)).1
  · refine ⟨N.b,N.y,hcb,hcy,N.byEdge,Or.inl (Or.inl rfl),?_⟩
    intro u hu h
    rcases h with hb | hy
    · exact atsel u hu _ hmb hb
    · simp [ports4] at hu
      rcases hu with rfl | rfl | rfl | rfl
      · exfalso
        rcases hy with he | he
        · exact H.port_neq N.pa N.py N.df he
        · exact N.ab (N.df_edge N.pa N.py he).1
      · rfl
      · exfalso
        rcases hy with he | he
        · exact H.port_neq N.pp N.py N.ef he
        · exact N.qy (N.ef_edge N.pp N.py he).2.symm
      · exfalso
        rcases hy with he | he
        · exact hty he
        · exact H.port_same_no_edge ht N.py he
  · refine ⟨N.e,N.p,hce,hcp,H.port_adj N.pp,Or.inr (Or.inl rfl),?_⟩
    intro u hu h
    rcases h with he | hp
    · simp [ports4] at hu
      rcases hu with rfl | rfl | rfl | rfl
      · exact False.elim (N.de (close_center_of_port (H := H) N.pa N.he he).symm)
      · exact False.elim (N.de (close_center_of_port (H := H) N.pb N.he he).symm)
      · rfl
      · exact False.elim (N.ef (close_center_of_port (H := H) ht N.he he))
    · exact atsel u hu _ hmp hp
  · refine ⟨N.f,s,hcf,hct,H.port_adj ht,Or.inr (Or.inl rfl),?_⟩
    intro u hu h
    rcases h with hf | hv
    · simp [ports4] at hu
      rcases hu with rfl | rfl | rfl | rfl
      · exact False.elim (N.df (close_center_of_port (H := H) N.pa N.hf hf).symm)
      · exact False.elim (N.df (close_center_of_port (H := H) N.pb N.hf hf).symm)
      · exact False.elim (N.ef (close_center_of_port (H := H) N.pp N.hf hf).symm)
      · rfl
    · exact atsel u hu _ hmt hv

theorem one_blocked {t : V} (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y) :
    (H.BlockedCenters N.centers (N.ports4 t)).length = 1 := by
  have hc := H.blocked_count N.centers_nodup N.centers_sub (N.ports4_from ht)
    (N.ports4_nd ht) (N.ports4_indep ht htq hty) (N.ports4_local ht) (N.ports4_private ht htq hty)
  change (H.BlockedCenters N.centers (N.ports4 t)).length + 3 = 4 at hc
  omega


/-- The extra blocked pair (b,p) is deliberately retained at girth eight. -/
theorem allowed_contacts {t h u v r s : V}
    (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y)
    (hout : h ∉ N.centers) (hu : H.Port h u) (hv : H.Port h v) (huv : u ≠ v)
    (hr : r ∈ N.ports4 t) (hs : s ∈ N.ports4 t)
    (hru : G.adj r u) (hsv : G.adj s v) :
    (r = N.a ∧ s = t) ∨ (r = t ∧ s = N.a) ∨
    (r = N.b ∧ s = N.p) ∨ (r = N.p ∧ s = N.b) := by
  have hhd : h ≠ N.d := fun he => hout (by simp [centers,he])
  have hhe : h ≠ N.e := fun he => hout (by simp [centers,he])
  have hhf : h ≠ N.f := fun he => hout (by simp [centers,he])
  have noAP : ∀ {w z}, H.Port h w → H.Port h z → G.adj N.a w → G.adj N.p z → False :=
    fun hw hz ha hp => H.no_two_contacts N.de hhd.symm hhe.symm N.pa N.px N.pp N.xp hw hz N.ax ha hp
  have noBT : ∀ {w z}, H.Port h w → H.Port h z → G.adj N.b w → G.adj t z → False :=
    fun hw hz hb ht' => H.no_two_contacts N.df hhd.symm hhf.symm N.pb N.py ht hty.symm hw hz N.byEdge hb ht'
  have noPT : ∀ {w z}, H.Port h w → H.Port h z → G.adj N.p w → G.adj t z → False :=
    fun hw hz hp ht' => H.no_two_contacts N.ef hhe.symm hhf.symm N.pp N.pq ht htq.symm hw hz N.pqEdge hp ht'
  simp [ports4] at hr hs
  rcases hr with rfl | rfl | rfl | rfl <;> rcases hs with rfl | rfl | rfl | rfl
  all_goals first
    | exact Or.inl ⟨rfl,rfl⟩
    | exact Or.inr (Or.inl ⟨rfl,rfl⟩)
    | exact Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩))
    | exact Or.inr (Or.inr (Or.inr ⟨rfl,rfl⟩))
    | exact False.elim (huv (H.cross_unique hhd.symm N.pa hu hru N.pa hv hsv).2)
    | exact False.elim (huv (H.cross_unique hhd.symm N.pa hu hru N.pb hv hsv).2)
    | exact False.elim (huv (H.cross_unique hhd.symm N.pb hu hru N.pa hv hsv).2)
    | exact False.elim (huv (H.cross_unique hhd.symm N.pb hu hru N.pb hv hsv).2)
    | exact False.elim (huv (H.cross_unique hhe.symm N.pp hu hru N.pp hv hsv).2)
    | exact False.elim (huv (H.cross_unique hhf.symm ht hu hru ht hv hsv).2)
    | exact False.elim (noAP hu hv hru hsv)
    | exact False.elim (noAP hv hu hsv hru)
    | exact False.elim (noBT hu hv hru hsv)
    | exact False.elim (noBT hv hu hsv hru)
    | exact False.elim (noPT hu hv hru hsv)
    | exact False.elim (noPT hv hu hsv hru)

/-- A degree-two outside center joining two selected ports through its own
 two distinct ports. -/
structure Bridge (left right : V) where
  h : V
  u : V
  v : V
  hout : h ∉ N.centers
  hu : H.Port h u
  hv : H.Port h v
  uv : u ≠ v
  deg : G.Deg2 h
  lu : G.adj left u
  rv : G.adj right v

/-- Classifying the unique blocked center needs only the exclusion of
cycles of length at most seven. It is one of two types. -/
theorem bridge_either {t : V} (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y) :
    Nonempty (N.Bridge N.a t) ∨ Nonempty (N.Bridge N.b N.p) := by
  have hlen := N.one_blocked ht htq hty
  have hex : ∃ h, h ∈ H.BlockedCenters N.centers (N.ports4 t) := by
    cases hlist : H.BlockedCenters N.centers (N.ports4 t) with
    | nil => simp [hlist] at hlen
    | cons h hs => exact ⟨h,by simp [hlist]⟩
  obtain ⟨h,hm⟩ := hex
  obtain ⟨⟨hh,hout⟩,hb⟩ := H.mem_blockedCenters.mp hm
  obtain ⟨u,v,hu,hv,huv⟩ := H.two_ports hh
  obtain ⟨r,hr,hru⟩ := hb u hu
  obtain ⟨s,hs,hsv⟩ := hb v hv
  have hpair := N.allowed_contacts ht htq hty hout hu hv huv hr hs hru hsv
  have hdeg : G.Deg2 h := by
    apply H.exact_deg2 hu hv huv
    intro w hw
    apply Classical.byContradiction
    intro hno
    have hwu : w ≠ u := fun h => hno (Or.inl h)
    have hwv : w ≠ v := fun h => hno (Or.inr h)
    obtain ⟨z,hz,hzw⟩ := hb w hw
    have hpair' := N.allowed_contacts ht htq hty hout hu hw hwu.symm hr hz hru hzw
    have a_b := N.ab
    have a_p := H.port_neq N.pa N.pp N.de
    have a_t := H.port_neq N.pa ht N.df
    have b_p := H.port_neq N.pb N.pp N.de
    have b_t := H.port_neq N.pb ht N.df
    have p_t := H.port_neq N.pp ht N.ef
    have hzs : z = s := by grind
    subst z
    have hsp := H.from_port (N.ports4_from ht) hs
    have hch : H.center s ≠ h := fun he => hout (he ▸ (N.ports4_from ht s hs).1)
    exact hwv ((H.cross_unique hch hsp hw hzw hsp hv hsv).2)
  rcases hpair with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl ⟨⟨h,u,v,hout,hu,hv,huv,hdeg,hru,hsv⟩⟩
  · exact Or.inl ⟨⟨h,v,u,hout,hv,hu,huv.symm,hdeg,hsv,hru⟩⟩
  · exact Or.inr ⟨⟨h,u,v,hout,hu,hv,huv,hdeg,hru,hsv⟩⟩
  · exact Or.inr ⟨⟨h,v,u,hout,hv,hu,huv.symm,hdeg,hsv,hru⟩⟩

/-- The new nine-cycle from a bridge of the first type. First center
is the bridge center; second is the original d; third is f. -/
def bridgeNineA {t : V} (ht : H.Port N.f t) (hty : t ≠ N.y) (B : N.Bridge N.a t) : H.Nine where
  d := B.h; e := N.d; f := N.f
  a := B.u; b := B.v; x := N.a; p := N.b; q := N.y; y := t
  de := fun he => B.hout (by simp [centers,he])
  df := fun he => B.hout (by simp [centers,he])
  ef := N.df
  pa := B.hu; pb := B.hv; px := N.pa; pp := N.pb; pq := N.py; py := ht
  ab := B.uv; xp := N.ab; qy := hty.symm
  ax := G.symm B.lu; pqEdge := N.byEdge; byEdge := G.symm B.rv

/-- The new nine-cycle from the second blocked type. First center
is the bridge center; second is original d; third is e. -/
def bridgeNineB (B : N.Bridge N.b N.p) : H.Nine where
  d := B.h; e := N.d; f := N.e
  a := B.u; b := B.v; x := N.b; p := N.a; q := N.x; y := N.p
  de := fun he => B.hout (by simp [centers,he])
  df := fun he => B.hout (by simp [centers,he])
  ef := N.de
  pa := B.hu; pb := B.hv; px := N.pb; pp := N.pa; pq := N.px; py := N.pp
  ab := B.uv; xp := N.ab.symm; qy := N.xp
  ax := G.symm B.lu; pqEdge := N.ax; byEdge := G.symm B.rv

end Nine

/-- If a block has at least three ports, a port distinct from two prescribed
ones exists. The distinctness hypothesis is not even needed. -/
theorem extra_port {f q y : V} (hf : f ∈ H.D) (hdeg : ¬ G.Deg2 f) :
    ∃ t, H.Port f t ∧ t ≠ q ∧ t ≠ y := by
  apply Classical.byContradiction
  intro hno
  have hs : G.nbr f ⊆ [q,y] := by
    intro t ht
    have hp := H.adj_port hf ((G.nbr_spec _ _).mp ht)
    by_cases hq : t = q
    · simp [hq]
    · by_cases hy : t = y
      · simp [hy]
      · exact False.elim (hno ⟨t,hp,hq,hy⟩)
  have hle := (G.nbr_nodup f).length_le_of_subset hs
  have hmin := H.minDeg f
  simp at hle
  apply hdeg
  unfold Deg2
  omega

theorem nine_two_deg2 : ∃ N : H.Nine, G.Deg2 N.d ∧ G.Deg2 N.e := by
  obtain ⟨d,hd,hdeg⟩ := H.degreeTwo
  obtain ⟨N,hNd⟩ := H.nine_at_deg2 hd hdeg
  have hd2 : G.Deg2 N.d := hNd ▸ hdeg
  by_cases he2 : G.Deg2 N.e
  · exact ⟨N,hd2,he2⟩
  · by_cases hf2 : G.Deg2 N.f
    · -- Rotate the centers so that d and f become the first two.
      let M : H.Nine := {
        d := N.d, e := N.f, f := N.e,
        a := N.b, b := N.a, x := N.y, p := N.q, q := N.p, y := N.x,
        de := N.df, df := N.de, ef := N.ef.symm,
        pa := N.pb, pb := N.pa, px := N.py, pp := N.pq, pq := N.pp, py := N.px,
        ab := N.ab.symm, xp := N.qy.symm, qy := N.xp.symm,
        ax := N.byEdge, pqEdge := G.symm N.pqEdge, byEdge := N.ax }
      exact ⟨M,hd2,hf2⟩
    · obtain ⟨t,ht,htq,hty⟩ := H.extra_port N.hf hf2
      rcases N.bridge_either ht htq hty with hA | hB
      · obtain ⟨B⟩ := hA
        exact ⟨N.bridgeNineA ht hty B,B.deg,hd2⟩
      · obtain ⟨B⟩ := hB
        exact ⟨N.bridgeNineB B,B.deg,hd2⟩


/-- Efficiency gives unique covering witnesses. -/
theorem efficient_unique {S : List V} (he : G.Efficient S) {s t v : V}
    (hs : s ∈ S) (ht : t ∈ S) (hsv : G.Close s v) (htv : G.Close t v) : s = t := by
  obtain ⟨p,hp,hpc,huniq⟩ := he v
  exact (huniq s hs hsv).trans (huniq t ht htv).symm

theorem deg2_from_neighbors {s a b : V} (ha : G.adj s a) (hb : G.adj s b) (hab : a ≠ b)
    (hall : ∀ v, G.adj s v → v = a ∨ v = b) : G.Deg2 s := by
  have hlen : (G.nbr s).length = [a,b].length := by
    apply equal_length (G.nbr_nodup s) (by simp [List.nodup_cons,hab])
    intro v
    rw [G.nbr_spec]
    simp only [List.mem_cons,List.mem_nil_iff,or_false]
    exact ⟨hall v, fun h => h.elim (fun h => h.symm ▸ ha) (fun h => h.symm ▸ hb)⟩
  exact hlen

theorem neighbors_of_deg2 {s a b : V} (hdeg : G.Deg2 s) (ha : G.adj s a) (hb : G.adj s b)
    (hab : a ≠ b) : ∀ v, G.adj s v → v = a ∨ v = b := by
  intro v hv
  apply Classical.byContradiction
  intro hno
  have hva : v ≠ a := fun h => hno (Or.inl h)
  have hvb : v ≠ b := fun h => hno (Or.inr h)
  have hn : [v,a,b].Nodup := by simp [List.nodup_cons,hva,hvb,hab]
  have hs : [v,a,b] ⊆ G.nbr s := by
    intro w hw
    simp at hw
    rcases hw with rfl | rfl | rfl
    · exact (G.nbr_spec _ _).mpr hv
    · exact (G.nbr_spec _ _).mpr ha
    · exact (G.nbr_spec _ _).mpr hb
  have hle := hn.length_le_of_subset hs
  simp [Deg2] at hdeg
  simp at hle
  omega

theorem efficient_no_outside {R P : List V} (hfrom : H.From R P)
    (he : G.Efficient (H.Replace R P)) {s v : V} (hs : s ∈ P) (hsv : G.Close s v) :
    H.center v ∈ R := by
  apply Classical.byContradiction
  intro hv
  have hc : H.center v ∈ H.Replace R P := H.mem_replace.mpr (Or.inl ⟨H.center_mem v,hv⟩)
  have hs' : s ∈ H.Replace R P := H.mem_replace.mpr (Or.inr hs)
  have heq := efficient_unique he hs' hc hsv (H.center_close v)
  exact (hfrom s hs).2 (heq ▸ H.center_mem v)

namespace Nine
variable {H}
variable (N : H.Nine)

/-- When all three centers are degree two, rotating the three selected
centers gives another efficient dominating set. Explicit uniqueness,
rather than a numerical degree sum, proves the three new centers have
exactly their two cycle neighbors. -/
theorem three_deg2_rotate (hd : G.Deg2 N.d) (he : G.Deg2 N.e) (hf : G.Deg2 N.f) :
    G.Deg2 N.a ∧ G.Deg2 N.p ∧ G.Deg2 N.y := by
  let P := [N.a,N.p,N.y]
  have hap := H.port_neq N.pa N.pp N.de
  have hay := H.port_neq N.pa N.py N.df
  have hpy := H.port_neq N.pp N.py N.ef
  have hfrom : H.From N.centers P := by
    intro v hv
    simp [P] at hv
    rcases hv with rfl | rfl | rfl
    · exact ⟨by simp [centers,N.pa.1],H.port_not_center N.pa⟩
    · exact ⟨by simp [centers,N.pp.1],H.port_not_center N.pp⟩
    · exact ⟨by simp [centers,N.py.1],H.port_not_center N.py⟩
  have hpn : P.Nodup := by simp [P,List.nodup_cons,hap,hay,hpy]
  have hapN : ¬ G.adj N.a N.p := fun h => N.xp (N.de_edge N.pa N.pp h).2.symm
  have hayN : ¬ G.adj N.a N.y := fun h => N.ab (N.df_edge N.pa N.py h).1
  have hpyN : ¬ G.adj N.p N.y := fun h => N.qy (N.ef_edge N.pp N.py h).2.symm
  have hpi : G.Indep P := by
    intro u hu v hv hadj
    simp [P] at hu hv
    rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
    all_goals first
      | exact G.loopless _ hadj
      | exact hapN hadj
      | exact hapN (G.symm hadj)
      | exact hayN hadj
      | exact hayN (G.symm hadj)
      | exact hpyN hadj
      | exact hpyN (G.symm hadj)
  have hassign : ∀ v, H.center v ∈ N.centers →
      (v = N.a ∨ v = N.d ∨ v = N.x) ∨
      (v = N.p ∨ v = N.e ∨ v = N.q) ∨ (v = N.y ∨ v = N.f ∨ v = N.b) := by
    intro v hv
    rcases H.center_or_port v with h | hp
    · simp [centers] at hv
      rcases hv with hv | hv | hv <;> grind
    · simp [centers] at hv
      rcases hv with hv | hv | hv
      · have hz := H.pair_ports N.pa N.pb N.ab hd v (hv ▸ hp)
        grind
      · have hz := H.pair_ports N.px N.pp N.xp he v (hv ▸ hp)
        grind
      · have hz := H.pair_ports N.pq N.py N.qy hf v (hv ▸ hp)
        grind
  have hA : ∀ v, (v = N.a ∨ v = N.d ∨ v = N.x) → G.Close N.a v := by
    intro v hv
    rcases hv with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (G.symm (H.port_adj N.pa))
    · exact Or.inr N.ax
  have hP : ∀ v, (v = N.p ∨ v = N.e ∨ v = N.q) → G.Close N.p v := by
    intro v hv
    rcases hv with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (G.symm (H.port_adj N.pp))
    · exact Or.inr N.pqEdge
  have hY : ∀ v, (v = N.y ∨ v = N.f ∨ v = N.b) → G.Close N.y v := by
    intro v hv
    rcases hv with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (G.symm (H.port_adj N.py))
    · exact Or.inr (G.symm N.byEdge)
  have hdom : G.Dom (H.Replace N.centers P) := by
    apply H.replacement_dom
    intro v hv
    rcases hassign v hv with ha | hp | hy
    · exact ⟨N.a,by simp [P],hA v ha⟩
    · exact ⟨N.p,by simp [P],hP v hp⟩
    · exact ⟨N.y,by simp [P],hY v hy⟩
  have hlen := H.replacement_length (P := P) N.centers_nodup N.centers_sub
  change (H.Replace N.centers P).length + 3 = H.D.length + 3 at hlen
  have heff := H.equalEff _ (H.replacement_nodup hfrom hpn) (H.replacement_indep hfrom hpi) hdom (by omega)
  have hma : N.a ∈ P := by simp [P]
  have hmp : N.p ∈ P := by simp [P]
  have hmy : N.y ∈ P := by simp [P]
  have hra : N.a ∈ H.Replace N.centers P := H.mem_replace.mpr (Or.inr hma)
  have hrp : N.p ∈ H.Replace N.centers P := H.mem_replace.mpr (Or.inr hmp)
  have hry : N.y ∈ H.Replace N.centers P := H.mem_replace.mpr (Or.inr hmy)
  refine ⟨?_,?_,?_⟩
  · apply deg2_from_neighbors (G.symm (H.port_adj N.pa)) N.ax (Ne.symm (H.port_ne_center N.px N.hd))
    intro v hv
    have hc := H.efficient_no_outside hfrom heff hma (Or.inr hv)
    rcases hassign v hc with ha | hp | hy
    · rcases ha with rfl | h | h
      · exact False.elim (G.loopless _ hv)
      · exact Or.inl h
      · exact Or.inr h
    · exact False.elim (hap (efficient_unique heff hra hrp (Or.inr hv) (hP v hp)))
    · exact False.elim (hay (efficient_unique heff hra hry (Or.inr hv) (hY v hy)))
  · apply deg2_from_neighbors (G.symm (H.port_adj N.pp)) N.pqEdge (Ne.symm (H.port_ne_center N.pq N.he))
    intro v hv
    have hc := H.efficient_no_outside hfrom heff hmp (Or.inr hv)
    rcases hassign v hc with ha | hp | hy
    · exact False.elim (hap (efficient_unique heff hrp hra (Or.inr hv) (hA v ha)).symm)
    · rcases hp with rfl | h | h
      · exact False.elim (G.loopless _ hv)
      · exact Or.inl h
      · exact Or.inr h
    · exact False.elim (hpy (efficient_unique heff hrp hry (Or.inr hv) (hY v hy)))
  · apply deg2_from_neighbors (G.symm (H.port_adj N.py)) (G.symm N.byEdge) (Ne.symm (H.port_ne_center N.pb N.hf))
    intro v hv
    have hc := H.efficient_no_outside hfrom heff hmy (Or.inr hv)
    rcases hassign v hc with ha | hp | hy
    · exact False.elim (hay (efficient_unique heff hry hra (Or.inr hv) (hA v ha)).symm)
    · exact False.elim (hpy (efficient_unique heff hry hrp (Or.inr hv) (hP v hp)).symm)
    · rcases hy with rfl | h | h
      · exact False.elim (G.loopless _ hv)
      · exact Or.inl h
      · exact Or.inr h

/-- The displayed nine-cycle really has nine distinct vertices. -/
def vertices : List V := [N.d,N.a,N.x,N.e,N.p,N.q,N.f,N.y,N.b]

theorem vertices_nodup : N.vertices.Nodup := by
  have cd := H.center_self N.hd
  have ce := H.center_self N.he
  have cf := H.center_self N.hf
  have pa := N.pa.1; have pa' := N.pa.2
  have pb := N.pb.1; have pb' := N.pb.2
  have px := N.px.1; have px' := N.px.2
  have pp := N.pp.1; have pp' := N.pp.2
  have pq := N.pq.1; have pq' := N.pq.2
  have py := N.py.1; have py' := N.py.2
  have hde := N.de; have hdf := N.df; have hef := N.ef
  have hab := N.ab; have hxp := N.xp; have hqy := N.qy
  have neq_d_a : N.d ≠ N.a := by grind
  have neq_d_x : N.d ≠ N.x := by grind
  have neq_d_e : N.d ≠ N.e := by grind
  have neq_d_p : N.d ≠ N.p := by grind
  have neq_d_q : N.d ≠ N.q := by grind
  have neq_d_f : N.d ≠ N.f := by grind
  have neq_d_y : N.d ≠ N.y := by grind
  have neq_d_b : N.d ≠ N.b := by grind
  have neq_a_x : N.a ≠ N.x := by grind
  have neq_a_e : N.a ≠ N.e := by grind
  have neq_a_p : N.a ≠ N.p := by grind
  have neq_a_q : N.a ≠ N.q := by grind
  have neq_a_f : N.a ≠ N.f := by grind
  have neq_a_y : N.a ≠ N.y := by grind
  have neq_a_b : N.a ≠ N.b := by grind
  have neq_x_e : N.x ≠ N.e := by grind
  have neq_x_p : N.x ≠ N.p := by grind
  have neq_x_q : N.x ≠ N.q := by grind
  have neq_x_f : N.x ≠ N.f := by grind
  have neq_x_y : N.x ≠ N.y := by grind
  have neq_x_b : N.x ≠ N.b := by grind
  have neq_e_p : N.e ≠ N.p := by grind
  have neq_e_q : N.e ≠ N.q := by grind
  have neq_e_f : N.e ≠ N.f := by grind
  have neq_e_y : N.e ≠ N.y := by grind
  have neq_e_b : N.e ≠ N.b := by grind
  have neq_p_q : N.p ≠ N.q := by grind
  have neq_p_f : N.p ≠ N.f := by grind
  have neq_p_y : N.p ≠ N.y := by grind
  have neq_p_b : N.p ≠ N.b := by grind
  have neq_q_f : N.q ≠ N.f := by grind
  have neq_q_y : N.q ≠ N.y := by grind
  have neq_q_b : N.q ≠ N.b := by grind
  have neq_f_y : N.f ≠ N.y := by grind
  have neq_f_b : N.f ≠ N.b := by grind
  have neq_y_b : N.y ≠ N.b := by grind
  simp [vertices,List.nodup_cons,neq_d_a,neq_d_x,neq_d_e,neq_d_p,neq_d_q,neq_d_f,neq_d_y,neq_d_b,neq_a_x,neq_a_e,neq_a_p,neq_a_q,neq_a_f,neq_a_y,neq_a_b,neq_x_e,neq_x_p,neq_x_q,neq_x_f,neq_x_y,neq_x_b,neq_e_p,neq_e_q,neq_e_f,neq_e_y,neq_e_b,neq_p_q,neq_p_f,neq_p_y,neq_p_b,neq_q_f,neq_q_y,neq_q_b,neq_f_y,neq_f_b,neq_y_b]

theorem is_cycle : G.Cycle N.d [N.a,N.x,N.e,N.p,N.q,N.f,N.y,N.b] := by
  refine ⟨N.vertices_nodup,by simp,?_⟩
  simp [ClosedWalk,H.port_adj N.pa,N.ax,G.symm (H.port_adj N.px),H.port_adj N.pp,N.pqEdge,
    G.symm (H.port_adj N.pq),H.port_adj N.py,G.symm N.byEdge,G.symm (H.port_adj N.pb)]

end Nine


/-- A set closed under adjacency contains every vertex reachable from any
of its members. -/
theorem reach_mem {L : List V} (hclosed : ∀ v ∈ L, ∀ w, G.adj v w → w ∈ L)
    {a b : V} (ha : a ∈ L) (hr : G.Reach a b) : b ∈ L := by
  induction hr with
  | refl => exact ha
  | step hreach hadj ih => exact hclosed _ ih _ hadj

theorem walk_end {first cur : V} {xs : List V} (hw : G.ClosedWalk first cur xs) :
    ∃ z ∈ cur :: xs, G.adj z first := by
  induction xs generalizing cur with
  | nil => exact ⟨cur,by simp,hw⟩
  | cons v vs ih =>
    obtain ⟨z,hz,hza⟩ := ih hw.2
    exact ⟨z,List.mem_cons_of_mem _ hz,hza⟩

/-- All vertices after the first in a simple cycle are closed under
adjacency if their degree is two. The predecessor and successor are
proved distinct from list nodup. -/
theorem walk_internal_closed {L : List V} {first prev cur : V} {xs : List V}
    (hfirst : first ∈ L) (hall : prev :: cur :: xs ⊆ L)
    (hprev : G.adj prev cur) (hw : G.ClosedWalk first cur xs)
    (hn : (prev :: cur :: xs).Nodup) (hstart : first ∉ cur :: xs)
    (hprevfirst : prev ≠ first ∨ xs ≠ []) (hdeg : ∀ v ∈ L, G.Deg2 v) :
    ∀ v ∈ cur :: xs, ∀ w, G.adj v w → w ∈ L := by
  induction xs generalizing prev cur with
  | nil =>
    intro v hv w hadj
    have he : v = cur := by simpa using hv
    subst v
    have hpf : prev ≠ first := by simpa using hprevfirst
    rcases neighbors_of_deg2 (hdeg cur (hall (by simp))) (G.symm hprev) hw hpf w hadj with rfl | rfl
    · exact hall (by simp)
    · exact hfirst
  | cons nxt ys ih =>
    intro v hv w hadj
    have hpn : prev ≠ nxt := fun he => (List.nodup_cons.mp hn).1 (by simp [he])
    rcases List.mem_cons.mp hv with rfl | hv
    · rcases neighbors_of_deg2 (hdeg v (hall (by simp))) (G.symm hprev) hw.1 hpn w hadj with rfl | rfl
      · exact hall (by simp)
      · exact hall (by simp)
    · have hsub : cur :: nxt :: ys ⊆ L := fun z hz => hall (List.mem_cons_of_mem _ hz)
      have hn' := (List.nodup_cons.mp hn).2
      have hs' : first ∉ nxt :: ys := fun h => hstart (List.mem_cons_of_mem _ h)
      have hcf : cur ≠ first := fun he => hstart (by simp [he])
      exact ih hsub hw.1 hw.2 hn' hs' (Or.inl hcf) v hv w hadj

theorem cycle_closed_deg2 {first : V} {xs : List V} (hc : G.Cycle first xs)
    (hdeg : ∀ v ∈ first :: xs, G.Deg2 v) :
    ∀ v ∈ first :: xs, ∀ w, G.adj v w → w ∈ first :: xs := by
  obtain ⟨hn,hlen,hw⟩ := hc
  cases xs with
  | nil => simp at hlen
  | cons cur ys =>
    cases ys with
    | nil => simp at hlen
    | cons nxt zs =>
      have hstart := (List.nodup_cons.mp hn).1
      have hcur := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1
      intro v hv w hadj
      rcases List.mem_cons.mp hv with rfl | hv
      · obtain ⟨z,hz,hzf⟩ := walk_end hw.2.2
        have hcz : cur ≠ z := fun he => hcur (he.symm ▸ hz)
        rcases neighbors_of_deg2 (hdeg v (by simp)) hw.1 (G.symm hzf) hcz w hadj with rfl | rfl
        · simp
        · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hz)
      · exact walk_internal_closed (by simp) (fun _ hz => hz) hw.1 hw.2 hn hstart
          (Or.inr (by simp)) hdeg v hv w hadj

/-- The all-degree-two-center case forces an isolated nine-cycle, hence
in a connected graph it precludes a cycle of length eight. -/
theorem no_three_deg2 (hconn : G.Connected) (h8 : G.Has8) (N : H.Nine)
    (hd : G.Deg2 N.d) (he : G.Deg2 N.e) (hf : G.Deg2 N.f) : False := by
  obtain ⟨ha,hp,hy⟩ := N.three_deg2_rotate hd he hf
  obtain ⟨hx,hb,hq⟩ := N.flip.three_deg2_rotate he hd hf
  change G.Deg2 N.x at hx
  change G.Deg2 N.b at hb
  change G.Deg2 N.q at hq
  have hdeg : ∀ v ∈ N.vertices, G.Deg2 v := by
    intro v hv
    simp [Nine.vertices] at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hcl : ∀ v ∈ N.vertices, ∀ w, G.adj v w → w ∈ N.vertices := cycle_closed_deg2 N.is_cycle hdeg
  have hall : ∀ v, v ∈ N.vertices := fun v => reach_mem hcl (by simp [Nine.vertices]) (hconn N.d v)
  obtain ⟨first,xs,hc,hlen⟩ := h8
  have h8d : ∀ v ∈ first :: xs, G.Deg2 v := fun v _ => hdeg v (hall v)
  have h8cl := cycle_closed_deg2 hc h8d
  have h8all : ∀ v, v ∈ first :: xs := fun v => reach_mem h8cl (by simp) (hconn first v)
  have hle := N.vertices_nodup.length_le_of_subset (fun x _ => h8all x)
  simp [Nine.vertices] at hle
  omega


namespace Nine
variable {H}
variable (N : H.Nine)

theorem bridgeA_of_two_deg2 (hconn : G.Connected) (h8 : G.Has8)
    (hd : G.Deg2 N.d) (he : G.Deg2 N.e) {t : V}
    (ht : H.Port N.f t) (htq : t ≠ N.q) (hty : t ≠ N.y) : Nonempty (N.Bridge N.a t) := by
  rcases N.bridge_either ht htq hty with h | hB
  · exact h
  · obtain ⟨B⟩ := hB
    exact False.elim (H.no_three_deg2 hconn h8 (N.bridgeNineB B) B.deg hd he)

/-- Every port except y has a two-port spoke with center distinct
from d and f. The original e block supplies the spoke for q. -/
structure Spoke where
  h : V
  u : V
  v : V
  hd : h ≠ N.d
  hf : h ≠ N.f
  hu : H.Port h u
  hv : H.Port h v
  uv : u ≠ v
  deg : G.Deg2 h
  au : G.adj N.a u

def qSpoke (he : G.Deg2 N.e) : N.Spoke :=
  ⟨N.e,N.x,N.p,N.de.symm,N.ef,N.px,N.pp,N.xp,he,N.ax⟩

theorem spoke_exists (hconn : G.Connected) (h8 : G.Has8)
    (hd : G.Deg2 N.d) (he : G.Deg2 N.e) {t : V}
    (ht : H.Port N.f t) (hty : t ≠ N.y) : ∃ S : N.Spoke, G.adj t S.v := by
  by_cases htq : t = N.q
  · subst t
    exact ⟨N.qSpoke he,G.symm N.pqEdge⟩
  · obtain ⟨B⟩ := N.bridgeA_of_two_deg2 hconn h8 hd he ht htq hty
    exact ⟨⟨B.h,B.u,B.v,fun h => B.hout (by simp [centers,h]),
      fun h => B.hout (by simp [centers,h]),B.hu,B.hv,B.uv,B.deg,B.lu⟩,B.rv⟩

theorem spoke_indep (S T : N.Spoke) (hst : S.h ≠ T.h) : ¬ G.adj S.v T.v := by
  intro ha
  have hnd : [S.v,S.h,S.u,N.a,T.u,T.h,T.v].Nodup := by
    have hs := H.port_center S.hu
    have ht := H.port_center T.hu
    have hd := N.hd
    have cs := H.center_self hs
    have ct := H.center_self ht
    have cd := H.center_self hd
    have sv := S.hv.1
    have su := S.hu.1
    have tu := T.hu.1
    have tv := T.hv.1
    have na := N.pa.1
    have svne := S.hv.2
    have sune := S.hu.2
    have tune := T.hu.2
    have tvne := T.hv.2
    have shd := S.hd
    have thd := T.hd
    have suv := S.uv
    have tuv := T.uv
    have ne_0_1 : S.v ≠ S.h := by grind
    have ne_0_2 : S.v ≠ S.u := by grind
    have ne_0_3 : S.v ≠ N.a := by grind
    have ne_0_4 : S.v ≠ T.u := by grind
    have ne_0_5 : S.v ≠ T.h := by grind
    have ne_0_6 : S.v ≠ T.v := by grind
    have ne_1_2 : S.h ≠ S.u := by grind
    have ne_1_3 : S.h ≠ N.a := by grind
    have ne_1_4 : S.h ≠ T.u := by grind
    have ne_1_5 : S.h ≠ T.h := by grind
    have ne_1_6 : S.h ≠ T.v := by grind
    have ne_2_3 : S.u ≠ N.a := by grind
    have ne_2_4 : S.u ≠ T.u := by grind
    have ne_2_5 : S.u ≠ T.h := by grind
    have ne_2_6 : S.u ≠ T.v := by grind
    have ne_3_4 : N.a ≠ T.u := by grind
    have ne_3_5 : N.a ≠ T.h := by grind
    have ne_3_6 : N.a ≠ T.v := by grind
    have ne_4_5 : T.u ≠ T.h := by grind
    have ne_4_6 : T.u ≠ T.v := by grind
    have ne_5_6 : T.h ≠ T.v := by grind
    simp [List.nodup_cons,ne_0_1,ne_0_2,ne_0_3,ne_0_4,ne_0_5,ne_0_6,ne_1_2,ne_1_3,ne_1_4,ne_1_5,ne_1_6,ne_2_3,ne_2_4,ne_2_5,ne_2_6,ne_3_4,ne_3_5,ne_3_6,ne_4_5,ne_4_6,ne_5_6]
  have hc : G.Cycle S.v [S.h,S.u,N.a,T.u,T.h,T.v] := by
    refine ⟨hnd,by simp,?_⟩
    simp [ClosedWalk,G.symm (H.port_adj S.hv),H.port_adj S.hu,G.symm S.au,
      T.au,G.symm (H.port_adj T.hu),H.port_adj T.hv,G.symm ha]
  have hh := H.girth _ _ hc
  simp at hh

/-- The simultaneous exchange in the two-degree-two-center case.
Every port of f other than y receives its own spoke. The rotated
set has equal cardinality and is efficient; this forces y to have
degree two, without any numerical approximation or counting heuristic. -/
theorem high_third_deg_y (hconn : G.Connected) (h8 : G.Has8)
    (hd : G.Deg2 N.d) (he : G.Deg2 N.e) : G.Deg2 N.y := by
  let T := pick (G.nbr N.f) (fun t => t ≠ N.y)
  have tnd : T.Nodup := pick_nodup (G.nbr_nodup _) _
  have tgood : ∀ t, t ∈ T ↔ H.Port N.f t ∧ t ≠ N.y := by
    intro t
    simp only [T,mem_pick,G.nbr_spec]
    exact ⟨fun h => ⟨H.adj_port N.hf h.1,h.2⟩,fun h => ⟨H.port_adj h.1,h.2⟩⟩
  let sp : V → N.Spoke := fun t => if h : t ∈ T then
    Classical.choose (N.spoke_exists hconn h8 hd he ((tgood t).mp h).1 ((tgood t).mp h).2)
    else N.qSpoke he
  have tv : ∀ t ∈ T, G.adj t (sp t).v := by
    intro t ht
    simp only [sp,dite_eq_left ht]
    exact Classical.choose_spec (N.spoke_exists hconn h8 hd he ((tgood t).mp ht).1 ((tgood t).mp ht).2)
  have cinj : ∀ s ∈ T, ∀ t ∈ T, (sp s).h = (sp t).h → s = t := by
    intro s hs t ht heq
    have hp : H.Port (sp s).h (sp t).v := heq.symm ▸ (sp t).hv
    exact (H.cross_unique (sp s).hf.symm ((tgood s).mp hs).1 (sp s).hv (tv s hs)
      ((tgood t).mp ht).1 hp (tv t ht)).1
  have vinj : ∀ s ∈ T, ∀ t ∈ T, (sp s).v = (sp t).v → s = t := by
    intro s hs t ht heq
    apply cinj s hs t ht
    exact (sp s).hv.1.symm.trans (heq ▸ (sp t).hv.1)
  let R := N.d :: N.f :: T.map (fun t => (sp t).h)
  let P := N.a :: N.y :: T.map (fun t => (sp t).v)
  have rmem : ∀ c, c ∈ R ↔ c = N.d ∨ c = N.f ∨ ∃ t ∈ T, c = (sp t).h := by
    intro c
    simp only [R,List.mem_cons,List.mem_map]
    constructor
    · rintro (h|h|⟨t,ht,h⟩)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨t,ht,h.symm⟩)
    · rintro (h|h|⟨t,ht,h⟩)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨t,ht,h.symm⟩)
  have pmem : ∀ c, c ∈ P ↔ c = N.a ∨ c = N.y ∨ ∃ t ∈ T, c = (sp t).v := by
    intro c
    simp only [P,List.mem_cons,List.mem_map]
    constructor
    · rintro (h|h|⟨t,ht,h⟩)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨t,ht,h.symm⟩)
    · rintro (h|h|⟨t,ht,h⟩)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨t,ht,h.symm⟩)
  have rnd : R.Nodup := by
    simp only [R,List.nodup_cons,List.mem_cons,List.mem_map,not_or]
    refine ⟨⟨N.df,?_⟩,?_ ,nodup_map_on tnd cinj⟩
    · rintro ⟨t,ht,heq⟩
      exact (sp t).hd heq
    · rintro ⟨t,ht,heq⟩
      exact (sp t).hf heq
  have pnd : P.Nodup := by
    simp only [P,List.nodup_cons,List.mem_cons,List.mem_map,not_or]
    refine ⟨⟨H.port_neq N.pa N.py N.df,?_⟩,?_ ,nodup_map_on tnd vinj⟩
    · rintro ⟨t,ht,heq⟩
      exact H.port_neq (sp t).hv N.pa (sp t).hd heq
    · rintro ⟨t,ht,heq⟩
      exact H.port_neq (sp t).hv N.py (sp t).hf heq
  have rs : R ⊆ H.D := by
    intro c hc
    rcases (rmem c).mp hc with rfl|rfl|⟨t,ht,rfl⟩
    · exact N.hd
    · exact N.hf
    · exact H.port_center (sp t).hv
  have hfrom : H.From R P := by
    intro c hc
    rcases (pmem c).mp hc with rfl|rfl|⟨t,ht,rfl⟩
    · exact ⟨(rmem _).mpr (Or.inl N.pa.1),H.port_not_center N.pa⟩
    · exact ⟨(rmem _).mpr (Or.inr (Or.inl N.py.1)),H.port_not_center N.py⟩
    · exact ⟨(rmem _).mpr (Or.inr (Or.inr ⟨t,ht,(sp t).hv.1⟩)),H.port_not_center (sp t).hv⟩
  have ay : ¬ G.adj N.a N.y := fun h => N.ab (N.df_edge N.pa N.py h).1
  have av : ∀ t ∈ T, ¬ G.adj N.a (sp t).v := by
    intro t ht ha
    exact (sp t).uv ((H.cross_unique (sp t).hd.symm N.pa (sp t).hu (sp t).au N.pa (sp t).hv ha).2)
  have yv : ∀ t ∈ T, ¬ G.adj N.y (sp t).v := by
    intro t ht ha
    exact ((tgood t).mp ht).2 ((H.cross_unique (sp t).hf.symm ((tgood t).mp ht).1 (sp t).hv (tv t ht) N.py (sp t).hv ha).1)
  have pi : G.Indep P := by
    intro u hu v hv hadj
    rcases (pmem u).mp hu with rfl|rfl|⟨s,hs,rfl⟩ <;>
      rcases (pmem v).mp hv with rfl|rfl|⟨t,ht,rfl⟩
    · exact G.loopless _ hadj
    · exact ay hadj
    · exact av t ht hadj
    · exact ay (G.symm hadj)
    · exact G.loopless _ hadj
    · exact yv t ht hadj
    · exact av s hs (G.symm hadj)
    · exact yv s hs (G.symm hadj)
    · by_cases h : s = t
      · subst t
        exact G.loopless _ hadj
      · exact N.spoke_indep (sp s) (sp t) (fun h' => h (cinj s hs t ht h')) hadj
  have pa : N.a ∈ P := (pmem _).mpr (Or.inl rfl)
  have py : N.y ∈ P := (pmem _).mpr (Or.inr (Or.inl rfl))
  have pv : ∀ t ∈ T, (sp t).v ∈ P := fun t ht => (pmem _).mpr (Or.inr (Or.inr ⟨t,ht,rfl⟩))
  -- Explicit closed-neighborhood cover by the rotated set.
  have groups : ∀ z, H.center z ∈ R →
      (z = N.y ∨ z = N.f ∨ z = N.b) ∨ G.Close N.a z ∨ ∃ t ∈ T, G.Close (sp t).v z := by
    intro z hz
    rcases (rmem _).mp hz with hc|hc|⟨t,ht,hc⟩
    · rcases H.center_or_port z with h|h
      · exact Or.inr (Or.inl (Or.inr (h.trans hc ▸ G.symm (H.port_adj N.pa))))
      · have hp : H.Port N.d z := hc ▸ h
        rcases H.pair_ports N.pa N.pb N.ab hd z hp with rfl|rfl
        · exact Or.inr (Or.inl (Or.inl rfl))
        · exact Or.inl (Or.inr (Or.inr rfl))
    · rcases H.center_or_port z with h|h
      · exact Or.inl (Or.inr (Or.inl (h.trans hc)))
      · have hp : H.Port N.f z := hc ▸ h
        by_cases hy : z = N.y
        · exact Or.inl (Or.inl hy)
        · have hz' := (tgood z).mpr ⟨hp,hy⟩
          exact Or.inr (Or.inr ⟨z,hz',Or.inr (G.symm (tv z hz'))⟩)
    · rcases H.center_or_port z with h|h
      · exact Or.inr (Or.inr ⟨t,ht,Or.inr (h.trans hc ▸ G.symm (H.port_adj (sp t).hv))⟩)
      · have hp : H.Port (sp t).h z := hc ▸ h
        rcases H.pair_ports (sp t).hu (sp t).hv (sp t).uv (sp t).deg z hp with rfl|rfl
        · exact Or.inr (Or.inl (Or.inr (sp t).au))
        · exact Or.inr (Or.inr ⟨t,ht,Or.inl rfl⟩)
  have dom : G.Dom (H.Replace R P) := by
    apply H.replacement_dom
    intro z hz
    rcases groups z hz with (rfl|rfl|rfl)|h|⟨t,ht,h⟩
    · exact ⟨N.y,py,Or.inl rfl⟩
    · exact ⟨N.y,py,Or.inr (G.symm (H.port_adj N.py))⟩
    · exact ⟨N.y,py,Or.inr (G.symm N.byEdge)⟩
    · exact ⟨N.a,pa,h⟩
    · exact ⟨(sp t).v,pv t ht,h⟩
  have hlen := H.replacement_length (P := P) rnd rs
  have hrp : R.length = P.length := by simp [R,P]
  have hsize : (H.Replace R P).length = H.D.length := by omega
  have eff := H.equalEff _ (H.replacement_nodup hfrom pnd) (H.replacement_indep hfrom pi) dom hsize
  apply deg2_from_neighbors (G.symm (H.port_adj N.py)) (G.symm N.byEdge) (H.port_ne_center N.pb N.hf).symm
  intro z hz
  have hzc : G.Close N.y z := Or.inr hz
  have hzr := H.efficient_no_outside hfrom eff py hzc
  have hy' : N.y ∈ H.Replace R P := H.mem_replace.mpr (Or.inr py)
  rcases groups z hzr with (h|h|h)|h|⟨t,ht,h⟩
  · exact False.elim (G.loopless _ (h ▸ hz))
  · exact Or.inl h
  · exact Or.inr h
  · exact False.elim (H.port_neq N.pa N.py N.df (efficient_unique eff (H.mem_replace.mpr (Or.inr pa)) hy' h hzc))
  · exact False.elim (H.port_neq (sp t).hv N.py (sp t).hf
      (efficient_unique eff (H.mem_replace.mpr (Or.inr (pv t ht))) hy' h hzc))

/-- The extra port t now has degree two. Swapping the roles of the first
and second degree-two centers demands a different spoke to that same
port. Uniqueness forces its other endpoint into a triangle. -/
theorem no_two_deg2 (hconn : G.Connected) (h8 : G.Has8)
    (hd : G.Deg2 N.d) (he : G.Deg2 N.e) : False := by
  have hf : ¬ G.Deg2 N.f := fun h => H.no_three_deg2 hconn h8 N hd he h
  obtain ⟨t,ht,htq,hty⟩ := H.extra_port (q := N.q) (y := N.y) N.hf hf
  obtain ⟨B⟩ := N.bridgeA_of_two_deg2 hconn h8 hd he ht htq hty
  have htd : G.Deg2 t := (N.bridgeNineA ht hty B).high_third_deg_y hconn h8 B.deg hd
  obtain ⟨C⟩ := N.flip.bridgeA_of_two_deg2 hconn h8 he hd ht hty htq
  have hv : C.v = B.v := by
    rcases neighbors_of_deg2 htd (G.symm (H.port_adj ht)) B.rv
      (H.port_ne_center B.hv N.hf).symm C.v C.rv with h|h
    · exact False.elim (H.port_ne_center C.hv N.hf h)
    · exact h
  have hh : C.h = B.h := C.hv.1.symm.trans (hv.symm ▸ B.hv.1)
  have hu : C.u = B.u := by
    rcases H.pair_ports B.hu B.hv B.uv B.deg C.u (hh ▸ C.hu) with h|h
    · exact h
    · exact False.elim (C.uv (h.trans hv.symm))
  have hxu : G.adj N.x B.u := hu ▸ C.lu
  have hax : N.a ≠ N.x := H.port_neq N.pa N.px N.de
  have hau : N.a ≠ B.u := H.port_neq N.pa B.hu (fun h => B.hout (by simp [centers,h]))
  have hxu' : N.x ≠ B.u := H.port_neq N.px B.hu (fun h => B.hout (by simp [centers,h]))
  have hc : G.Cycle N.a [N.x,B.u] := by
    refine ⟨by simp [List.nodup_cons,hax,hau,hxu'],by simp,?_⟩
    simp [ClosedWalk,N.ax,hxu,G.symm B.lu]
  have h := H.girth _ _ hc
  simp at h

end Nine

/-- Core theorem: the source's efficient-set lemmas imply the desired
contradiction for a connected graph of girth exactly eight. -/
theorem no_girth_eight (H : Context G) (hconn : G.Connected) (h8 : G.Has8) : False := by
  obtain ⟨N,hd,he⟩ := H.nine_two_deg2
  exact N.no_two_deg2 hconn h8 hd he

end Context

/-- The explicit interface for the three source lemmas. Every structural
claim after these imported mathematical results is proved in this file. -/
theorem conjecture_5_5_from_source (G : Graph V) (m : Nat)
    (hw : G.WellVe m) (hmin : G.MinDeg2) (hg : G.Girth8)
    (hconn : G.Connected) (h8 : G.Has8)
    (hdomExists : ∃ D : List V, D.Nodup ∧ G.Indep D ∧ G.Dom D ∧ D.length = m)
    (hequal : ∀ S : List V, S.Nodup → G.Indep S → G.Dom S → S.length = m → G.Efficient S)
    (hdeg2 : ∀ D : List V, D.Nodup → G.Efficient D → ∃ d ∈ D, G.Deg2 d) : False := by
  obtain ⟨D,hn,hi,hdom,hlen⟩ := hdomExists
  have eff := hequal D hn hi hdom hlen
  let center : V → V := fun v => Classical.choose (eff v)
  have spec : ∀ v, center v ∈ D ∧ G.Close (center v) v ∧
      ∀ t ∈ D, G.Close t v → t = center v := fun v => Classical.choose_spec (eff v)
  let H : Context G := {
    D := D, nodup := hn, center := center,
    center_mem := fun v => (spec v).1,
    center_close := fun v => (spec v).2.1,
    center_unique := fun d hd v hc => (spec v).2.2 d hd hc,
    well := hlen.symm ▸ hw,
    equalEff := fun S hs hi' hd hl => hequal S hs hi' hd (hl.trans hlen),
    minDeg := hmin, girth := hg, degreeTwo := hdeg2 D hn eff }
  exact H.no_girth_eight hconn h8

/-- Literal well-ve-covered hypothesis and the three source theorems,
with the first theorem stated in its minimal-set form. -/
theorem conjecture_5_5_minimal (G : Graph V) (m : Nat)
    (hw : G.WellVeMinimal m) (hmin : G.MinDeg2) (hg : G.Girth8)
    (hconn : G.Connected) (h8 : G.Has8)
    (hdomExists : ∃ D : List V, D.Nodup ∧ G.Indep D ∧ G.MinimalVe D ∧ G.Dom D)
    (hequal : ∀ S : List V, S.Nodup → G.Indep S → G.Dom S → S.length = m → G.Efficient S)
    (hdeg2 : ∀ D : List V, D.Nodup → G.Efficient D → ∃ d ∈ D, G.Deg2 d) : False := by
  apply conjecture_5_5_from_source G m ((G.wellVe_iff_minimal m).mpr hw) hmin hg hconn h8 ?_ hequal hdeg2
  obtain ⟨D,hn,hi,hm,hd⟩ := hdomExists
  exact ⟨D,hn,hi,hd,hw D hn hi hm⟩

#print axioms Graph.private_iff_minimal
#print axioms conjecture_5_5_minimal

#print axioms Context.no_girth_eight
#print axioms conjecture_5_5_from_source

end
end WellVeGirth
