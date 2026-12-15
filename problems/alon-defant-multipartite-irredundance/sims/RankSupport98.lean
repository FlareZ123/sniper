import Std

namespace RankSupport98
abbrev Mask (d : Nat) := Fin d → Bool
abbrev Family (d : Nat) := Mask d → Prop

def Sub {d : Nat} (a b : Mask d) : Prop := ∀ i, a i = true → b i = true

def comp {d : Nat} (a : Mask d) : Mask d := fun i => !(a i)

def zero {d : Nat} : Mask d := fun _ => false

def singleton {d : Nat} (j : Fin d) : Mask d := fun i => decide (i = j)

def Down {d : Nat} (F : Family d) : Prop := ∀ a b, Sub a b → F b → F a

def Compatible {d : Nat} (F : Family d) : Prop :=
  ∀ a b, F a → F b → ∃ i, a i = false ∧ b i = false

def Extend {d : Nat} (F : Family d) (t : Mask d) : Family d :=
  fun a => F a ∨ Sub a t

theorem sub_refl {d : Nat} (a : Mask d) : Sub a a := fun _ h => h

theorem sub_trans {d : Nat} {a b c : Mask d} (hab : Sub a b) (hbc : Sub b c) : Sub a c :=
  fun i h => hbc i (hab i h)

theorem sub_false {d : Nat} {a b : Mask d} (hab : Sub a b) (i : Fin d)
    (hb : b i = false) : a i = false := by
  cases h : a i <;> simp_all [Sub]

theorem comp_comp {d : Nat} (a : Mask d) : comp (comp a) = a := by
  funext i
  simp [comp]

theorem sub_zero {d : Nat} (a : Mask d) : Sub zero a := by
  intro i h
  simp [zero] at h

theorem nonempty_zero {d : Nat} {F : Family d} (hd : Down F) (hn : ∃ a, F a) : F zero := by
  obtain ⟨a, ha⟩ := hn
  exact hd zero a (sub_zero a) ha

theorem no_complements {d : Nat} {F : Family d} (hc : Compatible F) (t : Mask d) :
    ¬ (F t ∧ F (comp t)) := by
  intro h
  obtain ⟨i, hi, hj⟩ := hc t (comp t) h.1 h.2
  simp [comp, hi] at hj

-- Adding all subsets of a missing support preserves downward closure.
theorem extend_down {d : Nat} {F : Family d} (hd : Down F) (t : Mask d) : Down (Extend F t) := by
  intro a b hab hb
  rcases hb with hf | hsub
  · exact Or.inl (hd a b hab hf)
  · exact Or.inr (sub_trans hab hsub)

-- If t is proper and its complement is missing, the extension preserves
-- the original no-full-union condition. No rank or counting premise is used.
theorem extend_compatible {d : Nat} {F : Family d} {t : Mask d}
    (hd : Down F) (hc : Compatible F) (hproper : ∃ i, t i = false)
    (hmissing : ¬ F (comp t)) : Compatible (Extend F t) := by
  classical
  have cross : ∀ a b, F a → Sub b t → ∃ i, a i = false ∧ b i = false := by
    intro a b ha hb
    apply Classical.byContradiction
    intro hn
    have hs : Sub (comp t) a := by
      intro i hi
      have ht : t i = false := by simpa [comp] using hi
      have hbi := sub_false hb i ht
      cases hai : a i
      · exact False.elim (hn ⟨i, hai, hbi⟩)
      · rfl
    exact hmissing (hd (comp t) a hs ha)
  intro a b ha hb
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact hc a b ha hb
  · exact cross a b ha hb
  · obtain ⟨i, hi, hj⟩ := cross b a hb ha
    exact ⟨i, hj, hi⟩
  · obtain ⟨i, hi⟩ := hproper
    exact ⟨i, sub_false ha i hi, sub_false hb i hi⟩

theorem proper_of_missing_complement {d : Nat} {F : Family d} {t : Mask d}
    (hd : Down F) (hn : ∃ a, F a) (hm : ¬ F (comp t)) : ∃ i, t i = false := by
  classical
  apply Classical.byContradiction
  intro h
  have hz : comp t = zero := by
    funext i
    have hi : t i = true := by
      cases hti : t i
      · exact False.elim (h ⟨i, hti⟩)
      · rfl
    simp [comp, zero, hi]
  exact hm (hz ▸ nonempty_zero hd hn)

