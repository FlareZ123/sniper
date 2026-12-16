import Std
set_option linter.unusedSectionVars false

/-! Independent review of the regular-medico cube theorem.
Natural graph distance is represented explicitly; finite lists enumerate vertices.
No Mathlib, native_decide, or unproved axioms. -/
namespace Medico41

abbrev Median {V : Type} (d : V → V → Nat) (o x y m : V) : Prop :=
  d o m + d m x = d o x ∧ d o m + d m y = d o y ∧
  d x m + d m y = d x y

structure RootMetric (V : Type) where
  d : V → V → Nat
  o : V
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  step : ∀ x, 0 < d o x → ∃ u, d u x = 1 ∧ d o u + 1 = d o x
  medico : ∀ x y, ∃ m, Median d o x y m ∧ ∀ z, Median d o x y z → z = m

namespace RootMetric
variable {V : Type} (G : RootMetric V)

def h (x : V) : Nat := G.d G.o x

def Lower (u v : V) : Prop := G.d u v = 1 ∧ G.h u + 1 = G.h v

instance (u v : V) : Decidable (G.Lower u v) := by
  unfold Lower h
  infer_instance

theorem unique_median {x y u v : V}
    (hu : Median G.d G.o x y u) (hv : Median G.d G.o x y v) : u = v := by
  obtain ⟨m, _, hm⟩ := G.medico x y
  exact (hm u hu).trans (hm v hv).symm

theorem edge_levels {x y : V} (he : G.d x y = 1) :
    G.Lower x y ∨ G.Lower y x := by
  obtain ⟨m, hm, _⟩ := G.medico x y
  rcases hm with ⟨h1,h2,h3⟩
  have hz : G.d x m = 0 ∨ G.d m y = 0 := by omega
  rcases hz with hz | hz
  · have e := G.zero x m hz
    subst m
    left
    exact ⟨he, by unfold h; omega⟩
  · have e := G.zero m y hz
    subst m
    right
    have hs := G.symm y x
    exact ⟨by omega, by unfold h; omega⟩

theorem distance_two {x y z : V} (hne : x ≠ y) (hh : G.h x = G.h y)
    (hx : G.d x z = 1) (hy : G.d y z = 1) : G.d x y = 2 := by
  have htri := G.tri x z y
  have hsym := G.symm z y
  have hn0 : G.d x y ≠ 0 := fun h0 => hne (G.zero x y h0)
  have hn1 : G.d x y ≠ 1 := by
    intro h1
    rcases G.edge_levels h1 with h | h <;> unfold Lower at h <;> omega
  omega

theorem common_lower {x y z : V} (hne : x ≠ y) (hh : G.h x = G.h y)
    (hx : G.d x z = 1) (hy : G.d y z = 1) :
    ∃ u, G.Lower u x ∧ G.Lower u y ∧
      ∀ v, G.Lower v x → G.Lower v y → v = u := by
  have hd := G.distance_two hne hh hx hy
  obtain ⟨u, hu, huniq⟩ := G.medico x y
  rcases hu with ⟨h1,h2,h3⟩
  have hs := G.symm x u
  unfold h at hh
  have hu1 : G.Lower u x := by unfold Lower h; omega
  have hu2 : G.Lower u y := by unfold Lower h; omega
  refine ⟨u,hu1,hu2,?_⟩
  intro v hvx hvy
  apply huniq
  unfold Lower h at hvx hvy
  have hsym := G.symm x v
  exact ⟨by omega, by omega, by omega⟩

theorem common_lower_unique {x y u v : V} (hne : x ≠ y)
    (hux : G.Lower u x) (huy : G.Lower u y)
    (hvx : G.Lower v x) (hvy : G.Lower v y) : u = v := by
  have hheight : G.h x = G.h y := by unfold Lower at hux huy; omega
  have h1 : G.d x u = 1 := by have hs := G.symm x u; exact hs.trans hux.1
  have h2 : G.d y u = 1 := by have hs := G.symm y u; exact hs.trans huy.1
  obtain ⟨a, _, _, ha⟩ := G.common_lower hne hheight h1 h2
  exact (ha u hux huy).trans (ha v hvx hvy).symm

