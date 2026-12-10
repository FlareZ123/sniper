import ST27Core106

namespace ST27Transfer106
open ST27Core106

/-- The same single-guard game on an arbitrary orientation of K_27. -/
def GameWin (edge : Nat → Nat → Bool) : Nat → List Nat → Prop
  | 0, _ => True
  | h+1, C => ∀ u, u < 27 → u ∉ C →
      ∃ v, v ∈ C ∧ edge v u = true ∧ GameWin edge h (move C v u)

/-- Exact stable-family formulation, with any guard count. -/
def GameEternal (edge : Nat → Nat → Bool) (C : List Nat) : Prop :=
  ∃ S : List Nat → Prop, S C ∧ (∀ D, S D → D.Nodup ∧ within D) ∧
  (∀ D, S D → ∀ u, u < 27 → u ∉ D →
    ∃ v, v ∈ D ∧ edge v u = true ∧ S (move D v u))

theorem game_survives (edge : Nat → Nat → Bool) (h : Nat) (C : List Nat)
    (he : GameEternal edge C) : GameWin edge h C := by
  obtain ⟨S,hs,hvalid,hclosed⟩ := he
  induction h generalizing C with
  | zero => trivial
  | succ h ih =>
    intro u hu hfree
    obtain ⟨v,hv,ha,hnext⟩ := hclosed C hs u hu hfree
    exact ⟨v,hv,ha,ih _ hnext⟩

theorem game_mono (edge : Nat → Nat → Bool) (h : Nat) (C : List Nat)
    (hw : GameWin edge (h+1) C) : GameWin edge h C := by
  induction h generalizing C with
  | zero => trivial
  | succ h ih =>
    intro u hu hf
    obtain ⟨v,hv,ha,hnext⟩ := hw u hu hf
    exact ⟨v,hv,ha,ih _ hnext⟩

theorem game_arc (h : Nat) (C : List Nat) : GameWin arc h C ↔ Win h C := by
  induction h generalizing C with
  | zero => rfl
  | succ h ih =>
    simp only [GameWin,Win,ih]

/-- With protected guards P, attack the vertices of T in reverse topological
    order. Previously protected vertices cannot answer any later attack. -/
theorem force_cover (edge : Nat → Nat → Bool) (T P C : List Nat)
    (ht : within T) (htrans : T.Pairwise (fun x y => edge x y = false))
    (hprot : ∀ x ∈ P, x ∈ C)
    (hcross : ∀ x ∈ P, ∀ y ∈ T, edge x y = false)
    (hw : GameWin edge T.length C) :
    ∃ D : List Nat, D.length = C.length ∧ (∀ x ∈ P, x ∈ D) ∧ (∀ x ∈ T, x ∈ D) := by
  induction T generalizing P C with
  | nil => exact ⟨C,rfl,hprot,by simp⟩
  | cons u T ih =>
    have hp := List.pairwise_cons.mp htrans
    have ht' : within T := by intro x hx; exact ht x (by simp [hx])
    have hc' : ∀ x ∈ u::P, ∀ y ∈ T, edge x y = false := by
      intro x hx y hy
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hp.1 y hy
      · exact hcross x hx y (by simp [hy])
    by_cases hocc : u ∈ C
    · have hprot' : ∀ x ∈ u::P, x ∈ C := by
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hocc
        · exact hprot x hx
      obtain ⟨D,hd,hpD,htD⟩ := ih (u::P) C ht' hp.2 hprot' hc' (game_mono edge T.length C hw)
      refine ⟨D,hd,?_,?_⟩
      · intro x hx; exact hpD x (by simp [hx])
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hpD x (by simp)
        · exact htD x hx
    · obtain ⟨v,hv,ha,hnext⟩ := hw u (ht u (by simp)) hocc
      have hprot' : ∀ x ∈ u::P, x ∈ move C v u := by
        intro x hx
        apply (move_mem C v u x hv).mpr
        rcases List.mem_cons.mp hx with rfl | hx
        · exact Or.inl rfl
        · apply Or.inr
          refine ⟨?_,hprot x hx⟩
          intro h
          subst x
          have hh := hcross v hx u (by simp)
          rw [ha] at hh
          contradiction
      obtain ⟨D,hd,hpD,htD⟩ := ih (u::P) (move C v u) ht' hp.2 hprot' hc' hnext
      refine ⟨D,by simpa [move] using hd,?_,?_⟩
      · intro x hx; exact hpD x (by simp [hx])
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hpD x (by simp)
        · exact htD x hx

/-- The usual acyclic-set lower bound for single-guard eternal domination,
    checked directly at the level of finite horizons and guard sets. -/