-- One complement per pair in any maximal family (maximality expressed by
-- forbidding every strict downward-compatible extension).
theorem maximal_complement {d : Nat} {F : Family d}
    (hd : Down F) (hc : Compatible F) (hn : ∃ a, F a)
    (hmax : ∀ G : Family d, Down G → Compatible G → (∀ a, F a → G a) → ∀ a, G a → F a)
    (t : Mask d) : (F t ∨ F (comp t)) ∧ ¬ (F t ∧ F (comp t)) := by
  constructor
  · classical
    apply Classical.byContradiction
    intro h
    have ht : ¬ F t := fun ht => h (Or.inl ht)
    have hm : ¬ F (comp t) := fun hm => h (Or.inr hm)
    have hproper := proper_of_missing_complement hd hn hm
    exact ht (hmax (Extend F t) (extend_down hd t)
      (extend_compatible hd hc hproper hm) (fun _ h => Or.inl h) t (Or.inr (sub_refl t)))
  · exact no_complements hc t

-- A finite enumeration permits completing the family, not merely assuming
-- maximality. For each processed mask either it or its complement is present.
theorem complete_on_list {d : Nat} (xs : List (Mask d)) (F : Family d)
    (hd : Down F) (hc : Compatible F) (hn : ∃ a, F a) :
    ∃ G : Family d, Down G ∧ Compatible G ∧ (∀ a, F a → G a) ∧
      (∀ a, a ∈ xs → G a ∨ G (comp a)) := by
  classical
  induction xs generalizing F with
  | nil => exact ⟨F, hd, hc, fun _ h => h, by simp⟩
  | cons t xs ih =>
    by_cases h : F t ∨ F (comp t)
    · obtain ⟨G, gd, gc, inc, covered⟩ := ih F hd hc hn
      refine ⟨G, gd, gc, inc, ?_⟩
      intro a ha
      rcases List.mem_cons.mp ha with he | he
      · subst a
        exact h.imp (inc t) (inc (comp t))
      · exact covered a he
    · have hm : ¬ F (comp t) := fun hm => h (Or.inr hm)
      have ed := extend_down hd t
      have ec := extend_compatible hd hc (proper_of_missing_complement hd hn hm) hm
      have en : ∃ a, Extend F t a := ⟨t, Or.inr (sub_refl t)⟩
      obtain ⟨G, gd, gc, inc, covered⟩ := ih (Extend F t) ed ec en
      refine ⟨G, gd, gc, fun a ha => inc a (Or.inl ha), ?_⟩
      intro a ha
      rcases List.mem_cons.mp ha with he | he
      · subst a
        exact Or.inl (inc t (Or.inr (sub_refl t)))
      · exact covered a he

-- Explicit enumeration of all functions Fin d -> Bool, by prepending a bit.
def prepend {d : Nat} (b : Bool) (a : Mask d) : Mask (d + 1) := Fin.cases b a

def masks : (d : Nat) → List (Mask d)
  | 0 => [fun i => Fin.elim0 i]
  | d + 1 => (masks d).map (prepend false) ++ (masks d).map (prepend true)

theorem mem_masks (d : Nat) (a : Mask d) : a ∈ masks d := by
  induction d with
  | zero =>
    have he : a = fun i => Fin.elim0 i := by
      funext i
      exact Fin.elim0 i
    simp [masks, he]
  | succ d ih =>
    let t : Mask d := fun i => a i.succ
    have eq : prepend (a 0) t = a := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i
      · rfl
      · rfl
    have ht := ih t
    cases h : a 0
    · apply List.mem_append.mpr
      left
      apply List.mem_map.mpr
      exact ⟨t, ht, h ▸ eq⟩
    · apply List.mem_append.mpr
      right
      apply List.mem_map.mpr
      exact ⟨t, ht, h ▸ eq⟩

theorem masks_length (d : Nat) : (masks d).length = 2 ^ d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [masks, ih, Nat.pow_succ, Nat.mul_two]

theorem completion {d : Nat} (F : Family d) (hd : Down F) (hc : Compatible F)
    (hn : ∃ a, F a) : ∃ G : Family d, Down G ∧ Compatible G ∧
      (∀ a, F a → G a) ∧ ∀ t, (G t ∨ G (comp t)) ∧ ¬ (G t ∧ G (comp t)) := by
  obtain ⟨G, gd, gc, inc, cov⟩ := complete_on_list (masks d) F hd hc hn
  exact ⟨G, gd, gc, inc, fun t => ⟨cov t (mem_masks d t), no_complements gc t⟩⟩

theorem prepend_injective {d : Nat} (b : Bool) {a c : Mask d}
    (h : prepend b a = prepend b c) : a = c := by
  funext i
  exact congrFun h i.succ

