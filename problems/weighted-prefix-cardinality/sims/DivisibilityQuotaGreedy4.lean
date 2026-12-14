import Std

set_option autoImplicit false
set_option warningAsError true

namespace DivisibilityQuotaGreedy4

def Desc (xs : List Nat) : Prop := xs.Pairwise (fun r s => s ≤ r)

def mass (w : Nat → Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => w r + mass w rs

def high (a : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => (if a ≤ r then 1 else 0) + high a rs

def tailMass (w : Nat → Nat) (a : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => (if a ≤ r then w r else 0) + tailMass w a rs

def lowMass (w : Nat → Nat) (a : Nat) (xs : List Nat) : Nat :=
  mass w (xs.filter fun r => decide (r < a))

@[simp] theorem mass_append (w : Nat → Nat) (xs ys : List Nat) :
    mass w (xs ++ ys) = mass w xs + mass w ys := by
  induction xs with
  | nil => simp [mass]
  | cons r rs ih => simp [mass, ih, Nat.add_assoc]

@[simp] theorem high_append (a : Nat) (xs ys : List Nat) :
    high a (xs ++ ys) = high a xs + high a ys := by
  induction xs with
  | nil => simp [high]
  | cons r rs ih => simp [high, ih, Nat.add_assoc]

@[simp] theorem tailMass_append (w : Nat → Nat) (a : Nat) (xs ys : List Nat) :
    tailMass w a (xs ++ ys) = tailMass w a xs + tailMass w a ys := by
  induction xs with
  | nil => simp [tailMass]
  | cons r rs ih => simp [tailMass, ih, Nat.add_assoc]

theorem tailMass_le_mass (w : Nat → Nat) (a : Nat) (xs : List Nat) :
    tailMass w a xs ≤ mass w xs := by
  induction xs with
  | nil => simp [tailMass, mass]
  | cons r rs ih =>
    simp only [tailMass, mass]
    split
    · exact Nat.add_le_add_left ih _
    · simp only [Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

theorem tailMass_zero_of_all_lt (w : Nat → Nat) (a : Nat) (xs : List Nat)
    (h : ∀ r ∈ xs, r < a) : tailMass w a xs = 0 := by
  induction xs with
  | nil => rfl
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ t ∈ rs, t < a := fun t ht => h t (by simp [ht])
    simp [tailMass, Nat.not_le.mpr hr, ih ht]

theorem high_eq_zero_iff (a : Nat) (xs : List Nat) :
    high a xs = 0 ↔ ∀ r ∈ xs, r < a := by
  induction xs with
  | nil => simp [high]
  | cons r rs ih =>
    by_cases h : a ≤ r
    · simp [high, h, ih, Nat.not_lt.mpr h]
    · have hlt : r < a := Nat.lt_of_not_ge h
      simp [high, h, ih, hlt]

theorem scale_divides (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) :
    ∀ a b, a ≤ b → w a ∣ w b := by
  intro a b hab
  induction b with
  | zero =>
      have ha : a = 0 := by omega
      subst a
      exact Nat.dvd_refl _
  | succ b ih =>
      by_cases h : a ≤ b
      · exact Nat.dvd_trans (ih h) (by simpa using hstep b)
      · have ha : a = b + 1 := by omega
        subst a
        exact Nat.dvd_refl _

/-- A descending list of scale tokens has an exact-mass prefix whenever
    every token denomination divides the target and total mass suffices. -/
theorem exact_prefix (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1))
    (xs : List Nat) (N : Nat) (hs : Desc xs)
    (hd : ∀ r ∈ xs, w r ∣ N) (hm : N ≤ mass w xs) :
    ∃ p s : List Nat, xs = p ++ s ∧ mass w p = N := by
  induction xs generalizing N with
  | nil =>
      have hn : N = 0 := by simpa [mass] using hm
      exact ⟨[], [], rfl, by simp [mass, hn]⟩
  | cons r rs ih =>
      by_cases hn : N = 0
      · exact ⟨[], r :: rs, rfl, by simp [mass, hn]⟩
      · have hNpos : 0 < N := Nat.pos_of_ne_zero hn
        have hwr : w r ≤ N := Nat.le_of_dvd hNpos (hd r (by simp))
        have hrel := List.pairwise_cons.mp hs
        have hd' : ∀ t ∈ rs, w t ∣ N - w r := by
          intro t ht
          apply Nat.dvd_sub
          · exact hd t (by simp [ht])
          · exact scale_divides w hstep t r (hrel.1 t ht)
        have hm' : N - w r ≤ mass w rs := by
          simp only [mass] at hm
          omega
        obtain ⟨p, s, hps, hp⟩ := ih (N - w r) hrel.2 hd' hm'
        exact ⟨r :: p, s, by simp [hps], by simp only [mass, hp]; omega⟩

/-- If a descending prefix is nonempty and its suffix has a token above a,
    then the prefix itself has such a token. -/
theorem prefix_high (a : Nat) (p s : List Nat) (hp : p ≠ [])
    (hs : Desc (p ++ s)) (hh : 0 < high a s) : 0 < high a p := by
  cases p with
  | nil => contradiction
  | cons r rs =>
      have hrel := List.pairwise_cons.mp hs
      by_cases hr : a ≤ r
      · simp [high, hr]; omega
      · have hz' : high a s = 0 := (high_eq_zero_iff a s).mpr (by
          intro t ht
          have htr := hrel.1 t (by simp [ht])
          omega)
        omega

def charge (a r : Nat) : Nat := if a ≤ r then 1 else 0
abbrev Caps := List (Nat × Nat)

def capsOK (caps : Caps) (rem : List Nat) : Prop :=
  ∀ c ∈ caps, high c.1 rem ≤ c.2

def canTake (caps : Caps) (r : Nat) : Bool :=
  caps.all fun c => decide (charge c.1 r ≤ c.2)

def decCaps (caps : Caps) (r : Nat) : Caps :=
  caps.map fun c => (c.1, c.2 - charge c.1 r)

theorem canTake_iff (caps : Caps) (r : Nat) : canTake caps r = true ↔
    ∀ c ∈ caps, charge c.1 r ≤ c.2 := by
  simp [canTake, List.all_eq_true]

theorem caps_cons_iff (caps : Caps) (r : Nat) (rs : List Nat) :
    capsOK caps (r :: rs) ↔ canTake caps r = true ∧ capsOK (decCaps caps r) rs := by
  constructor
  · intro h
    have hc : ∀ c ∈ caps, charge c.1 r ≤ c.2 := by
      intro c hm
      have hh := h c hm
      simp only [high] at hh
      unfold charge
      omega
    refine ⟨(canTake_iff caps r).mpr hc, ?_⟩
    intro c hm
    obtain ⟨d, hd, he⟩ := List.mem_map.mp hm
    subst c
    have hh := h d hd
    simp only [high] at hh
    dsimp
    unfold charge
    omega
  · rintro ⟨hc, h⟩ c hm
    have hh := (canTake_iff caps r).mp hc c hm
    have hd := h (c.1, c.2 - charge c.1 r) (List.mem_map.mpr ⟨c, hm, rfl⟩)
    simp only [high]
    dsimp at hd
    unfold charge at hh hd
    omega

def greedyMulti (w : Nat → Nat) (caps : Caps) (W : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if w r ≤ W ∧ canTake caps r = true then
      r :: greedyMulti w (decCaps caps r) (W - w r) rs
    else greedyMulti w caps W rs

def admissibleMulti (w : Nat → Nat) (caps : Caps) (W : Nat)
    (stock rem : List Nat) : Prop :=
  rem.Sublist stock ∧ mass w rem = W ∧ capsOK caps rem

theorem exchange_multi (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (caps : Caps) (W r : Nat) (rs rem : List Nat)
    (hs : Desc (r :: rs)) (hf : admissibleMulti w caps W rs rem)
    (hfit : w r ≤ W) (hquota : canTake caps r = true) :
    ∃ s : List Nat, admissibleMulti w (decCaps caps r) (W - w r) rs s ∧
      ∀ t : Nat, tailMass w t rem ≤ tailMass w t (r :: s) := by
  obtain ⟨hsub, hmass, hhigh⟩ := hf
  have hrel := List.pairwise_cons.mp hs
  have hremDesc : Desc rem := hrel.2.sublist hsub
  have hbounded : ∀ t ∈ rem, t ≤ r := fun t ht => hrel.1 t (hsub.mem ht)
  obtain ⟨p, s, hps, hp⟩ := exact_prefix w hstep rem (w r) hremDesc
      (fun t ht => scale_divides w hstep t r (hbounded t ht)) (by omega)
  have hpsub : s.Sublist rem := by rw [hps]; exact List.sublist_append_right p s
  have hssub : s.Sublist rs := hpsub.trans hsub
  have hm : mass w p + mass w s = W := by rw [hps, mass_append] at hmass; exact hmass
  have hpnonempty : p ≠ [] := by
    intro he
    rw [he] at hp
    have hp' := hpos r
    simp [mass] at hp
    omega
  have hq : capsOK (decCaps caps r) s := by
    intro c hc
    obtain ⟨d, hd, he⟩ := List.mem_map.mp hc
    subst c
    have hcap := (canTake_iff caps r).mp hquota d hd
    have hh := hhigh d hd
    rw [hps, high_append] at hh
    dsimp
    unfold charge at hcap ⊢
    split
    · by_cases hz : high d.1 s = 0
      · omega
      · have hh' : 0 < high d.1 p := prefix_high d.1 p s hpnonempty
            (by rw [← hps]; exact hremDesc) (by omega)
        omega
    · omega
  refine ⟨s, ⟨hssub, by omega, hq⟩, ?_⟩
  intro t
  rw [hps, tailMass_append]
  simp only [tailMass]
  split
  · have := tailMass_le_mass w t p
    omega
  · have hz : tailMass w t p = 0 := tailMass_zero_of_all_lt w t p (by
      intro u hu
      have hmem : u ∈ rem := by rw [hps]; simp [hu]
      have := hbounded u hmem
      omega)
    omega

theorem greedyMulti_correct (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (caps : Caps) (W : Nat) (stock rem : List Nat)
    (hs : Desc stock) (hf : admissibleMulti w caps W stock rem) :
    admissibleMulti w caps W stock (greedyMulti w caps W stock) ∧
      ∀ t : Nat, tailMass w t rem ≤ tailMass w t (greedyMulti w caps W stock) := by
  induction stock generalizing W caps rem with
  | nil =>
    obtain ⟨hsub, hm, hh⟩ := hf
    have hr : rem = [] := List.sublist_nil.mp hsub
    subst rem
    exact ⟨⟨hsub, hm, hh⟩, by intro t; exact Nat.le_refl _⟩
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp hs
    obtain ⟨hsub, hm, hh⟩ := hf
    by_cases htake : w r ≤ W ∧ canTake caps r = true
    · have hex : ∃ s : List Nat,
          admissibleMulti w (decCaps caps r) (W - w r) rs s ∧
          ∀ t : Nat, tailMass w t rem ≤ tailMass w t (r :: s) := by
        cases hsub with
        | cons _ hsub => exact exchange_multi w hstep hpos caps W r rs rem hs ⟨hsub, hm, hh⟩ htake.1 htake.2
        | cons_cons _ hsub =>
          refine ⟨_, ⟨hsub, ?_, ((caps_cons_iff caps r _).mp hh).2⟩, fun t => Nat.le_refl _⟩
          simp only [mass] at hm
          omega
      obtain ⟨s, hf', hdom⟩ := hex
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih (decCaps caps r) (W - w r) s hrel.2 hf'
      simp only [greedyMulti, ite_eq_left htake]
      constructor
      · exact ⟨List.Sublist.cons_cons r hsg, by simp only [mass]; omega,
            (caps_cons_iff caps r _).mpr ⟨htake.2, hhg⟩⟩
      · intro t
        specialize hdom t
        specialize hg t
        simp only [tailMass] at hdom ⊢
        omega
    · have hsub' : rem.Sublist rs := by
        cases hsub with
        | cons _ hsub => exact hsub
        | cons_cons _ hsub =>
          exfalso
          apply htake
          simp only [mass] at hm
          exact ⟨by omega, ((caps_cons_iff caps r _).mp hh).1⟩
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih caps W rem hrel.2 ⟨hsub', hm, hh⟩
      simp only [greedyMulti, ite_eq_right htake]
      exact ⟨⟨List.Sublist.cons r hsg, hmg, hhg⟩, hg⟩

theorem greedyMulti_max (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (caps : Caps) (W : Nat) (stock rem : List Nat)
    (hs : Desc stock) (hsub : rem.Sublist stock) (hm : mass w rem ≤ W)
    (hh : capsOK caps rem) :
    ∀ t : Nat, tailMass w t rem ≤ tailMass w t (greedyMulti w caps W stock) := by
  induction stock generalizing W caps rem with
  | nil =>
    have hr : rem = [] := List.sublist_nil.mp hsub
    subst rem
    intro t
    exact Nat.le_refl _
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp hs
    by_cases htake : w r ≤ W ∧ canTake caps r = true
    · have hex : ∃ s : List Nat, s.Sublist rs ∧ mass w s ≤ W - w r ∧
          capsOK (decCaps caps r) s ∧ ∀ t : Nat, tailMass w t rem ≤ tailMass w t (r :: s) := by
        cases hsub with
        | cons _ hsub =>
          by_cases hfit : w r ≤ mass w rem
          · obtain ⟨s, ⟨hsu, hma, hca⟩, hdom⟩ := exchange_multi w hstep hpos caps (mass w rem) r rs rem hs
                ⟨hsub, rfl, hh⟩ hfit htake.2
            exact ⟨s, hsu, by omega, hca, hdom⟩
          · refine ⟨[], List.nil_sublist _, by simp [mass], ?_, ?_⟩
            · simp [capsOK, high]
            · intro t
              simp only [tailMass]
              split
              · have := tailMass_le_mass w t rem
                omega
              · have hz := tailMass_zero_of_all_lt w t rem (by
                  intro u hu
                  have := hrel.1 u (hsub.mem hu)
                  omega)
                rw [hz]
                exact Nat.zero_le _
        | cons_cons _ hsub =>
          exact ⟨_, hsub, by simp only [mass] at hm; omega,
            ((caps_cons_iff caps r _).mp hh).2, fun t => Nat.le_refl _⟩
      obtain ⟨s, hsu, hma, hca, hdom⟩ := hex
      have hg := ih (decCaps caps r) (W - w r) s hrel.2 hsu hma hca
      intro t
      specialize hg t
      specialize hdom t
      simp only [greedyMulti, ite_eq_left htake, tailMass] at hdom ⊢
      omega
    · have hsub' : rem.Sublist rs := by
        cases hsub with
        | cons _ hsub => exact hsub
        | cons_cons _ hsub =>
          exfalso
          apply htake
          simp only [mass] at hm
          exact ⟨by omega, ((caps_cons_iff caps r _).mp hh).1⟩
      simp only [greedyMulti, ite_eq_right htake]
      exact ih caps W rem hrel.2 hsub' hm hh

inductive Partition : List Nat → List Nat → List Nat → Prop
  | nil : Partition [] [] []
  | take {xs rs ss : List Nat} (r : Nat) : Partition xs rs ss → Partition (r::xs) (r::rs) ss
  | keep {xs rs ss : List Nat} (r : Nat) : Partition xs rs ss → Partition (r::xs) rs (r::ss)

def survivorsMulti (w : Nat → Nat) (caps : Caps) (W : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if w r ≤ W ∧ canTake caps r = true then
      survivorsMulti w (decCaps caps r) (W - w r) rs
    else r :: survivorsMulti w caps W rs

theorem greedyMulti_partition (w : Nat → Nat) (caps : Caps) (W : Nat) (stock : List Nat) :
    Partition stock (greedyMulti w caps W stock) (survivorsMulti w caps W stock) := by
  induction stock generalizing W caps with
  | nil => exact Partition.nil
  | cons r rs ih =>
      by_cases h : w r ≤ W ∧ canTake caps r = true
      · simp [greedyMulti, survivorsMulti, h]
        exact Partition.take r (ih _ _)
      · simp [greedyMulti, survivorsMulti, h]
        exact Partition.keep r (ih _ _)

theorem Partition.mass_eq {w : Nat → Nat} {stock rem surv : List Nat}
    (h : Partition stock rem surv) : mass w stock = mass w rem + mass w surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [mass]; omega
  | keep r _ ih => simp only [mass]; omega

theorem Partition.high_eq {stock rem surv : List Nat}
    (h : Partition stock rem surv) (a : Nat) :
    high a stock = high a rem + high a surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [high]; omega
  | keep r _ ih => simp only [high]; omega

theorem Partition.tail_eq {w : Nat → Nat} {stock rem surv : List Nat}
    (h : Partition stock rem surv) (t : Nat) :
    tailMass w t stock = tailMass w t rem + tailMass w t surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [tailMass]; omega
  | keep r _ ih => simp only [tailMass]; omega

theorem Partition.perm {stock rem surv : List Nat}
    (h : Partition stock rem surv) : stock.Perm (rem ++ surv) := by
  induction h with
  | nil => exact List.Perm.nil
  | take r _ ih => exact ih.cons r
  | keep r _ ih => exact List.perm_cons_append_cons r ih

/-- Canonical descending order for a finite stock. -/
def sortDesc (xs : List Nat) : List Nat :=
  xs.mergeSort fun r s => decide (s ≤ r)

theorem sortDesc_perm (xs : List Nat) : (sortDesc xs).Perm xs :=
  List.mergeSort_perm _ _

theorem sortDesc_desc (xs : List Nat) : Desc (sortDesc xs) := by
  unfold Desc sortDesc
  have h := List.pairwise_mergeSort (le := fun (r s : Nat) => decide (s ≤ r))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) xs
  simpa using h

/-- Convert an arbitrary labelled partition, expressed as a permutation,
    into a structural partition of the chosen stock order. -/
theorem partition_of_perm (stock rem surv : List Nat)
    (h : stock.Perm (rem ++ surv)) :
    ∃ r s : List Nat, Partition stock r s ∧ r.Perm rem ∧ s.Perm surv := by
  induction stock generalizing rem surv with
  | nil =>
    have he := h.symm.eq_nil
    have hr : rem = [] := by simpa using (List.append_eq_nil_iff.mp he).1
    have hs : surv = [] := (List.append_eq_nil_iff.mp he).2
    subst rem surv
    exact ⟨[], [], Partition.nil, List.Perm.nil, List.Perm.nil⟩
  | cons a xs ih =>
    have ha : a ∈ rem ++ surv := h.mem_iff.mp (by simp)
    rcases List.mem_append.mp ha with hr | hs
    · have hp := List.perm_cons_erase hr
      have h' : (a :: xs).Perm (a :: (rem.erase a ++ surv)) :=
        h.trans (hp.append_right surv)
      obtain ⟨r, s, hpart, hrem, hsurv⟩ := ih (rem.erase a) surv h'.cons_inv
      exact ⟨a :: r, s, Partition.take a hpart,
        (hrem.cons a).trans hp.symm, hsurv⟩
    · have hp := List.perm_cons_erase hs
      have h1 := h.trans (List.Perm.append_left rem hp)
      have h2 : (a :: (rem ++ surv.erase a)).Perm (rem ++ a :: surv.erase a) :=
        List.perm_cons_append_cons a List.Perm.rfl
      have h' := (h1.trans h2.symm).cons_inv
      obtain ⟨r, s, hpart, hrem, hsurv⟩ := ih rem (surv.erase a) h'
      exact ⟨r, a :: s, Partition.keep a hpart,
        hrem, (hsurv.cons a).trans hp.symm⟩

theorem Partition.remSublist {stock rem surv : List Nat}
    (h : Partition stock rem surv) : rem.Sublist stock := by
  induction h with
  | nil => exact List.Sublist.slnil
  | take r _ ih => exact List.Sublist.cons_cons r ih
  | keep r _ ih => exact List.Sublist.cons r ih

theorem lowMass_cons (w : Nat → Nat) (t r : Nat) (xs : List Nat) :
    lowMass w t (r :: xs) = (if r < t then w r else 0) + lowMass w t xs := by
  by_cases h : r < t <;> simp [lowMass, mass, h]

theorem mass_perm (w : Nat → Nat) {xs ys : List Nat} (h : xs.Perm ys) :
    mass w xs = mass w ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [mass, ih]
  | swap _ _ _ => simp only [mass]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem high_perm (a : Nat) {xs ys : List Nat} (h : xs.Perm ys) :
    high a xs = high a ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [high, ih]
  | swap _ _ _ => simp only [high]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem lowMass_perm (w : Nat → Nat) (t : Nat) {xs ys : List Nat}
    (h : xs.Perm ys) : lowMass w t xs = lowMass w t ys :=
  mass_perm w (h.filter _)

theorem mass_low_tail (w : Nat → Nat) (t : Nat) (xs : List Nat) :
    mass w xs = lowMass w t xs + tailMass w t xs := by
  induction xs with
  | nil => rfl
  | cons r rs ih =>
      rw [lowMass_cons]
      simp only [mass, tailMass]
      by_cases h : r < t
      · simp [h, Nat.not_le.mpr h]
        omega
      · simp [h, Nat.le_of_not_gt h]
        omega

@[simp] theorem lowMass_append (w : Nat → Nat) (t : Nat) (xs ys : List Nat) :
    lowMass w t (xs ++ ys) = lowMass w t xs + lowMass w t ys := by
  simp [lowMass, List.filter_append, mass_append]

/-- The survivor complement of the scale-greedy removal has at least as much
    weighted cumulative mass below every cutoff as any feasible complement. -/
theorem greedyMulti_residual_dominance (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (caps : Caps) (W : Nat) (stock rem surv : List Nat)
    (hs : Desc stock) (hp : Partition stock rem surv)
    (hm : mass w rem = W) (hq : capsOK caps rem) :
    let gr := greedyMulti w caps W stock
    let gs := survivorsMulti w caps W stock
    Partition stock gr gs ∧ mass w gr = W ∧
      capsOK caps gr ∧
      ∀ t : Nat, lowMass w t surv ≤ lowMass w t gs := by
  dsimp
  have hf : admissibleMulti w caps W stock rem := ⟨hp.remSublist, hm, hq⟩
  obtain ⟨hg, hd⟩ := greedyMulti_correct w hstep hpos caps W stock rem hs hf
  obtain ⟨hsub, hgm, hgc⟩ := hg
  have hpart : Partition stock (greedyMulti w caps W stock) (survivorsMulti w caps W stock) :=
    greedyMulti_partition w caps W stock
  have hmassStock := hp.mass_eq (w := w)
  have hmassGreedy := hpart.mass_eq (w := w)
  have hsurvMass : mass w (survivorsMulti w caps W stock) = mass w surv := by
    omega
  refine ⟨hpart, hgm, hgc, ?_⟩
  intro t
  have htailG := hpart.tail_eq (w := w) t
  have htailS := hp.tail_eq (w := w) t
  have hdom := hd t
  have hlowG := mass_low_tail w t (survivorsMulti w caps W stock)
  have hlowS := mass_low_tail w t surv
  omega

theorem greedyMulti_sublist (w : Nat → Nat) (caps : Caps) (W : Nat) (stock : List Nat) :
    (greedyMulti w caps W stock).Sublist stock := by
  induction stock generalizing W caps with
  | nil => exact List.Sublist.slnil
  | cons r rs ih =>
      by_cases h : w r ≤ W ∧ canTake caps r = true
      · simp only [greedyMulti, ite_eq_left h]
        exact List.Sublist.cons_cons r (ih _ _)
      · simp only [greedyMulti, ite_eq_right h]
        exact List.Sublist.cons r (ih _ _)

theorem greedyMulti_budget_caps (w : Nat → Nat) (caps : Caps) (W : Nat) (stock : List Nat) :
    mass w (greedyMulti w caps W stock) ≤ W ∧
      capsOK caps (greedyMulti w caps W stock) := by
  induction stock generalizing W caps with
  | nil => simp [greedyMulti, mass, high, capsOK]
  | cons r rs ih =>
      by_cases h : w r ≤ W ∧ canTake caps r = true
      · simp only [greedyMulti, ite_eq_left h]
        obtain ⟨hm, hq⟩ := ih (decCaps caps r) (W - w r)
        exact ⟨by simp only [mass]; omega, (caps_cons_iff caps r _).mpr ⟨h.2, hq⟩⟩
      · simp only [greedyMulti, ite_eq_right h]
        exact ih caps W

/-- The divisibility-scale greedy is an exact feasibility decision procedure
    for every finite nested family of survivor-count quotas. -/
theorem greedyMulti_feasible_iff (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (caps : Caps) (W : Nat) (stock : List Nat) (hs : Desc stock) :
    (mass w (greedyMulti w caps W stock) = W ∧
      capsOK caps (greedyMulti w caps W stock)) ↔
    ∃ rem : List Nat, admissibleMulti w caps W stock rem := by
  constructor
  · rintro ⟨hm, hq⟩
    exact ⟨greedyMulti w caps W stock,
      ⟨greedyMulti_sublist w caps W stock, hm, hq⟩⟩
  · rintro ⟨rem, hf⟩
    obtain ⟨hg, _⟩ := greedyMulti_correct w hstep hpos caps W stock rem hs hf
    exact ⟨hg.2.1, hg.2.2⟩

def reservesOK (reserves : Caps) (surv : List Nat) : Prop :=
  ∀ c ∈ reserves, c.2 ≤ high c.1 surv

def capsOf (reserves : Caps) (stock : List Nat) : Caps :=
  reserves.map fun c => (c.1, high c.1 stock - c.2)

def reservesFit (reserves : Caps) (stock : List Nat) : Bool :=
  reserves.all fun c => decide (c.2 ≤ high c.1 stock)

theorem reservesFit_iff (reserves : Caps) (stock : List Nat) :
    reservesFit reserves stock = true ↔
    ∀ c ∈ reserves, c.2 ≤ high c.1 stock := by
  simp [reservesFit, List.all_eq_true]

theorem reserves_caps (reserves : Caps) (stock rem surv : List Nat)
    (hp : Partition stock rem surv) :
    reservesOK reserves surv ↔
      reservesFit reserves stock = true ∧ capsOK (capsOf reserves stock) rem := by
  constructor
  · intro h
    constructor
    · apply (reservesFit_iff reserves stock).mpr
      intro c hc
      have hh := h c hc
      have he := hp.high_eq c.1
      omega
    · intro c hc
      obtain ⟨d, hd, he⟩ := List.mem_map.mp hc
      subst c
      have hh := h d hd
      have htot := hp.high_eq d.1
      dsimp
      omega
  · rintro ⟨hfit, hcap⟩ c hc
    have hf := (reservesFit_iff reserves stock).mp hfit c hc
    have hh := hcap (c.1, high c.1 stock - c.2) (List.mem_map.mpr ⟨c, hc, rfl⟩)
    have htot := hp.high_eq c.1
    dsimp at hh
    omega

def solveMultiReserve (w : Nat → Nat) (reserves : Caps) (W : Nat) (stock : List Nat) :
    Option (List Nat × List Nat) :=
  let xs := sortDesc stock
  if reservesFit reserves xs then
    if mass w (greedyMulti w (capsOf reserves xs) W xs) = W then
      some (greedyMulti w (capsOf reserves xs) W xs,
        survivorsMulti w (capsOf reserves xs) W xs)
    else none
  else none

theorem solveMultiReserve_complete (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) (hpos : ∀ r, 0 < w r)
    (reserves : Caps) (W : Nat) (stock rem surv : List Nat)
    (hp : stock.Perm (rem ++ surv))
    (hm : mass w rem = W) (hq : reservesOK reserves surv) :
    ∃ gr gs : List Nat,
      solveMultiReserve w reserves W stock = some (gr, gs) ∧
      stock.Perm (gr ++ gs) ∧ mass w gr = W ∧ reservesOK reserves gs ∧
      ∀ t : Nat, lowMass w t surv ≤ lowMass w t gs := by
  let xs := sortDesc stock
  have hxs : xs.Perm stock := sortDesc_perm stock
  obtain ⟨r, s, hpart, hr, hs⟩ := partition_of_perm xs rem surv (hxs.trans hp)
  have hm' : mass w r = W := (mass_perm w hr).trans hm
  have hq' : reservesOK reserves s := by
    intro c hc
    rw [high_perm c.1 hs]
    exact hq c hc
  obtain ⟨hfit, hcap⟩ := (reserves_caps reserves xs r s hpart).mp hq'
  let caps := capsOf reserves xs
  let gr := greedyMulti w caps W xs
  let gs := survivorsMulti w caps W xs
  have hresult := greedyMulti_residual_dominance w hstep hpos caps W xs r s
      (sortDesc_desc stock) hpart hm' hcap
  obtain ⟨hpartG, hgm, hgc, hlow⟩ := hresult
  have hsolve : solveMultiReserve w reserves W stock = some (gr, gs) := by
    simp [solveMultiReserve, hfit, hgm, gr, gs, caps, xs]
  refine ⟨gr, gs, hsolve, hxs.symm.trans hpartG.perm, hgm,
    (reserves_caps reserves xs gr gs hpartG).mpr ⟨hfit, hgc⟩, ?_⟩
  intro t
  rw [← lowMass_perm w t hs]
  exact hlow t

theorem solveMultiReserve_sound (w : Nat → Nat)
    (reserves : Caps) (W : Nat) (stock gr gs : List Nat)
    (h : solveMultiReserve w reserves W stock = some (gr, gs)) :
    stock.Perm (gr ++ gs) ∧ mass w gr = W ∧ reservesOK reserves gs := by
  unfold solveMultiReserve at h
  dsimp at h
  split at h
  · rename_i hfit
    split at h
    · rename_i hmass
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨he1, he2⟩ := h
      subst gr gs
      have hp := greedyMulti_partition w (capsOf reserves (sortDesc stock)) W (sortDesc stock)
      have hcap := (greedyMulti_budget_caps w (capsOf reserves (sortDesc stock)) W (sortDesc stock)).2
      exact ⟨(sortDesc_perm stock).symm.trans hp.perm, hmass,
        (reserves_caps reserves _ _ _ hp).mpr ⟨hfit, hcap⟩⟩
    · contradiction
  · contradiction

#print axioms exact_prefix
#print axioms exchange_multi
#print axioms greedyMulti_correct
#print axioms greedyMulti_max
#print axioms greedyMulti_feasible_iff
#print axioms greedyMulti_residual_dominance
#print axioms solveMultiReserve_complete
#print axioms solveMultiReserve_sound
#print axioms partition_of_perm
#print axioms sortDesc_desc

end DivisibilityQuotaGreedy4