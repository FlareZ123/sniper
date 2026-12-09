import Std

/-! Independent source-faithful narhoop witness and identity-set classification
on arbitrary products of reverse natural-number chains. -/
namespace NarhoopProductAgent61

noncomputable section
attribute [local instance] Classical.propDecidable

universe u

structure Narhoop (A : Type u) (le : A → A → Prop) where
  mul : A → A → A
  div : A → A → A
  res : ∀ a b c, le (mul a b) c ↔ le a (div c b)
  Nprime : ∀ a b, le a b ↔ mul (div a b) b = a ∧ mul (div b a) a = a

def LeftIdentity {A : Type u} {le : A → A → Prop} (H : Narhoop A le) (a : A) : Prop :=
  ∀ b, H.mul a b = b

-- A second, independently written proof of the exact source's original witness.
def chain (k : Nat) : Narhoop Nat (fun a b => b ≤ a) where
  mul a b := b + (a - k)
  div a b := if a ≤ b then 0 else a - b + k
  res a b c := by split <;> omega
  Nprime a b := by
    by_cases h : a ≤ b <;> by_cases h' : b ≤ a <;>
      simp [h, h'] <;> omega

theorem chain_identities (k e : Nat) : LeftIdentity (chain k) e ↔ e ≤ k := by
  constructor
  · intro h
    have hh := h 0
    change 0 + (e - k) = 0 at hh
    omega
  · intro h b
    change b + (e - k) = b
    omega

theorem original_infinite_multiple_left_identities :
    ∃ H : Narhoop Nat (fun a b => b ≤ a), ∃ e f : Nat,
      e ≠ f ∧ LeftIdentity H e ∧ LeftIdentity H f := by
  refine ⟨chain 1, 0, 1, by decide, ?_, ?_⟩ <;> apply (chain_identities _ _).2 <;> decide

variable {I : Type u}
abbrev P (I : Type u) := I → Nat

def le (a b : P I) : Prop := ∀ j, a j ≤ b j
def rev (a b : P I) : Prop := le b a
def zero : P I := fun _ => 0
def join (a b : P I) : P I := fun j => max (a j) (b j)

theorem le_refl (a : P I) : le a a := fun _ => Nat.le_refl _
theorem le_trans {a b c : P I} (h : le a b) (h' : le b c) : le a c :=
  fun j => Nat.le_trans (h j) (h' j)
theorem le_antisymm {a b : P I} (h : le a b) (h' : le b a) : a = b := by
  funext j
  exact Nat.le_antisymm (h j) (h' j)
theorem zero_le (a : P I) : le zero a := fun _ => Nat.zero_le _

abbrev ProductNarhoop (I : Type u) := Narhoop (P I) rev

def bad (H : ProductNarhoop I) (a : P I) : Prop := ∃ b, H.mul a b ≠ b

theorem mul_mono (H : ProductNarhoop I) {a a' : P I} (h : le a a') (b : P I) :
    le (H.mul a b) (H.mul a' b) := by
  have ha : le (H.div (H.mul a b) b) a := (H.res a b (H.mul a b)).1 (le_refl _)
  exact (H.res a' b (H.mul a b)).2 (le_trans ha h)

theorem mul_zero (H : ProductNarhoop I) (b : P I) : H.mul zero b = b := by
  have hd : le (H.div zero b) zero := (H.res zero b zero).1 (zero_le _)
  have he : H.div zero b = zero := le_antisymm hd (zero_le _)
  have hm := ((H.Nprime b zero).1 (zero_le b)).2
  rw [he] at hm
  exact hm

theorem base_le_mul (H : ProductNarhoop I) (a b : P I) : le b (H.mul a b) := by
  have h := mul_mono H (zero_le a) b
  rwa [mul_zero] at h

theorem section_eq (H : ProductNarhoop I) {b c : P I} (h : le b c) :
    H.mul (H.div c b) b = c := ((H.Nprime c b).1 h).1

noncomputable def inc (b : P I) (i : I) : P I := by
  classical
  exact fun j => b j + if j = i then 1 else 0

theorem inc_ge (b : P I) (i : I) : le b (inc b i) := by
  classical
  intro j
  simp [inc]

theorem inc_ne (b : P I) (i : I) : inc b i ≠ b := by
  classical
  intro h
  have hi := congrFun h i
  simp [inc] at hi

theorem inc_incomparable (b : P I) {i j : I} (h : i ≠ j) :
    ¬ le (inc b i) (inc b j) := by
  classical
  intro hle
  have hh := hle i
  simp [inc, h] at hh
  omega

theorem bad_upward (H : ProductNarhoop I) {a a' : P I} (h : le a a') (ha : bad H a) : bad H a' := by
  obtain ⟨b, hb⟩ := ha
  refine ⟨b, ?_⟩
  intro he
  have hh := mul_mono H h b
  rw [he] at hh
  exact hb (le_antisymm hh (base_le_mul H a b))

theorem not_bad_zero (H : ProductNarhoop I) : ¬ bad H zero := by
  rintro ⟨b, hb⟩
  exact hb (mul_zero H b)

theorem bad_nonempty (H : ProductNarhoop I) (i : I) : ∃ a, bad H a := by
  refine ⟨H.div (inc zero i) zero, zero, ?_⟩
  rw [section_eq H (inc_ge zero i)]
  exact inc_ne zero i

theorem bad_no_least (H : ProductNarhoop I) (distinct : ∀ i : I, ∃ j, i ≠ j)
    {p : P I} (hp : bad H p) : ∃ r, bad H r ∧ ¬ le p r := by
  classical
  obtain ⟨b, hb⟩ := hp
  have hex : ∃ i, b i < H.mul p b i := by
    apply Classical.byContradiction
    intro h
    apply hb
    apply le_antisymm _ (base_le_mul H p b)
    intro i
    exact Nat.le_of_not_gt (fun hi => h ⟨i, hi⟩)
  obtain ⟨i, hi⟩ := hex
  have hh : le (inc b i) (H.mul p b) := by
    intro j
    by_cases hj : j = i
    · subst j
      simpa [inc] using Nat.succ_le_of_lt hi
    · simpa [inc, hj] using base_le_mul H p b j
  let r := H.div (inc b i) b
  have hr : le r p := (H.res p b (inc b i)).1 hh
  have hbad : bad H r := by
    refine ⟨b, ?_⟩
    change H.mul (H.div (inc b i) b) b ≠ b
    rw [section_eq H (inc_ge b i)]
    exact inc_ne b i
  by_cases hpr : le p r
  · obtain ⟨j, hj⟩ := distinct i
    let s := H.div (inc b j) b
    have hsbad : bad H s := by
      refine ⟨b, ?_⟩
      change H.mul (H.div (inc b j) b) b ≠ b
      rw [section_eq H (inc_ge b j)]
      exact inc_ne b j
    refine ⟨s, hsbad, ?_⟩
    intro hps
    have hmul := mul_mono H (le_trans hr hps) b
    change le (H.mul (H.div (inc b i) b) b) (H.mul (H.div (inc b j) b) b) at hmul
    rw [section_eq H (inc_ge b i), section_eq H (inc_ge b j)] at hmul
    exact inc_incomparable b hj hmul
  · exact ⟨r, hbad, hpr⟩

-- A private threshold for each output coordinate.  One distinguished coordinate
-- uses p; all other thresholds use r and a sufficiently large own coordinate.
noncomputable def threshold (p r : P I) (k i : I) : P I := by
  classical
  exact if i = k then p else fun j => if j = i then max (p j) (r j) + 1 else r j

noncomputable def own (p r : P I) (k i : I) : Nat := threshold p r k i i

theorem own_pos (p r : P I) {k : I} (h : r k < p k) (i : I) :
    0 < own p r k i := by
  classical
  by_cases hi : i = k
  · subst i
    simp [own, threshold]
    omega
  · simp [own, threshold, hi]

theorem cross_lt (p r : P I) {k : I} (h : r k < p k) {i j : I} (hij : i ≠ j) :
    threshold p r k i j < own p r k j := by
  classical
  by_cases hi : i = k <;> by_cases hj : j = k
  · exact (hij (hi.trans hj.symm)).elim
  · simp [threshold, own, hi, hj]
    omega
  · subst j
    simp [threshold, own, hi, Ne.symm hi, h]
  · simp [threshold, own, hi, hj, Ne.symm hij]
    omega

noncomputable def delta (p r : P I) (k : I) (a : P I) (i : I) : Nat := by
  classical
  exact if ∀ j, j ≠ i → threshold p r k i j ≤ a j
    then a i + 1 - own p r k i else 0

noncomputable def blockMul (p r : P I) (k : I) (a b : P I) : P I :=
  fun i => b i + delta p r k a i

def active (b c : P I) (i : I) : Prop := b i < c i

noncomputable def blockDiv (p r : P I) (k : I) (c b : P I) : P I := by
  classical
  exact fun j => if active b c j then own p r k j + (c j - b j - 1)
    else max (if active b c k then p j else 0)
             (if ∃ i, i ≠ k ∧ active b c i then r j else 0)

theorem delta_pos_iff (p r : P I) (k : I) (a : P I) (i : I) :
    0 < delta p r k a i ↔ le (threshold p r k i) a := by
  classical
  unfold delta
  by_cases h : ∀ j, j ≠ i → threshold p r k i j ≤ a j
  · rw [ite_eq_left h]
    constructor
    · intro hd j
      by_cases hj : j = i
      · subst j
        change own p r k i ≤ a i
        omega
      · exact h j hj
    · intro ha
      have hh := ha i
      change own p r k i ≤ a i at hh
      omega
  · rw [ite_eq_right h]
    constructor
    · omega
    · intro ha
      exact (h fun j _ => ha j).elim

theorem required (p r : P I) (k : I) (a b c : P I) :
    le c (blockMul p r k a b) ↔
      ∀ i, active b c i →
        own p r k i + (c i - b i - 1) ≤ a i ∧
          ∀ j, j ≠ i → threshold p r k i j ≤ a j := by
  classical
  constructor
  · intro h i hi
    have hh := h i
    change c i ≤ b i + delta p r k a i at hh
    have hhpos : 0 < delta p r k a i := by unfold active at hi; omega
    have ht := (delta_pos_iff p r k a i).1 hhpos
    have hc : ∀ j, j ≠ i → threshold p r k i j ≤ a j := fun j _ => ht j
    refine ⟨?_, hc⟩
    unfold delta at hh
    rw [ite_eq_left hc] at hh
    unfold active at hi
    omega
  · intro h i
    change c i ≤ b i + delta p r k a i
    by_cases hi : active b c i
    · obtain ⟨ha, hc⟩ := h i hi
      unfold delta
      rw [ite_eq_left hc]
      unfold active at hi
      omega
    · unfold active at hi
      omega

theorem div_active (p r : P I) (k : I) (c b : P I) {j : I} (h : active b c j) :
    blockDiv p r k c b j = own p r k j + (c j - b j - 1) := by
  classical
  simp [blockDiv, h]

theorem div_inactive (p r : P I) (k : I) (c b : P I) {j : I} (h : ¬ active b c j) :
    blockDiv p r k c b j = max (if active b c k then p j else 0)
             (if ∃ i, i ≠ k ∧ active b c i then r j else 0) := by
  classical
  simp [blockDiv, h]

theorem inactive_lt_own (p r : P I) {k : I} (hk : r k < p k) (c b : P I) {j : I}
    (h : ¬ active b c j) : blockDiv p r k c b j < own p r k j := by
  classical
  rw [div_inactive p r k c b h]
  by_cases hj : j = k
  · subst j
    simp [h, own, threshold]
    split <;> omega
  · simp [own, threshold, hj]
    split <;> split <;> omega

theorem cross_le_div (p r : P I) {k : I} (hk : r k < p k) (c b : P I)
    {i j : I} (hi : active b c i) (hij : j ≠ i) :
    threshold p r k i j ≤ blockDiv p r k c b j := by
  classical
  by_cases hj : active b c j
  · rw [div_active p r k c b hj]
    have h := cross_lt p r hk (Ne.symm hij)
    omega
  · rw [div_inactive p r k c b hj]
    by_cases hik : i = k
    · subst i
      simp [threshold, hi]
      exact Nat.le_max_left _ _
    · have hother : ∃ i, i ≠ k ∧ active b c i := ⟨i, hik, hi⟩
      simp [threshold, hik, hij, hother]
      exact Nat.le_max_right _ _

theorem block_res (p r : P I) {k : I} (hk : r k < p k) (a b c : P I) :
    le c (blockMul p r k a b) ↔ le (blockDiv p r k c b) a := by
  classical
  rw [required]
  constructor
  · intro h j
    by_cases hj : active b c j
    · rw [div_active p r k c b hj]
      exact (h j hj).1
    · rw [div_inactive p r k c b hj]
      apply Nat.max_le.mpr
      constructor
      · by_cases hk' : active b c k
        · rw [ite_eq_left hk']
          have hjk : j ≠ k := fun he => hj (he ▸ hk')
          simpa [threshold] using (h k hk').2 j hjk
        · rw [ite_eq_right hk']; exact Nat.zero_le _
      · by_cases ho : ∃ i, i ≠ k ∧ active b c i
        · rw [ite_eq_left ho]
          obtain ⟨i, hik, hi⟩ := ho
          have hji : j ≠ i := fun he => hj (he ▸ hi)
          simpa [threshold, hik, hji] using (h i hi).2 j hji
        · rw [ite_eq_right ho]; exact Nat.zero_le _
  · intro h i hi
    refine ⟨?_, ?_⟩
    · simpa [div_active p r k c b hi] using h i
    · intro j hij
      exact Nat.le_trans (cross_le_div p r hk c b hi hij) (h j)

theorem block_meet (p r : P I) {k : I} (hk : r k < p k) (c b : P I) :
    blockMul p r k (blockDiv p r k c b) b = join c b := by
  classical
  funext i
  change b i + delta p r k (blockDiv p r k c b) i = max (c i) (b i)
  by_cases hi : active b c i
  · have hc : ∀ j, j ≠ i → threshold p r k i j ≤ blockDiv p r k c b j :=
      fun j hj => cross_le_div p r hk c b hi hj
    unfold delta
    rw [ite_eq_left hc, div_active p r k c b hi]
    unfold active at hi
    omega
  · have ht := inactive_lt_own p r hk c b hi
    unfold delta
    split <;> (unfold active at hi; omega)

-- Exact classification, for every index type with at least two elements.
def admissible (U : P I → Prop) : Prop :=
  (∃ p, U p) ∧ (¬ U zero) ∧
  (∀ a b, le a b → U a → U b) ∧
  (∀ p, U p → ∃ r, U r ∧ ¬ le p r)

noncomputable def chosenP (U : P I → Prop) (h : admissible U) (b : P I) : P I := by
  classical
  exact if U b then b else Classical.choose h.1

theorem chosenP_in (U : P I → Prop) (h : admissible U) (b : P I) : U (chosenP U h b) := by
  classical
  unfold chosenP
  split
  · assumption
  · exact Classical.choose_spec h.1

theorem chosenP_eq (U : P I → Prop) (h : admissible U) {b : P I} (hb : U b) : chosenP U h b = b := by
  classical
  simp [chosenP, hb]

noncomputable def chosenR (U : P I → Prop) (h : admissible U) (b : P I) : P I :=
  Classical.choose (h.2.2.2 (chosenP U h b) (chosenP_in U h b))

theorem chosenR_spec (U : P I → Prop) (h : admissible U) (b : P I) :
    U (chosenR U h b) ∧ ¬ le (chosenP U h b) (chosenR U h b) :=
  Classical.choose_spec (h.2.2.2 (chosenP U h b) (chosenP_in U h b))

theorem exists_k (U : P I → Prop) (h : admissible U) (b : P I) :
    ∃ k, chosenR U h b k < chosenP U h b k := by
  classical
  apply Classical.byContradiction
  intro hn
  exact (chosenR_spec U h b).2 (fun j => Nat.le_of_not_gt (fun hj => hn ⟨j, hj⟩))

noncomputable def chosenK (U : P I → Prop) (h : admissible U) (b : P I) : I :=
  Classical.choose (exists_k U h b)

theorem chosenK_spec (U : P I → Prop) (h : admissible U) (b : P I) :
    chosenR U h b (chosenK U h b) < chosenP U h b (chosenK U h b) :=
  Classical.choose_spec (exists_k U h b)

noncomputable def constructed (U : P I → Prop) (h : admissible U) : ProductNarhoop I where
  mul a b := blockMul (chosenP U h b) (chosenR U h b) (chosenK U h b) a b
  div c b := blockDiv (chosenP U h b) (chosenR U h b) (chosenK U h b) c b
  res a b c := block_res _ _ (chosenK_spec U h b) a b c
  Nprime a b := by
    change le b a ↔ blockMul _ _ _ (blockDiv _ _ _ a b) b = a ∧
      blockMul _ _ _ (blockDiv _ _ _ b a) a = a
    rw [block_meet _ _ (chosenK_spec U h b), block_meet _ _ (chosenK_spec U h a)]
    constructor
    · intro hab
      constructor <;> funext i
      · exact Nat.max_eq_left (hab i)
      · exact Nat.max_eq_right (hab i)
    · intro he i
      have hh := congrFun he.1 i
      change max (a i) (b i) = a i at hh
      omega

theorem threshold_in (U : P I → Prop) (h : admissible U) (b : P I) (i : I) :
    U (threshold (chosenP U h b) (chosenR U h b) (chosenK U h b) i) := by
  classical
  by_cases hi : i = chosenK U h b
  · simpa [threshold, hi] using chosenP_in U h b
  · apply h.2.2.1 (chosenR U h b) _ _ (chosenR_spec U h b).1
    intro j
    by_cases hj : j = i <;> simp [threshold, hi, hj] <;> omega

theorem constructed_bad_iff (U : P I → Prop) (h : admissible U) (a : P I) :
    bad (constructed U h) a ↔ U a := by
  classical
  constructor
  · rintro ⟨b, hb⟩
    have hex : ∃ i, 0 < delta (chosenP U h b) (chosenR U h b) (chosenK U h b) a i := by
      apply Classical.byContradiction
      intro hn
      apply hb
      funext i
      change b i + delta _ _ _ a i = b i
      have hh : ¬ 0 < delta (chosenP U h b) (chosenR U h b) (chosenK U h b) a i :=
        fun hi => hn ⟨i, hi⟩
      omega
    obtain ⟨i, hi⟩ := hex
    exact h.2.2.1 _ _ ((delta_pos_iff _ _ _ _ _).1 hi) (threshold_in U h b i)
  · intro ha
    let k := chosenK U h a
    have ht : threshold (chosenP U h a) (chosenR U h a) k k = a := by
      simp [threshold, chosenP_eq U h ha]
    have hd : 0 < delta (chosenP U h a) (chosenR U h a) k a k := by
      apply (delta_pos_iff _ _ _ _ _).2
      rw [ht]
      exact le_refl _
    refine ⟨a, ?_⟩
    intro he
    have hh := congrFun he k
    change a k + delta (chosenP U h a) (chosenR U h a) k a k = a k at hh
    have hz : delta (chosenP U h a) (chosenR U h a) k a k = 0 :=
      Nat.add_left_cancel (hh.trans (Nat.add_zero _).symm)
    exact (Nat.ne_of_gt hd) hz

theorem exact_bad_set_classification (i0 : I) (distinct : ∀ i : I, ∃ j, i ≠ j)
    (U : P I → Prop) :
    (∃ H : ProductNarhoop I, ∀ a, bad H a ↔ U a) ↔ admissible U := by
  constructor
  · rintro ⟨H, hH⟩
    obtain ⟨p, hp⟩ := bad_nonempty H i0
    refine ⟨⟨p, (hH p).1 hp⟩, ?_, ?_, ?_⟩
    · intro hz
      exact not_bad_zero H ((hH zero).2 hz)
    · intro a b hab ha
      exact (hH b).1 (bad_upward H hab ((hH a).2 ha))
    · intro p hp
      obtain ⟨r, hr, hpr⟩ := bad_no_least H distinct ((hH p).2 hp)
      exact ⟨r, (hH r).1 hr, hpr⟩
  · intro h
    exact ⟨constructed U h, constructed_bad_iff U h⟩

theorem bad_iff_not_leftIdentity (H : ProductNarhoop I) (a : P I) :
    bad H a ↔ ¬ LeftIdentity H a := by
  constructor
  · rintro ⟨b, hb⟩ h
    exact hb (h b)
  · intro h
    apply Classical.byContradiction
    intro hn
    apply h
    intro b
    apply Classical.byContradiction
    intro hb
    exact hn ⟨b, hb⟩

theorem distinguished_unit (H : ProductNarhoop I) (a : P I) : H.div a a = zero := by
  have hd : le (H.div a a) zero := (H.res zero a a).1 (by rw [mul_zero]; exact le_refl _)
  exact le_antisymm hd (zero_le _)

theorem exact_left_identity_set_classification (i0 : I) (distinct : ∀ i : I, ∃ j, i ≠ j)
    (E : P I → Prop) :
    (∃ H : ProductNarhoop I, ∀ a, LeftIdentity H a ↔ E a) ↔
      admissible (fun a => ¬ E a) := by
  constructor
  · rintro ⟨H, hH⟩
    apply (exact_bad_set_classification i0 distinct _).1
    exact ⟨H, fun a => (bad_iff_not_leftIdentity H a).trans (not_congr (hH a))⟩
  · intro h
    obtain ⟨H, hH⟩ := (exact_bad_set_classification i0 distinct _).2 h
    refine ⟨H, fun a => ?_⟩
    have he := (bad_iff_not_leftIdentity H a).symm.trans (hH a)
    constructor
    · intro hl
      apply Classical.byContradiction
      intro hn
      exact (he.2 hn) hl
    · intro ha
      apply Classical.byContradiction
      intro hn
      exact (he.1 hn) ha

-- No least excluded vector is allowed.  This example rules out the union
-- of coordinate axes as the exact left-identity set on two reverse chains.
theorem no_principal_bad (i0 : I) (distinct : ∀ i : I, ∃ j, i ≠ j) (p : P I) :
    ¬ ∃ H : ProductNarhoop I, ∀ a, bad H a ↔ le p a := by
  intro hh
  have ha := (exact_bad_set_classification i0 distinct (le p)).1 hh
  obtain ⟨r, hr, hpr⟩ := ha.2.2.2 p (le_refl p)
  exact hpr hr

#print axioms original_infinite_multiple_left_identities
#print axioms chain_identities
#print axioms block_res
#print axioms block_meet
#print axioms exact_bad_set_classification
#print axioms no_principal_bad
#print axioms distinguished_unit
#print axioms exact_left_identity_set_classification
end
end NarhoopProductAgent61