theorem transitive_lower (edge : Nat → Nat → Bool) (T C : List Nat)
    (ht : within T) (hn : T.Nodup)
    (htrans : T.Pairwise (fun x y => edge x y = false))
    (hw : GameWin edge T.length C) : T.length ≤ C.length := by
  obtain ⟨D,hd,_,hD⟩ := force_cover edge T [] C ht htrans (by simp) (by simp) hw
  rw [← hd]
  exact hn.length_le_of_subset hD

/-- Tournament orientations on the literal 27 vertices. -/
def Tournament (edge : Nat → Nat → Bool) : Prop :=
  (∀ x, x < 27 → edge x x = false) ∧
  (∀ x y, x < 27 → y < 27 → x ≠ y → edge x y ≠ edge y x)

def Transitive (edge : Nat → Nat → Bool) (k : Nat) : Prop :=
  ∃ T : List Nat, T.length = k ∧ T.Nodup ∧ within T ∧ T.Pairwise (fun x y => edge x y = true)

theorem reverse_nonarc (edge : Nat → Nat → Bool) (htour : Tournament edge)
    (T : List Nat) (_hn : T.Nodup) (ht : within T)
    (htrans : T.Pairwise (fun x y => edge x y = true)) :
    T.reverse.Pairwise (fun x y => edge x y = false) := by
  rw [List.pairwise_reverse]
  apply htrans.imp_of_mem
  intro x y hx hy ha
  have hne : x ≠ y := by
    intro h; subst y
    have hb := htour.1 x (ht x hx)
    rw [ha] at hb; contradiction
  have hh := htour.2 x y (ht x hx) (ht y hy) hne
  rw [ha] at hh
  cases h : edge y x <;> simp_all

theorem transitive_eternal_lower (edge : Nat → Nat → Bool) (htour : Tournament edge)
    (k : Nat) (T : Transitive edge k) (C : List Nat) (he : GameEternal edge C) :
    k ≤ C.length := by
  obtain ⟨L,hlen,hn,ht,htrans⟩ := T
  have hr := reverse_nonarc edge htour L hn ht htrans
  have hwithin : within L.reverse := by intro x hx; exact ht x (by simpa using hx)
  have h := transitive_lower edge L.reverse C hwithin (by rw [List.nodup_iff_pairwise_ne, List.pairwise_reverse]; exact (List.nodup_iff_pairwise_ne.mp hn).imp (fun h => Ne.symm h)) hr
    (game_survives edge L.reverse.length C he)
  simpa [hlen] using h

/-- A bijection onto the concrete quadratic-residue tournament. -/
structure IsoToST27 (edge : Nat → Nat → Bool) (f : Nat → Nat) : Prop where
  within : ∀ x, x < 27 → f x < 27
  inj : ∀ x y, x < 27 → y < 27 → f x = f y → x = y
  onto : ∀ y, y < 27 → ∃ x, x < 27 ∧ f x = y
  arcs : ∀ x y, x < 27 → y < 27 → arc (f x) (f y) = edge x y

theorem iso_map_within (C : List Nat) (f : Nat → Nat) (hC : within C) {edge}
    (hf : IsoToST27 edge f) : within (C.map f) := by
  intro x hx
  obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
  rw [← he]; exact hf.within y (hC y hy)