theorem common_upper_unique {x y u v : V} (hne : x ≠ y)
    (hxu : G.Lower x u) (hyu : G.Lower y u)
    (hxv : G.Lower x v) (hyv : G.Lower y v) : u = v := by
  classical
  by_cases e : u = v
  · exact e
  · exact False.elim (hne (G.common_lower_unique e hxu hxv hyu hyv))

theorem two_paths_force_edge {a c b w u v : V}
    (hne : u ≠ v) (haw : G.Lower a w) (hcw : G.Lower c w)
    (hua : G.Lower u a) (hub : G.Lower u b)
    (hvc : G.Lower v c) (hvb : G.Lower v b) : G.Lower b w := by
  have hbu := G.symm b u
  have hbv := G.symm b v
  have ht1 := G.tri b u a
  have ht2 := G.tri b a w
  have ht3 := G.tri b v c
  have ht4 := G.tri b c w
  have htw := G.tri u a w
  have hvw := G.tri v c w
  have htw' := G.tri G.o u w
  have hvw' := G.tri G.o v w
  have heightbw : G.h b + 1 = G.h w := by unfold Lower at haw hua hub; omega
  have hdistle : G.d b w ≤ 3 := by unfold Lower at haw hua hub; omega
  obtain ⟨m, hm, _⟩ := G.medico b w
  have hbms := G.symm b m
  rcases hm with ⟨hm1, hm2, hm3⟩
  unfold h at heightbw
  have honeor3 : G.d b w = 1 ∨ G.d b w = 3 := by omega
  rcases honeor3 with h1 | h3
  · exact ⟨h1,heightbw⟩
  · unfold Lower h at haw hcw hua hub hvc hvb
    have hu : Median G.d G.o b w u := by
      refine ⟨by omega,by omega,by omega⟩
    have hv : Median G.d G.o b w v := by
      refine ⟨by omega,by omega,by omega⟩
    exact False.elim (hne (G.unique_median hu hv))

end RootMetric

