import Std

namespace RepeatedEndpoints17

/-- The rank of a positive label x among distinct labels in the current word. -/
def rank (w : List Nat) (x : Nat) : Nat :=
  (List.range' 1 x).countP (fun k => decide (k ∈ w))

/-- Scan the REVERSED word from the head, so the remaining list is the
    current prefix in chronological order. -/
def reverseCode : List Nat → List Nat
  | [] => []
  | x :: xs => rank (x :: xs) x :: reverseCode xs

theorem rank_mem_equiv (w v : List Nat) (x : Nat)
    (h : ∀ a, a ∈ w ↔ a ∈ v) : rank w x = rank v x := by
  apply List.countP_congr
  intro a _
  simpa using h a

theorem rank_perm (w v : List Nat) (x : Nat) (h : w.Perm v) :
    rank w x = rank v x := rank_mem_equiv w v x (fun _ => h.mem_iff)

theorem rank_le_label (w : List Nat) (x : Nat) : rank w x ≤ x := by
  unfold rank
  simpa using (List.countP_le_length (l := List.range' 1 x)
    (p := fun k => decide (k ∈ w)))

theorem rank_le_length (w : List Nat) (x : Nat) : rank w x ≤ w.length := by
  rw [rank, List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset
  · exact List.Nodup.sublist List.filter_sublist (List.nodup_range' 1)
  · intro a ha
    exact of_decide_eq_true (List.mem_filter.mp ha).2

theorem rank_succ (w : List Nat) (x : Nat) :
    rank w (x + 1) = rank w x + if x + 1 ∈ w then 1 else 0 := by
  simp [rank, List.range'_1_concat, List.countP_append, Nat.add_comm]

theorem rank_mono (w : List Nat) {x y : Nat} (h : x ≤ y) :
    rank w x ≤ rank w y := by
  exact (List.range'_sublist_right.mpr h).countP_le

theorem rank_strict (w : List Nat) {x y : Nat} (h : x < y) (hy : y ∈ w) :
    rank w x < rank w y := by
  cases y with
  | zero => omega
  | succ z =>
    have E := rank_succ w z
    simp only [hy, ite_true] at E
    have H := rank_mono w (x := x) (y := z) (by omega)
    omega

theorem rank_positive (w : List Nat) (x : Nat) (hx : 0 < x) (hm : x ∈ w) :
    0 < rank w x := by
  exact Nat.zero_lt_of_lt (rank_strict w hx hm)

/-- Reversal rank coding is injective within each fixed multiset. -/
theorem reverseCode_injective (w v : List Nat) (hperm : w.Perm v)
    (hc : reverseCode w = reverseCode v) : w = v := by
  induction w generalizing v with
  | nil =>
    have h := hperm.length_eq
    cases v <;> simp_all
  | cons x xs ih =>
    cases v with
    | nil => simp [reverseCode] at hc
    | cons y ys =>
      have eqs : rank (x :: xs) x = rank (y :: ys) y ∧ reverseCode xs = reverseCode ys := by
        simpa [reverseCode] using hc
      have hy : y ∈ x :: xs := hperm.mem_iff.mpr (List.mem_cons_self)
      have hx : x ∈ x :: xs := List.mem_cons_self
      have er := rank_perm (x :: xs) (y :: ys) y hperm
      have hxy : x = y := by
        rcases Nat.lt_trichotomy x y with h | h | h
        · have H := rank_strict (x :: xs) h hy
          omega
        · exact h
        · have H := rank_strict (x :: xs) h hx
          omega
      subst y
      exact congrArg (List.cons x) (ih ys hperm.cons_inv eqs.2)

/-- Every reversed code has the same length and its head is an allowable
    inversion-sequence coordinate for the remaining length. -/
theorem reverseCode_length (w : List Nat) : (reverseCode w).length = w.length := by
  induction w with
  | nil => rfl
  | cons x xs ih => simp [reverseCode, ih]

def coordBound : List Nat → Prop
  | [] => True
  | x :: xs => 0 < x ∧ x ≤ xs.length + 1 ∧ coordBound xs

theorem reverseCode_coordBound (w : List Nat) (hp : ∀ x ∈ w, 0 < x) :
    coordBound (reverseCode w) := by
  induction w with
  | nil => trivial
  | cons x xs ih =>
    simp only [reverseCode, coordBound, reverseCode_length]
    exact ⟨rank_positive _ _ (hp x (List.mem_cons_self)) (List.mem_cons_self),
      rank_le_length _ _, ih (fun a ha => hp a (List.mem_cons_of_mem _ ha))⟩

def coordLe : List Nat → List Nat → Prop
  | [], [] => True
  | x :: xs, y :: ys => x ≤ y ∧ coordLe xs ys
  | _, _ => False

/-- The code is bounded by the original labels coordinate by coordinate. -/
theorem reverseCode_pairwise_le (w : List Nat) :
    coordLe (reverseCode w) w := by
  induction w with
  | nil => trivial
  | cons x xs ih => exact ⟨rank_le_label _ _, ih⟩

theorem rank_full (w : List Nat) (x : Nat)
    (h : ∀ a, 0 < a → a ≤ x → a ∈ w) : rank w x = x := by
  unfold rank
  calc
    _ = (List.range' 1 x).length := by
      apply List.countP_eq_length.mpr
      intro a ha
      have ⟨hl, hu⟩ := List.mem_range'_1.mp ha
      exact decide_eq_true (h a (by omega) (by omega))
    _ = x := List.length_range'

theorem rank_missing (w : List Nat) (x j : Nat)
    (hj : 0 < j) (hjl : j ≤ x) (hm : j ∉ w) : rank w x < x := by
  apply Nat.lt_of_le_of_ne (rank_le_label w x)
  intro he
  have hf : (List.range' 1 x).countP (fun k => decide (k ∈ w)) =
      (List.range' 1 x).length := by simpa [rank] using he
  have h := List.countP_eq_length.mp hf j (List.mem_range'_1.mpr ⟨by omega, by omega⟩)
  exact hm (of_decide_eq_true h)

/-- If all distinct ranks 1..s initially occur, repeatedly reading rank j
    exactly c times exhausts label j. The next code entry cannot be s. -/
theorem exhausted_rank_obstruction (s j c : Nat) (w rest : List Nat)
    (hj : 0 < j) (hjs : j ≤ s)
    (hbounded : ∀ a ∈ w, 0 < a ∧ a ≤ s)
    (hothers : ∀ a, 0 < a → a ≤ s → a ≠ j → a ∈ w)
    (hc : w.count j = c) :
    reverseCode w ≠ List.replicate c j ++ s :: rest := by
  induction c generalizing w with
  | zero =>
    have hm : j ∉ w := List.count_eq_zero.mp hc
    cases w with
    | nil => simp [reverseCode]
    | cons x xs =>
      intro H
      have E : rank (x :: xs) x = s := by simpa [reverseCode] using congrArg List.head? H
      have hx := (hbounded x List.mem_cons_self).2
      have Hlt := rank_missing (x :: xs) s j hj hjs hm
      have Hle := rank_mono (x :: xs) hx
      omega
  | succ c ih =>
    cases w with
    | nil => simp [reverseCode, List.replicate_succ]
    | cons x xs =>
      intro H
      have E : rank (x :: xs) x = j ∧ reverseCode xs = List.replicate c j ++ s :: rest := by
        simpa [reverseCode, List.replicate_succ] using H
      have hm : j ∈ x :: xs := List.count_pos_iff.mp (by omega)
      have hf : rank (x :: xs) x = x := by
        apply rank_full
        intro a ha hal
        by_cases he : a = j
        · simpa [he] using hm
        · exact hothers a ha (Nat.le_trans hal (hbounded x List.mem_cons_self).2) he
      have hxj : x = j := hf.symm.trans E.1
      subst x
      apply ih xs
      · intro a ha
        exact hbounded a (List.mem_cons_of_mem _ ha)
      · intro a ha has hne
        exact (List.mem_cons.mp (hothers a ha has hne)).resolve_left hne
      · rw [List.count_cons_self] at hc
        omega
      · exact E.2

/-- The more general code for partial multiset permutations: process the
    chosen word backwards, retaining the unused slots in the capacity list. -/
def partialCode : List Nat → List Nat → List Nat
  | [], _ => []
  | x :: xs, cap => rank cap x :: partialCode xs (cap.erase x)

def fitsCapacity : List Nat → List Nat → Prop
  | [], _ => True
  | x :: xs, cap => x ∈ cap ∧ fitsCapacity xs (cap.erase x)

theorem partialCode_injective (w v cap : List Nat)
    (hw : fitsCapacity w cap) (hv : fitsCapacity v cap)
    (hc : partialCode w cap = partialCode v cap) : w = v := by
  induction w generalizing v cap with
  | nil => cases v <;> simp_all [partialCode]
  | cons x xs ih =>
    cases v with
    | nil => simp [partialCode] at hc
    | cons y ys =>
      have H : rank cap x = rank cap y ∧
          partialCode xs (cap.erase x) = partialCode ys (cap.erase y) := by
        simpa [partialCode] using hc
      have hx : x ∈ cap := hw.1
      have hy : y ∈ cap := hv.1
      have hxy : x = y := by
        rcases Nat.lt_trichotomy x y with h | h | h
        · have e := rank_strict cap h hy
          omega
        · exact h
        · have e := rank_strict cap h hx
          omega
      subst y
      exact congrArg (List.cons x) (ih ys (cap.erase x) hw.2 hv.2 H.2)

def coordBoundWith (r : Nat) : List Nat → Prop
  | [] => True
  | x :: xs => 0 < x ∧ x ≤ r + xs.length ∧ coordBoundWith r xs

theorem partialCode_length (w cap : List Nat) : (partialCode w cap).length = w.length := by
  induction w generalizing cap with
  | nil => rfl
  | cons x xs ih => simp [partialCode, ih]

theorem partialCode_bounds (w cap : List Nat) (r : Nat)
    (hcap : cap.length + 1 = w.length + r)
    (hw : fitsCapacity w cap) (hp : ∀ a ∈ cap, 0 < a) :
    coordBoundWith r (partialCode w cap) ∧ coordLe (partialCode w cap) w := by
  induction w generalizing cap with
  | nil => trivial
  | cons x xs ih =>
    have he := List.length_erase_of_mem hw.1
    have hl : 0 < cap.length := by
      cases cap with
      | nil => simp [fitsCapacity] at hw
      | cons a as => simp
    have H := ih (cap.erase x) (by simp at hcap; omega) hw.2
      (fun a ha => hp a (List.mem_of_mem_erase ha))
    constructor
    · simp only [partialCode, coordBoundWith, partialCode_length]
      have hr := rank_le_length cap x
      exact ⟨rank_positive _ _ (hp x hw.1) hw.1, by simp at hcap; omega, H.1⟩
    · exact ⟨rank_le_label _ _, H.2⟩

/-- The same exhaustion witness for arbitrary surplus capacity, without a
    requirement that the selected word uses the full multiset. -/
theorem partialCode_exhaustion (s j c : Nat) (w cap rest : List Nat)
    (hj : 0 < j) (hjs : j ≤ s)
    (hbounded : ∀ a ∈ cap, 0 < a ∧ a ≤ s)
    (hothers : ∀ a, 0 < a → a ≤ s → a ≠ j → a ∈ cap)
    (hc : cap.count j = c) (hw : fitsCapacity w cap) :
    partialCode w cap ≠ List.replicate c j ++ s :: rest := by
  induction c generalizing w cap with
  | zero =>
    have hm : j ∉ cap := List.count_eq_zero.mp hc
    cases w with
    | nil => simp [partialCode]
    | cons x xs =>
      intro H
      have E : rank cap x = s := by simpa [partialCode] using congrArg List.head? H
      have hx := (hbounded x hw.1).2
      have Hlt := rank_missing cap s j hj hjs hm
      have Hle := rank_mono cap hx
      omega
  | succ c ih =>
    cases w with
    | nil => simp [partialCode, List.replicate_succ]
    | cons x xs =>
      intro H
      have E : rank cap x = j ∧ partialCode xs (cap.erase x) = List.replicate c j ++ s :: rest := by
        simpa [partialCode, List.replicate_succ] using H
      have hm : j ∈ cap := List.count_pos_iff.mp (by omega)
      have hf : rank cap x = x := by
        apply rank_full
        intro a ha hal
        by_cases he : a = j
        · simpa [he] using hm
        · exact hothers a ha (Nat.le_trans hal (hbounded x hw.1).2) he
      have hxj : x = j := hf.symm.trans E.1
      subst x
      apply ih xs (cap.erase j)
      · intro a ha
        exact hbounded a (List.mem_of_mem_erase ha)
      · intro a ha has hne
        exact (List.mem_erase_of_ne hne).mpr (hothers a ha has hne)
      · rw [List.count_erase_self, hc]
        omega
      · exact hw.2
      · exact E.2

#print axioms reverseCode_injective
#print axioms reverseCode_coordBound
#print axioms reverseCode_pairwise_le
#print axioms exhausted_rank_obstruction
#print axioms partialCode_injective
#print axioms partialCode_bounds
#print axioms partialCode_exhaustion

end RepeatedEndpoints17
