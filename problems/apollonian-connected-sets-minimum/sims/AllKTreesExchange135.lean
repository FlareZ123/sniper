import Std

/-! Abstract all-cardinality central-clique exchange.  Root and branch choices
are predicates; no finite enumeration is used.  The finite-list theorem at the
end verifies the cardinality accounting separately. -/
namespace AllKTreesExchange135

structure Choice (R I : Type) where
  root : R → Prop
  left : I → Prop

structure Data (R I : Type) where
  H : R → Prop
  reserved : R → Prop
  W : I → Prop
  f : I → R
  reserved_sub : ∀ r, reserved r → H r
  f_H : ∀ i, W i → H (f i)
  f_not_reserved : ∀ i, W i → ¬ reserved (f i)
  f_inj : ∀ i j, W i → W j → f i = f j → i = j

variable {R I : Type} (d : Data R I)

def meetsH (c : Choice R I) : Prop := ∃ r, c.root r ∧ d.H r
def meetsR (c : Choice R I) : Prop := ∃ r, c.root r ∧ d.reserved r
def meetsW (c : Choice R I) : Prop := ∃ i, c.left i ∧ d.W i

def valid (c : Choice R I) : Prop :=
  (∃ r, c.root r) ∧ (meetsW d c ∨ meetsR d c)

def exchanged (c : Choice R I) : Choice R I where
  root r := c.root r ∨ ∃ i, c.left i ∧ d.W i ∧ d.f i = r
  left i := c.left i ∧ ¬ d.W i

noncomputable def image (c : Choice R I) : Choice R I :=
  open Classical in if meetsH d c then c else exchanged d c

theorem root_grows (c : Choice R I) (r : R) (h : c.root r) :
    (image d c).root r := by
  classical
  by_cases hc : meetsH d c
  · simpa [image, hc] using h
  · simpa [image, hc] using (show (exchanged d c).root r from Or.inl h)

theorem reserved_implies_H (c : Choice R I) : meetsR d c → meetsH d c := by
  rintro ⟨r, hr, hR⟩
  exact ⟨r, hr, d.reserved_sub r hR⟩

theorem no_W_after_exchange (c : Choice R I) : ¬ meetsW d (exchanged d c) := by
  rintro ⟨i, ⟨_, hn⟩, hw⟩
  exact hn hw

theorem no_R_after_exchange (c : Choice R I) (hc : ¬ meetsH d c) :
    ¬ meetsR d (exchanged d c) := by
  rintro ⟨r, hr, hR⟩
  rcases hr with hroot | ⟨i, _, hw, he⟩
  · exact hc ⟨r, hroot, d.reserved_sub r hR⟩
  · exact d.f_not_reserved i hw (he ▸ hR)

theorem H_after_exchange (c : Choice R I) (hv : valid d c)
    (hc : ¬ meetsH d c) : meetsH d (exchanged d c) := by
  rcases hv.2 with ⟨i, hi, hw⟩ | hR
  · exact ⟨d.f i, Or.inr ⟨i, hi, hw, rfl⟩, d.f_H i hw⟩
  · exact False.elim (hc (reserved_implies_H d c hR))

theorem exchange_root_inverse (c : Choice R I) (hc : ¬ meetsH d c) (r : R) :
    c.root r ↔ (exchanged d c).root r ∧ ¬ d.H r := by
  constructor
  · intro hr
    exact ⟨Or.inl hr, fun hh => hc ⟨r, hr, hh⟩⟩
  · rintro ⟨hr, hn⟩
    rcases hr with hroot | ⟨i, _, hw, he⟩
    · exact hroot
    · exact False.elim (hn (he ▸ d.f_H i hw))

theorem exchange_left_inverse_outside (c : Choice R I) (i : I) (hi : ¬ d.W i) :
    c.left i ↔ (exchanged d c).left i := by
  exact ⟨fun h => ⟨h, hi⟩, fun h => h.1⟩

theorem exchange_left_inverse_inside (c : Choice R I) (hc : ¬ meetsH d c)
    (i : I) (hi : d.W i) : c.left i ↔ (exchanged d c).root (d.f i) := by
  constructor
  · intro h
    exact Or.inr ⟨i, h, hi, rfl⟩
  · intro h
    rcases h with hr | ⟨j, hj, hjw, he⟩
    · exact False.elim (hc ⟨d.f i, hr, d.f_H i hi⟩)
    · have hji := d.f_inj j i hjw hi he
      simpa [hji] using hj

theorem choice_ext (c e : Choice R I)
    (hr : ∀ r, c.root r ↔ e.root r) (hi : ∀ i, c.left i ↔ e.left i) : c = e := by
  cases c with
  | mk cr ci =>
    cases e with
    | mk er ei =>
      have h1 : cr = er := funext (fun r => propext (hr r))
      have h2 : ci = ei := funext (fun i => propext (hi i))
      cases h1; cases h2; rfl