/-! Generic finite enumeration lemmas. -/
theorem map_nodup_of_injOn {A B : Type} (f : A → B) (l : List A)
    (hn : l.Nodup) (hi : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨b,hb,he⟩ := List.mem_map.mp h
      have e := hi b (List.mem_cons.mpr (Or.inr hb)) a (List.mem_cons.mpr (Or.inl rfl)) he
      exact hn.1 (e ▸ hb)
    · apply ih hn.2
      intro x hx y hy he
      exact hi x (List.mem_cons.mpr (Or.inr hx)) y (List.mem_cons.mpr (Or.inr hy)) he

theorem list_injection_le {A B : Type} (f : A → B) (l : List A) (s : List B)
    (hn : l.Nodup) (hi : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y)
    (hs : ∀ x ∈ l, f x ∈ s) : l.length ≤ s.length := by
  have hsub : l.map f ⊆ s := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact hs x hx
  have hh := (map_nodup_of_injOn f l hn hi).length_le_of_subset hsub
  simpa using hh

def choices {A B : Type} (l : List A) (s : A → List B) : List (A × B) :=
  l.flatMap (fun x => (s x).map (fun y => (x,y)))

theorem mem_choices {A B : Type} (l : List A) (s : A → List B) (x : A) (y : B) :
    (x,y) ∈ choices l s ↔ x ∈ l ∧ y ∈ s x := by
  simp [choices, List.mem_flatMap, List.mem_map]

theorem choices_nodup {A B : Type} (l : List A) (s : A → List B)
    (hn : l.Nodup) (hs : ∀ x ∈ l, (s x).Nodup) : (choices l s).Nodup := by
  induction l with
  | nil => simp [choices]
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    simp only [choices,List.flatMap_cons]
    rw [List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · apply map_nodup_of_injOn _ _ (hs a (by simp))
      intro x _ y _ he
      exact congrArg Prod.snd he
    · exact ih hn.2 (fun x hx => hs x (by simp [hx]))
    · intro x hx y hy he
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
      subst y
      exact hn.1 ((mem_choices l s a b).mp hy).1

theorem choices_length {A B : Type} (l : List A) (s : A → List B) :
    (choices l s).length = (l.map (fun x => (s x).length)).sum := by
  simp [choices,List.length_flatMap]


structure Enumerated (V : Type) where
  vertices : List V
  nodup : vertices.Nodup
  complete : ∀ v, v ∈ vertices

namespace RootMetric
variable {V : Type} [DecidableEq V] (G : RootMetric V) (E : Enumerated V)

def down (v : V) : List V := E.vertices.filter (fun u => decide (G.Lower u v))
def up (v : V) : List V := E.vertices.filter (fun w => decide (G.Lower v w))
def p (v : V) : Nat := (G.down E v).length
def q (v : V) : Nat := (G.up E v).length

theorem mem_down {u v : V} : u ∈ G.down E v ↔ G.Lower u v := by
  simp [down, E.complete u]
theorem mem_up {u v : V} : v ∈ G.up E u ↔ G.Lower u v := by
  simp [up, E.complete v]
theorem down_nodup (v : V) : (G.down E v).Nodup :=
  E.nodup.sublist List.filter_sublist
theorem up_nodup (v : V) : (G.up E v).Nodup :=
  E.nodup.sublist List.filter_sublist

theorem has_predecessor {v : V} (hv : 0 < G.h v) : ∃ u, u ∈ G.down E v := by
  obtain ⟨u,hu⟩ := G.step v hv
  exact ⟨u,(G.mem_down E).mpr hu⟩

theorem lower_exists_for_wedge {v w z : V} (hvw : G.Lower v w) (hzw : G.Lower z w) (hne : z ≠ v) :
    ∃ u, G.Lower u v ∧ G.Lower u z := by
  have hh : G.h v = G.h z := by unfold Lower at hvw hzw; omega
  obtain ⟨u,hu,hz,_⟩ := G.common_lower (Ne.symm hne) hh hvw.1 hzw.1
  exact ⟨u,hu,hz⟩

theorem wedge (v : V) :
    ((G.up E v).map (fun w => G.p E w - 1)).sum ≤
    ((G.down E v).map (fun u => G.q E u - 1)).sum := by
  classical
  let source := choices (G.up E v) (fun w => (G.down E w).erase v)
  let target := choices (G.down E v) (fun u => (G.up E u).erase v)
  have hsource : ∀ a ∈ source, ∃ u, G.Lower u v ∧ G.Lower u a.2 := by
    rintro ⟨w,z⟩ hm
    have h := (mem_choices _ _ w z).mp hm
    have h1 := (G.mem_up E).mp h.1
    have h2 := ((G.down_nodup E w).mem_erase_iff).mp h.2
    exact G.lower_exists_for_wedge h1 ((G.mem_down E).mp h2.2) h2.1
  let f : V × V → V × V := fun a =>
    if hh : ∃ u, G.Lower u v ∧ G.Lower u a.2 then (Classical.choose hh,a.2) else (G.o,a.2)
  have hf : ∀ a ∈ source, G.Lower (f a).1 v ∧ G.Lower (f a).1 a.2 := by
    intro a ha
    have hh := hsource a ha
    simp only [f, dite_eq_left hh]
    exact Classical.choose_spec hh
  have hfst : ∀ a, (f a).2 = a.2 := by
    intro a
    unfold f
    split <;> rfl
  have hmap : ∀ a ∈ source, f a ∈ target := by
    rintro ⟨w,z⟩ ha
    have h := (mem_choices _ _ w z).mp ha
    have hne := (((G.down_nodup E w).mem_erase_iff).mp h.2).1
    have hff := hf (w,z) ha
    have hsec : (f (w,z)).2 = z := hfst (w,z)
    have he : f (w,z) = ((f (w,z)).1,z) := Prod.ext rfl hsec
    rw [he]
    apply (mem_choices _ _ _ _).mpr
    exact ⟨(G.mem_down E).mpr hff.1, ((G.up_nodup E _).mem_erase_iff).mpr ⟨hne,(G.mem_up E).mpr hff.2⟩⟩
  have hinj : ∀ a ∈ source, ∀ b ∈ source, f a = f b → a = b := by
    rintro ⟨w,z⟩ ha ⟨w',z'⟩ hb he
    have hz : z = z' := (hfst (w,z)).symm.trans ((congrArg Prod.snd he).trans (hfst (w',z')))
    subst z'
    have ha1 := (mem_choices _ _ w z).mp ha
    have hb1 := (mem_choices _ _ w' z).mp hb
    have ha2 := ((G.down_nodup E w).mem_erase_iff).mp ha1.2
    have hb2 := ((G.down_nodup E w').mem_erase_iff).mp hb1.2
    have hw : w = w' := G.common_upper_unique (Ne.symm ha2.1)
      ((G.mem_up E).mp ha1.1) ((G.mem_down E).mp ha2.2)
      ((G.mem_up E).mp hb1.1) ((G.mem_down E).mp hb2.2)
    subst w'
    rfl
  have hnd : source.Nodup := choices_nodup _ _ (G.up_nodup E v) (fun w _ => (G.down_nodup E w).erase v)
  have hcount := list_injection_le f source target hnd hinj hmap
  unfold source target at hcount
  rw [choices_length,choices_length] at hcount
  have hmap1 : (G.up E v).map (fun w => ((G.down E w).erase v).length) =
      (G.up E v).map (fun w => G.p E w - 1) := by
    apply List.map_congr_left
    intro w hw
    exact List.length_erase_of_mem ((G.mem_down E).mpr ((G.mem_up E).mp hw))
  have hmap2 : (G.down E v).map (fun u => ((G.up E u).erase v).length) =
      (G.down E v).map (fun u => G.q E u - 1) := by
    apply List.map_congr_left
    intro u hu
    exact List.length_erase_of_mem ((G.mem_up E).mpr ((G.mem_down E).mp hu))
  rwa [hmap1,hmap2] at hcount

end RootMetric

theorem sum_lower {A : Type} (l : List A) (f : A → Nat) (c : Nat)
    (h : ∀ a ∈ l, c ≤ f a) : l.length * c ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons,List.map_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem sum_upper {A : Type} (l : List A) (f : A → Nat) (c : Nat)
    (h : ∀ a ∈ l, f a ≤ c) : (l.map f).sum ≤ l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons,List.map_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem sum_saturated {A : Type} (l : List A) (f : A → Nat) (c : Nat)
    (h : ∀ a ∈ l, c ≤ f a) (hs : (l.map f).sum ≤ l.length * c) :
    ∀ a ∈ l, f a = c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hh : ∀ b ∈ l, c ≤ f b := fun b hb => h b (by simp [hb])
    have hl := sum_lower l f c hh
    simp only [List.length_cons,List.map_cons,List.sum_cons,Nat.add_mul,Nat.one_mul] at hs
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · omega
    · exact ih hh (by omega) b hb

theorem length_pos_of_mem {A : Type} {l : List A} {a : A} (h : a ∈ l) : 0 < l.length := by
  apply List.length_pos_iff.mpr
  intro e
  subst l
  simp at h

theorem max_in_list {A : Type} (l : List A) (f : A → Nat) (hne : l ≠ []) :
    ∃ a ∈ l, ∀ b ∈ l, f b ≤ f a := by
  cases hmax : (l.map f).max? with
  | none =>
    have hn := List.max?_eq_none_iff.mp hmax
    have hl : l.length = 0 := by
      simpa only [List.length_map,List.length_nil] using congrArg List.length hn
    exact False.elim (hne (List.length_eq_zero_iff.mp hl))
  | some m =>
    have hm := List.max?_eq_some_iff.mp hmax
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hm.1
    refine ⟨a,ha,?_⟩
    intro b hb
    rw [he]
    exact hm.2 (f b) (List.mem_map.mpr ⟨b,hb,rfl⟩)

namespace RootMetric
variable {V : Type} [DecidableEq V] (G : RootMetric V) (E : Enumerated V)

def neighbors (v : V) : List V := E.vertices.filter (fun u => decide (G.d u v = 1))

theorem degrees_partition (v : V) :
    G.p E v + G.q E v = (G.neighbors E v).length := by
  have hh (l : List V) :
      (l.filter (fun u => decide (G.Lower u v))).length +
      (l.filter (fun u => decide (G.Lower v u))).length =
      (l.filter (fun u => decide (G.d u v = 1))).length := by
    induction l with
    | nil => simp
    | cons a l ih =>
      have hn : ¬ (G.Lower a v ∧ G.Lower v a) := by
        intro h
        rcases h with ⟨h1,h2⟩
        unfold Lower at h1 h2
        omega
      have he : G.d a v = 1 ↔ G.Lower a v ∨ G.Lower v a := by
        constructor
        · exact G.edge_levels
        · intro h
          rcases h with h | h
          · exact h.1
          · exact (G.symm a v).trans h.1
      by_cases h1 : G.Lower a v
      · have h2 : ¬ G.Lower v a := fun h => hn ⟨h1,h⟩
        have h3 := he.mpr (Or.inl h1)
        simp [h1,h2,h3] at *
        omega
      · by_cases h2 : G.Lower v a
        · have h3 := he.mpr (Or.inr h2)
          simp [h1,h2,h3] at *
          omega
        · have h3 : G.d a v ≠ 1 := fun h => (he.mp h).elim h1 h2
          simp [h1,h2,h3] at *
          exact ih
  exact hh E.vertices

def Regular (r : Nat) : Prop := ∀ v, (G.neighbors E v).length = r

theorem degree_sum {r : Nat} (hr : G.Regular E r) (v : V) : G.p E v + G.q E v = r :=
  (G.degrees_partition E v).trans (hr v)

theorem backward_lower_bound {r : Nat} (hr : G.Regular E r) (j : Nat) :
    ∀ v, j ≤ G.h v → j ≤ G.p E v := by
  induction j with
  | zero => intro v _; omega
  | succ j ih =>
    intro v hv
    by_cases hj : j = 0
    · obtain ⟨u,hu⟩ := G.has_predecessor E (by omega : 0 < G.h v)
      have hp := length_pos_of_mem hu
      unfold p
      omega
    · by_cases hp : j+1 ≤ G.p E v
      · exact hp
      · have hjpos : 0 < j := by omega
        let bad := E.vertices.filter (fun w => decide (j+1 ≤ G.h w ∧ G.p E w < j+1))
        have hbad : ∀ w, w ∈ bad ↔ j+1 ≤ G.h w ∧ G.p E w < j+1 := by
          intro w
          simp [bad,E.complete w]
        have hvbad : v ∈ bad := (hbad v).mpr ⟨hv,by omega⟩
        have hbadne : bad ≠ [] := List.length_pos_iff.mp (length_pos_of_mem hvbad)
        obtain ⟨x,hx,hmax⟩ := max_in_list bad G.h hbadne
        have hxcond := (hbad x).mp hx
        have hxge := ih x (by omega : j ≤ G.h x)
        have hpx : G.p E x = j := by omega
        have hdeg := G.degree_sum E hr x
        have hqx : G.q E x = r-j := by omega
        have hlow : ∀ u ∈ G.down E x, j ≤ G.p E u := by
          intro u hu
          have hh := (G.mem_down E).mp hu
          unfold Lower at hh
          exact ih u (by omega)
        have hupp : ∀ w ∈ G.up E x, j+1 ≤ G.p E w := by
          intro w hw
          have hh := (G.mem_up E).mp hw
          unfold Lower at hh
          by_cases hgood : j+1 ≤ G.p E w
          · exact hgood
          · have hwbad := (hbad w).mpr ⟨by omega,by omega⟩
            have hcontra := hmax w hwbad
            omega
        obtain ⟨u,hu⟩ := G.has_predecessor E (by omega : 0 < G.h x)
        have huup : x ∈ G.up E u := (G.mem_up E).mpr ((G.mem_down E).mp hu)
        have hqu : 0 < G.q E u := length_pos_of_mem huup
        have hdu := G.degree_sum E hr u
        have hpu := hlow u hu
        have hrj : 0 < r-j := by omega
        have hl := sum_lower (G.up E x) (fun w => G.p E w - 1) j
          (fun w hw => by have h := hupp w hw; omega)
        have hh := sum_upper (G.down E x) (fun u => G.q E u - 1) (r-j-1)
          (fun a ha => by have h1 := G.degree_sum E hr a; have h2 := hlow a ha; omega)
        have hw := G.wedge E x
        change G.q E x * j ≤ _ at hl
        change _ ≤ G.p E x * (r-j-1) at hh
        rw [hqx,Nat.mul_comm (r-j) j] at hl
        rw [hpx] at hh
        have hle : j * (r-j) ≤ j * (r-j-1) := Nat.le_trans hl (Nat.le_trans hw hh)
        have hlt : j * (r-j-1) < j * (r-j) := Nat.mul_lt_mul_of_pos_left (by omega) hjpos
        omega

theorem height_le_backward {r : Nat} (hr : G.Regular E r) (v : V) : G.h v ≤ G.p E v :=
  G.backward_lower_bound E hr (G.h v) v (by omega)

theorem exact_backward {r : Nat} (hr : G.Regular E r) (i : Nat) :
    ∀ v, G.h v = i → G.p E v = i := by
  induction i with
  | zero =>
    intro v hv
    have hn : G.down E v = [] := by
      apply List.eq_nil_iff_forall_not_mem.mpr
      intro u hu
      have h := (G.mem_down E).mp hu
      unfold Lower at h
      omega
    simp [p,hn]
  | succ i ih =>
    intro w hw
    obtain ⟨v,hv⟩ := G.has_predecessor E (by omega : 0 < G.h w)
    have hvw := (G.mem_down E).mp hv
    have hvh : G.h v = i := by unfold Lower at hvw; omega
    have hpv := ih v hvh
    have hqv : G.q E v = r-i := by have h := G.degree_sum E hr v; omega
    have hlo : ∀ a ∈ G.up E v, i ≤ G.p E a - 1 := by
      intro a ha
      have hh := (G.mem_up E).mp ha
      unfold Lower at hh
      have h := G.height_le_backward E hr a
      omega
    have hhi : ∀ a ∈ G.down E v, G.q E a - 1 ≤ r-i := by
      intro a ha
      have hh := (G.mem_down E).mp ha
      unfold Lower at hh
      have h := G.height_le_backward E hr a
      have hd := G.degree_sum E hr a
      omega
    have hs := sum_upper (G.down E v) (fun a => G.q E a - 1) (r-i) hhi
    change _ ≤ G.p E v * (r-i) at hs
    rw [hpv,Nat.mul_comm i (r-i),← hqv] at hs
    have hbound := Nat.le_trans (G.wedge E v) hs
    have hwup := (G.mem_up E).mpr hvw
    have hsat := sum_saturated (G.up E v) (fun a => G.p E a - 1) i hlo hbound w hwup
    have hwlo := G.height_le_backward E hr w
    omega

theorem degree_levels {r : Nat} (hr : G.Regular E r) (v : V) :
    G.p E v = G.h v ∧ G.q E v = r - G.h v ∧ G.h v ≤ r := by
  have h := G.exact_backward E hr (G.h v) v rfl
  have hd := G.degree_sum E hr v
  exact ⟨h,by omega,by omega⟩

end RootMetric

#print axioms RootMetric.edge_levels
#print axioms RootMetric.common_lower
#print axioms RootMetric.common_lower_unique
#print axioms RootMetric.common_upper_unique
#print axioms RootMetric.two_paths_force_edge
#print axioms list_injection_le
#print axioms choices_nodup
#print axioms RootMetric.wedge
#print axioms RootMetric.degrees_partition
#print axioms RootMetric.backward_lower_bound
#print axioms RootMetric.exact_backward
#print axioms RootMetric.degree_levels
end Medico41