theorem masks_nodup (d : Nat) : (masks d).Nodup := by
  induction d with
  | zero => simp [masks]
  | succ d ih =>
    rw [masks, List.nodup_append]
    refine ⟨List.Pairwise.map (prepend false) (fun _ _ h e => h (prepend_injective false e)) ih,
      List.Pairwise.map (prepend true) (fun _ _ h e => h (prepend_injective true e)) ih, ?_⟩
    intro a ha b hb he
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp ha
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hb
    have hh := congrFun he 0
    change false = true at hh
    contradiction

theorem comp_injective {d : Nat} {a b : Mask d} (h : comp a = comp b) : a = b := by
  have h2 := congrArg comp h
  simpa only [comp_comp] using h2

theorem comp_perm (d : Nat) : ((masks d).map comp).Perm (masks d) := by
  apply (List.perm_ext_iff_of_nodup
    (List.Pairwise.map comp (fun _ _ h e => h (comp_injective e)) (masks_nodup d))
    (masks_nodup d)).mpr
  intro a
  constructor
  · intro _
    exact mem_masks d a
  · intro _
    exact List.mem_map.mpr ⟨comp a, mem_masks d (comp a), comp_comp a⟩

noncomputable def card {d : Nat} (F : Family d) : Nat := by
  classical
  exact (masks d).countP (fun a => decide (F a))

-- Exact cardinal half of the full Boolean cube, not a sampled identity.
theorem complete_card {d : Nat} (G : Family d)
    (h : ∀ a, (G a ∨ G (comp a)) ∧ ¬ (G a ∧ G (comp a))) :
    2 * card G = 2 ^ d := by
  classical
  let p : Mask d → Bool := fun a => decide (G a)
  have he : ∀ a, p (comp a) = !p a := by
    intro a
    specialize h a
    by_cases ha : G a
    · have hnot : ¬ G (comp a) := fun hc => h.2 ⟨ha,hc⟩
      simp [p, ha, hnot]
    · have hc : G (comp a) := h.1.resolve_left ha
      simp [p, ha, hc]
  have hp := (comp_perm d).countP_eq p
  rw [List.countP_map] at hp
  have hn : (masks d).countP (fun a => !p a) = (masks d).countP p := by
    simpa only [Function.comp_def, he] using hp
  have hl := List.length_eq_countP_add_countP p (l := masks d)
  change (masks d).length = (masks d).countP p + (masks d).countP (fun a => !p a) at hl
  rw [masks_length, hn] at hl
  change 2 * (masks d).countP p = 2 ^ d
  omega

theorem card_mono {d : Nat} {F G : Family d} (inc : ∀ a, F a → G a) : card F ≤ card G := by
  classical
  unfold card
  apply List.countP_mono_left
  intro a _ ha
  exact decide_eq_true (inc a (of_decide_eq_true ha))

theorem completion_card {d : Nat} (F : Family d) (hd : Down F) (hc : Compatible F)
    (hn : ∃ a, F a) : ∃ G : Family d, Down G ∧ Compatible G ∧
      (∀ a, F a → G a) ∧ 2 * card G = 2 ^ d := by
  obtain ⟨G, gd, gc, inc, h⟩ := completion F hd hc hn
  exact ⟨G, gd, gc, inc, complete_card G h⟩

-- The strict improvement: an incomplete nonempty downward-compatible family
-- in dimension >= 3 can be completed while adding a support of size >= 2.
def TwoOnes {d : Nat} (t : Mask d) : Prop :=
  ∃ i j : Fin d, i ≠ j ∧ t i = true ∧ t j = true

theorem two_other {d : Nat} (h : 3 ≤ d) (i : Fin d) :
    ∃ j k : Fin d, j ≠ k ∧ j ≠ i ∧ k ≠ i := by
  let a : Fin d := ⟨0, by omega⟩
  let b : Fin d := ⟨1, by omega⟩
  let c : Fin d := ⟨2, by omega⟩
  have hab : a ≠ b := by intro e; have hh := congrArg Fin.val e; change 0 = 1 at hh; contradiction
  have hac : a ≠ c := by intro e; have hh := congrArg Fin.val e; change 0 = 2 at hh; contradiction
  have hbc : b ≠ c := by intro e; have hh := congrArg Fin.val e; change 1 = 2 at hh; contradiction
  by_cases hia : i = a
  · exact ⟨b, c, hbc, by simpa [hia] using Ne.symm hab, by simpa [hia] using Ne.symm hac⟩
  · by_cases hib : i = b
    · exact ⟨a, c, hac, Ne.symm hia, by simpa [hib] using Ne.symm hbc⟩
    · exact ⟨a, b, hab, Ne.symm hia, Ne.symm hib⟩