theorem exchanged_injective (c e : Choice R I) (hc : ¬ meetsH d c)
    (he : ¬ meetsH d e) (h : exchanged d c = exchanged d e) : c = e := by
  classical
  apply choice_ext
  · intro r
    rw [exchange_root_inverse d c hc r, exchange_root_inverse d e he r, h]
  · intro i
    by_cases hw : d.W i
    · rw [exchange_left_inverse_inside d c hc i hw,
          exchange_left_inverse_inside d e he i hw, h]
    · rw [exchange_left_inverse_outside d c i hw,
          exchange_left_inverse_outside d e i hw, h]

theorem identity_exchange_disjoint (c e : Choice R I) (hv : valid d c)
    (he : ¬ meetsH d e) : c ≠ exchanged d e := by
  intro h
  rcases hv.2 with hw | hr
  · exact no_W_after_exchange d e (h ▸ hw)
  · exact no_R_after_exchange d e he (h ▸ hr)

theorem image_injective (c e : Choice R I) (hc : valid d c) (he : valid d e)
    (h : image d c = image d e) : c = e := by
  classical
  by_cases cH : meetsH d c <;> by_cases eH : meetsH d e
  · simpa [image, cH, eH] using h
  · exact False.elim (identity_exchange_disjoint d c e hc eH (by simpa [image, cH, eH] using h))
  · exact False.elim (identity_exchange_disjoint d e c he cH (by simpa [image, cH, eH] using h.symm))
  · exact exchanged_injective d c e cH eH (by simpa [image, cH, eH] using h)

def singletonChoice (r : R) : Choice R I where
  root v := v = r
  left _ := False