theorem iso_map_nodup (C : List Nat) (f : Nat → Nat) (hC : within C) (hn : C.Nodup)
    {edge} (hf : IsoToST27 edge f) : (C.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply (List.nodup_iff_pairwise_ne.mp hn).imp_of_mem
  intro x y hx hy hne he
  exact hne (hf.inj x y (hC x hx) (hC y hy) he)

theorem iso_map_move (C : List Nat) (f : Nat → Nat) (v u : Nat) {edge}
    (hf : IsoToST27 edge f) (hC : within C) (hv : v < 27) :
    (move C v u).map f = move (C.map f) (f v) (f u) := by
  induction C with
  | nil => rfl
  | cons x C ih =>
    have hx := hC x (by simp)
    have ht : within C := by intro a ha; exact hC a (by simp [ha])
    simp only [move,List.map_cons]
    have htail := ih ht
    simp only [move] at htail
    rw [htail]
    by_cases he : x = v
    · simp [he]
    · have hfe : f x ≠ f v := fun h => he (hf.inj x v hx hv h)
      simp [he,hfe]

theorem iso_game (edge : Nat → Nat → Bool) (f : Nat → Nat) (hf : IsoToST27 edge f)
    (h : Nat) (C : List Nat) (hC : within C) (hw : GameWin edge h C) : Win h (C.map f) := by
  induction h generalizing C with
  | zero => trivial
  | succ h ih =>
    intro y hy hfree
    obtain ⟨u,hu,hey⟩ := hf.onto y hy
    have hfreeC : u ∉ C := fun hm => hfree (List.mem_map.mpr ⟨u,hm,hey⟩)
    obtain ⟨v,hv,hav,hwin⟩ := hw u hu hfreeC
    have hvr := hC v hv
    refine ⟨f v,List.mem_map.mpr ⟨v,hv,rfl⟩,?_ ,?_⟩
    · rw [← hey,hf.arcs _ _ hvr hu,hav]
    · have hh := ih (move C v u) (move_within C v u hC hu) hwin
      rw [iso_map_move C f v u hf hC hvr,hey] at hh
      exact hh

theorem arc_tournament : Tournament arc := by
  constructor
  · intro x hx
    have h := List.all_eq_true.mp (List.all_eq_true.mp tournament_cert x (List.mem_range.mpr hx)) x (List.mem_range.mpr hx)
    simpa using h
  · intro x y hx hy hne
    have h := List.all_eq_true.mp (List.all_eq_true.mp tournament_cert x (List.mem_range.mpr hx)) y (List.mem_range.mpr hy)
    simpa [hne] using h

theorem arc_noTT6 : ¬ Transitive arc 6 := by
  rintro ⟨T,hl,_,hw,ht⟩
  exact st27_no_transitive_six T hl hw ht

theorem arc_hasTT5 : Transitive arc 5 := by
  refine ⟨[0,1,3,4,16],rfl,by decide,?_,st27_transitive_five⟩
  intro x hx; simp at hx; omega

/-- The external uniqueness statement of Sanchez-Flores (1994), in exactly
    the form used by the deduction: every TT6-free tournament of order 27
    is isomorphic to this quadratic-residue tournament. It is an explicit
    hypothesis, NOT a new Lean axiom or an unproved assertion of our checker. -/
def Uniqueness27 : Prop := ∀ edge : Nat → Nat → Bool, Tournament edge →
  ¬ Transitive edge 6 → ∃ f : Nat → Nat, IsoToST27 edge f

/-- Exact original separation. There is an orientation without a transitive
    six-set, while no orientation admits an eternal strategy with at most five
    guards. Thus e(K_27)>a(K_27). Only the published classification is taken
    as an external hypothesis. -/
theorem complete_graph_separation (hclass : Uniqueness27) :
    (∃ edge : Nat → Nat → Bool, Tournament edge ∧ ¬ Transitive edge 6) ∧
    (∀ edge : Nat → Nat → Bool, Tournament edge → ∀ C : List Nat, C.length ≤ 5 → ¬ GameEternal edge C) := by
  refine ⟨⟨arc,arc_tournament,arc_noTT6⟩,?_⟩
  intro edge ht C hlen he
  by_cases h6 : Transitive edge 6
  · have hh := transitive_eternal_lower edge ht 6 h6 C he
    omega
  · obtain ⟨f,hf⟩ := hclass edge ht h6
    obtain ⟨S,hs,hvalid,hclosed⟩ := he
    obtain ⟨hn,hC⟩ := hvalid C hs
    have he' : GameEternal edge C := ⟨S,hs,hvalid,hclosed⟩
    have hw5 := iso_game edge f hf 5 C hC (game_survives edge 5 C he')
    have hw5' := (game_arc 5 (C.map f)).mpr hw5
    obtain ⟨L,hl,hnL,htL,htrL⟩ := arc_hasTT5
    have hrev := reverse_nonarc arc arc_tournament L hnL htL htrL
    have hwithin : within L.reverse := by intro x hx; exact htL x (by simpa using hx)
    have hnodup : L.reverse.Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_reverse]
      exact (List.nodup_iff_pairwise_ne.mp hnL).imp (fun h => Ne.symm h)
    have hlength : L.reverse.length = 5 := by simpa using hl
    have hlow := transitive_lower arc L.reverse (C.map f) hwithin hnodup hrev
      (by rw [hlength]; exact hw5')
    simp [hlength] at hlow
    have heq : C.length = 5 := by omega
    have hmap := iso_game edge f hf 3 C hC (game_survives edge 3 C he')
    exact st27_five_guards_lose (C.map f)
      ⟨by simpa using heq,iso_map_nodup C f hC hn hf,iso_map_within C f hC hf⟩ hmap

#print axioms force_cover
#print axioms transitive_eternal_lower
#print axioms complete_graph_separation

end ST27Transfer106