theorem missing_two_ones {d : Nat} (hdim : 3 ≤ d) {F : Family d}
    (hd : Down F) (hn : ∃ a, F a) (gap : ∃ a, ¬ F a ∧ ¬ F (comp a)) :
    ∃ t, ¬ F t ∧ ¬ F (comp t) ∧ TwoOnes t := by
  classical
  have hz : F zero := nonempty_zero hd hn
  by_cases hs : ∀ i, F (singleton i)
  · obtain ⟨t, ht, hct⟩ := gap
    have ht2 : TwoOnes t := by
      apply Classical.byContradiction
      intro hno
      by_cases hsome : ∃ i, t i = true
      · obtain ⟨i, hi⟩ := hsome
        have hsub : Sub t (singleton i) := by
          intro j hj
          have he : j = i := by
            by_cases hji : j = i
            · exact hji
            · exact False.elim (hno ⟨j,i,hji,hj,hi⟩)
          simp [singleton, he]
        exact ht (hd t (singleton i) hsub (hs i))
      · have he : t = zero := by
          funext i
          cases hi : t i
          · rfl
          · exact False.elim (hsome ⟨i,hi⟩)
        exact ht (he ▸ hz)
    exact ⟨t, ht, hct, ht2⟩
  · have hs' : ∃ i, ¬ F (singleton i) := by
      apply Classical.byContradiction
      intro h
      apply hs
      intro i
      exact Classical.byContradiction (fun hmissing => h ⟨i,hmissing⟩)
    obtain ⟨i, hi⟩ := hs'
    let t := comp (singleton i)
    have ht : ¬ F t := by
      intro hft
      obtain ⟨a, ha, hca⟩ := gap
      have sub_if_zero : ∀ x : Mask d, x i = false → Sub x t := by
        intro x hx j hj
        have hji : j ≠ i := by
          intro e
          subst j
          simp [hx] at hj
        simp [t, comp, singleton, hji]
      cases hai : a i
      · exact ha (hd a t (sub_if_zero a hai) hft)
      · have hci : comp a i = false := by simp [comp, hai]
        exact hca (hd (comp a) t (sub_if_zero (comp a) hci) hft)
    obtain ⟨j,k,hjk,hji,hki⟩ := two_other hdim i
    refine ⟨t,ht,?_,⟨j,k,hjk,?_,?_⟩⟩
    · simpa only [t, comp_comp] using hi
    · simp [t, comp, singleton, hji]
    · simp [t, comp, singleton, hki]

theorem strict_completion {d : Nat} (hdim : 3 ≤ d) {F : Family d}
    (hd : Down F) (hc : Compatible F) (hn : ∃ a, F a) (gap : ∃ a, ¬ F a ∧ ¬ F (comp a)) :
    ∃ G : Family d, Down G ∧ Compatible G ∧ (∀ a, F a → G a) ∧
      2 * card G = 2 ^ d ∧ ∃ t, G t ∧ ¬ F t ∧ TwoOnes t := by
  obtain ⟨t, ht, hct, htwo⟩ := missing_two_ones hdim hd hn gap
  have hp := proper_of_missing_complement hd hn hct
  have en : ∃ a, Extend F t a := ⟨t, Or.inr (sub_refl t)⟩
  obtain ⟨G, gd, gc, inc, hcard⟩ := completion_card (Extend F t) (extend_down hd t)
    (extend_compatible hd hc hp hct) en
  exact ⟨G, gd, gc, fun a ha => inc a (Or.inl ha), hcard,
    ⟨t, inc t (Or.inr (sub_refl t)), ht, htwo⟩⟩

theorem gap_of_card {d : Nat} {F : Family d} (hc : Compatible F)
    (hcard : 2 * card F < 2 ^ d) : ∃ t, ¬ F t ∧ ¬ F (comp t) := by
  classical
  apply Classical.byContradiction
  intro h
  have covered : ∀ t, (F t ∨ F (comp t)) ∧ ¬ (F t ∧ F (comp t)) := by
    intro t
    refine ⟨?_, no_complements hc t⟩
    by_cases ht : F t
    · exact Or.inl ht
    · by_cases hct : F (comp t)
      · exact Or.inr hct
      · exact False.elim (h ⟨t,ht,hct⟩)
  exact (Nat.ne_of_lt hcard) (complete_card F covered)