theorem missing_singleton (r : R) (hH : d.H r) (hnR : ¬ d.reserved r)
    (c : Choice R I) (hc : valid d c) : image d c ≠ singletonChoice r := by
  classical
  intro h
  by_cases cH : meetsH d c
  · have hh : c = singletonChoice r := by simpa [image, cH] using h
    rcases hc.2 with hw | hr
    · rcases hw with ⟨i, hi, _⟩
      rw [hh] at hi
      exact hi
    · rcases hr with ⟨v, hv, hvr⟩
      rw [hh] at hv
      have hv' : v = r := hv
      exact hnR (hv' ▸ hvr)
  · have hh : exchanged d c = singletonChoice r := by simpa [image, cH] using h
    rcases hc.1 with ⟨v, hv⟩
    have hnv : ¬ d.H v := fun hvH => cH ⟨v, hv, hvH⟩
    have hvr : (exchanged d c).root v := Or.inl hv
    rw [hh] at hvr
    have hv' : v = r := hvr
    exact hnv (hv'.symm ▸ hH)

-- Distinct high ranks sorted increasingly dominate their zero-based index.
theorem sorted_rank_lower_base (xs : List Nat) (base : Nat)
    (hb : ∀ a ∈ xs, base ≤ a) (hs : xs.Pairwise (· < ·))
    (i : Nat) (hi : i < xs.length) : base+i ≤ xs[i] := by
  induction xs generalizing base i with
  | nil => simp at hi
  | cons a xs ih =>
    cases i with
    | zero => simpa using hb a (by simp)
    | succ i =>
      simp only [List.length_cons, Nat.succ_lt_succ_iff] at hi
      have hp := List.pairwise_cons.mp hs
      have ha := hb a (by simp)
      have hb' : ∀ x ∈ xs, base+1 ≤ x := by
        intro x hx
        have h := hp.1 x hx
        omega
      have h := ih (base+1) hb' hp.2 i hi
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

theorem sorted_rank_lower (xs : List Nat) (hs : xs.Pairwise (· < ·))
    (i : Nat) (hi : i < xs.length) : i ≤ xs[i] := by
  simpa using sorted_rank_lower_base xs 0 (fun _ _ => Nat.zero_le _) hs i hi

theorem sorted_orientation_rank_bound (xs : List Nat) (hs : xs.Pairwise (· < ·))
    (m i : Nat) (hi : i < xs.length) : m+i ≤ m+xs[i] := by
  have h := sorted_rank_lower xs hs i hi
  omega

theorem reserve_cardinality (k m j : Nat) (_hj : 1 ≤ j) (hjk : j ≤ k) :
    min m (k-j+1) + (k+1-(m+j)) = k-j+1 := by
  -- the reserved cardinality is (k+1)-(m+j), with truncated subtraction
  omega


-- First-block truncation and seam/reserve arithmetic.
theorem truncated_attachment (p r m i : Nat) (h : min p m = min r m)
    (hi : i ≤ m) : (i ≤ p ↔ i ≤ r) := by omega

theorem reserve_subset_arithmetic (r q m j : Nat)
    (h : r ≤ m+q) (hr : m+j ≤ r) : j ≤ q := by omega

theorem seam_hits_terminal_block (m k j a : Nat) (ha : 1 ≤ a) (_ham : a ≤ m)
    (_hj : 1 ≤ j) (hjk : j ≤ k) (hgap : m+j ≤ a+k) :
    m-min m (k-j+1) < a := by omega

theorem seam_first_with_empty_block (r k m j : Nat) (hr : r ≤ k)
    (hfirst : m+j ≤ r) : j ≤ k := by omega

-- Finite list representation: exchange is a disjoint move, not duplication.
def listChoice (xs : List R) (ys : List I) : Choice R I where
  root r := r ∈ xs
  left i := i ∈ ys

theorem filter_partition_length (p : I → Bool) (ys : List I) :
    (ys.filter p).length + (ys.filter (fun i => !p i)).length = ys.length := by
  induction ys with
  | nil => simp
  | cons a ys ih =>
    cases h : p a <;> simp [h] at * <;> omega

theorem map_nodup_of_on (f : I → R) (ys : List I) (hn : ys.Nodup)
    (hf : ∀ i ∈ ys, ∀ j ∈ ys, f i = f j → i = j) : (ys.map f).Nodup := by
  induction ys with
  | nil => simp
  | cons a ys ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      rcases List.mem_map.mp hm with ⟨b, hb, he⟩
      have hab := hf b (by simp [hb]) a (by simp) he
      exact hn.1 (hab ▸ hb)
    · exact ih hn.2 (fun i hi j hj he => hf i (by simp [hi]) j (by simp [hj]) he)

noncomputable def movedList (ys : List I) : List I :=
  open Classical in ys.filter (fun i => decide (d.W i))
noncomputable def retainedList (ys : List I) : List I :=
  open Classical in ys.filter (fun i => !decide (d.W i))

-- Predicate exchange agrees exactly with appending moved vertices and filtering.
theorem list_exchange_repr (xs : List R) (ys : List I) :
    listChoice (xs ++ (movedList d ys).map d.f) (retainedList d ys)
      = exchanged d (listChoice xs ys) := by
  classical
  apply choice_ext
  · intro r
    simp [listChoice, exchanged, movedList, List.mem_map, and_assoc]
  · intro i
    simp [listChoice, exchanged, retainedList]

theorem exchange_list_size (xs : List R) (ys : List I) :
    (xs ++ (movedList d ys).map d.f).length + (retainedList d ys).length
      = xs.length + ys.length := by
  classical
  have h := filter_partition_length (fun i => decide (d.W i)) ys
  simp [movedList, retainedList] at *
  omega

theorem exchange_list_nodup (xs : List R) (ys : List I)
    (hx : xs.Nodup) (hy : ys.Nodup)
    (hmiss : ¬ meetsH d (listChoice xs ys)) :
    (xs ++ (movedList d ys).map d.f).Nodup ∧ (retainedList d ys).Nodup := by
  classical
  have hm : (movedList d ys).Nodup := by
    unfold movedList
    exact hy.sublist (List.filter_sublist ..)
  have hmap : ((movedList d ys).map d.f).Nodup := by
    apply map_nodup_of_on d.f _ hm
    intro i hi j hj he
    have hi' : d.W i := by simpa [movedList] using (List.mem_filter.mp hi).2
    have hj' : d.W j := by simpa [movedList] using (List.mem_filter.mp hj).2
    exact d.f_inj i j hi' hj' he
  constructor
  · apply List.nodup_append.mpr
    refine ⟨hx, hmap, ?_⟩
    intro a ha b hb he
    rcases List.mem_map.mp hb with ⟨i, hi, hfi⟩
    have hi' : d.W i := by simpa [movedList] using (List.mem_filter.mp hi).2
    exact hmiss ⟨a, ha, (hfi.trans he.symm) ▸ d.f_H i hi'⟩
  · unfold retainedList
    exact hy.sublist (List.filter_sublist ..)

-- Single-child orientation: shift ranks below h, keep those above h.
def shiftedRank (h j : Nat) : Nat := if j < h then j+1 else j

theorem single_child_unselected_center (h j t : Nat)
    (hfirst : t+1 ≤ shiftedRank h j) : t ≤ j := by
  unfold shiftedRank at hfirst
  split at hfirst <;> omega

theorem single_child_exchange_rank (h j t : Nat) (htj : j < t) (hth : h < t) :
    shiftedRank h (max j t) = t ∧ ¬ (t+1 ≤ shiftedRank h (max j t)) := by
  have hm : max j t = t := Nat.max_eq_right (by omega)
  simp [hm, shiftedRank, show ¬ t < h by omega]

-- Replacing one child and retaining other coordinates is injective when only
-- the face's root mask is modified and the replacement map is injective.
theorem lift_injective {A B C : Type} (f : A → B) (hf : Function.Injective f) :
    Function.Injective (fun x : A × C => (f x.1, x.2)) := by
  intro x y he
  apply Prod.ext
  · exact hf (congrArg Prod.fst he)
  · exact congrArg (fun z : B × C => z.2) he

#print axioms image_injective
#print axioms root_grows
#print axioms H_after_exchange
#print axioms missing_singleton
#print axioms sorted_orientation_rank_bound
#print axioms reserve_cardinality
#print axioms seam_hits_terminal_block
#print axioms list_exchange_repr
#print axioms exchange_list_size
#print axioms exchange_list_nodup
#print axioms single_child_unselected_center
#print axioms single_child_exchange_rank
#print axioms lift_injective
end AllKTreesExchange135