theorem strict_completion_card {d : Nat} (hdim : 3 ≤ d) {F : Family d}
    (hd : Down F) (hc : Compatible F) (hn : ∃ a, F a) (hcard : 2 * card F < 2 ^ d) :
    ∃ G : Family d, Down G ∧ Compatible G ∧ (∀ a, F a → G a) ∧
      2 * card G = 2 ^ d ∧ ∃ t, G t ∧ ¬ F t ∧ TwoOnes t :=
  strict_completion hdim hd hc hn (gap_of_card hc hcard)

-- A generic list-sum estimate: at least two units per new element, and a
-- further two units if a specified new element of weight >=4 occurs.
noncomputable def wc {α : Type} (P : α → Prop) (w : α → Nat) (xs : List α) : Nat := by
  classical
  exact (xs.map (fun x => if P x then w x else 0)).sum

noncomputable def cc {α : Type} (P : α → Prop) (xs : List α) : Nat := by
  classical
  exact xs.countP (fun x => decide (P x))

theorem weight_gain_list {α : Type} (F G : α → Prop) (w : α → Nat)
    (xs : List α) (inc : ∀ x, F x → G x) (h : ∀ x, G x → ¬ F x → 2 ≤ w x) :
    wc F w xs + 2 * cc G xs ≤ wc G w xs + 2 * cc F xs := by
  classical
  induction xs with
  | nil => simp [wc, cc]
  | cons a xs ih =>
    by_cases hf : F a
    · have hg := inc a hf
      simp [wc,cc,hf,hg] at ih ⊢
      omega
    · by_cases hg : G a
      · have hw := h a hg hf
        simp [wc,cc,hf,hg] at ih ⊢
        omega
      · simp [wc,cc,hf,hg] at ih ⊢
        omega

theorem weight_strict_list {α : Type} (F G : α → Prop) (w : α → Nat)
    (xs : List α) (inc : ∀ x, F x → G x) (h : ∀ x, G x → ¬ F x → 2 ≤ w x)
    (t : α) (hm : t ∈ xs) (hgt : G t) (hft : ¬ F t) (hwt : 4 ≤ w t) :
    wc F w xs + 2 * cc G xs + 2 ≤ wc G w xs + 2 * cc F xs := by
  classical
  induction xs with
  | nil => simp at hm
  | cons a xs ih =>
    rcases List.mem_cons.mp hm with he | hm
    · subst a
      have hh := weight_gain_list F G w xs inc h
      simp [wc,cc,hgt,hft] at hh ⊢
      omega
    · have hh := ih hm
      by_cases hf : F a
      · have hg := inc a hf
        simp [wc,cc,hf,hg] at hh ⊢
        omega
      · by_cases hg : G a
        · have hw := h a hg hf
          simp [wc,cc,hf,hg] at hh ⊢
          omega
        · simp [wc,cc,hf,hg] at hh ⊢
          omega

-- The exact final strict payment inequality, with clone-support weights as
-- explicit premises. No finite-dimensional linear-algebra step is claimed.
theorem strict_payment {d : Nat} (hdim : 3 ≤ d) {F : Family d}
    (hd : Down F) (hc : Compatible F) (hn : ∃ a, F a) (b r : Nat)
    (hb : 0 < b) (hr : card F ≤ r) (hbound : b + 2*r ≤ 2^d)
    (w : Mask d → Nat) (hw : ∀ t, t ≠ zero → 2 ≤ w t)
    (hw2 : ∀ t, TwoOnes t → 4 ≤ w t) :
    ∃ G : Family d, Down G ∧ Compatible G ∧ (∀ a, F a → G a) ∧
      2 * card G = 2^d ∧ wc F w (masks d) + b + 2 ≤ wc G w (masks d) := by
  have hz : F zero := nonempty_zero hd hn
  have hcard : 2 * card F < 2 ^ d := by omega
  obtain ⟨G, gd, gc, inc, hcardG, t, hgt, hft, htwo⟩ :=
    strict_completion_card hdim hd hc hn hcard
  have hnew : ∀ x, G x → ¬F x → 2 ≤ w x := by
    intro x _ hfx
    apply hw x
    intro e
    exact hfx (e ▸ hz)
  have hs := weight_strict_list F G w (masks d) inc hnew t (mem_masks d t) hgt hft (hw2 t htwo)
  change wc F w (masks d) + 2 * card G + 2 ≤ wc G w (masks d) + 2 * card F at hs
  refine ⟨G,gd,gc,inc,hcardG,?_⟩
  omega

#print axioms completion_card
#print axioms strict_completion
#print axioms strict_payment
end RankSupport98
