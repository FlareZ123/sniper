import Std

namespace BaxterMaskCritic

/-- An increasing selection of all n occupied positions must be the identity.
    No pigeonhole or enumeration axiom is needed. -/
theorem increasing_bounded_identity (n : Nat) (f : Nat → Nat)
    (hb : ∀ i, i < n → f i < n)
    (hi : ∀ i j, i < j → j < n → f i < f j) :
    ∀ i, i < n → f i = i := by
  have lower : ∀ i, i < n → i ≤ f i := by
    intro i
    induction i with
    | zero => omega
    | succ i ih =>
      intro hin
      have h := ih (by omega)
      have h' := hi i (i+1) (by omega) hin
      omega
  have rise : ∀ d i, i+d < n → f i+d ≤ f (i+d) := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      intro i hd
      have h := ih i (by omega)
      have h' := hi (i+d) (i+d+1) (by omega) (by omega)
      have he : i + (d+1) = i+d+1 := by omega
      rw [he]
      omega
  intro i hin
  have h := rise (n-1-i) i (by omega)
  have h' := hb (i+(n-1-i)) (by omega)
  have hl := lower i hin
  omega

/-- A pattern of length n is represented by its row rank function on [0,n).
    These conditions are exactly the permutation conditions. -/
def PermRank (n : Nat) (p : Nat → Nat) : Prop :=
  (∀ i, i < n → p i < n) ∧
  (∀ i j, i < n → j < n → p i = p j → i = j) ∧
  (∀ r, r < n → ∃ i, i < n ∧ p i = r)

/-- On a rectangle with all n rows used, order-isomorphism with a rank
    permutation is equality of row ranks. -/
theorem order_isomorphic_eq (n : Nat) (p w : Nat → Nat)
    (hp : PermRank n p) (hw : ∀ i, i < n → w i < n)
    (ord : ∀ i j, i < n → j < n → (p i < p j ↔ w i < w j)) :
    ∀ i, i < n → p i = w i := by
  classical
  let inv : Nat → Nat := fun r => if hr : r < n then Classical.choose (hp.2.2 r hr) else 0
  have inv_spec : ∀ r, r < n → inv r < n ∧ p (inv r) = r := by
    intro r hr
    simp only [inv, dite_eq_left hr]
    exact Classical.choose_spec (hp.2.2 r hr)
  have h := increasing_bounded_identity n (fun r => w (inv r))
    (fun r hr => hw _ (inv_spec r hr).1)
    (by
      intro r s hrs hsn
      have hrn : r < n := by omega
      have h1 := inv_spec r hrn
      have h2 := inv_spec s hsn
      apply (ord _ _ h1.1 h2.1).mp
      omega)
  intro i hi
  have hpi := hp.1 i hi
  have hv := inv_spec (p i) hpi
  have he : inv (p i) = i := hp.2.1 _ _ hv.1 hi hv.2
  have hid := h (p i) hpi
  rw [he] at hid
  exact hid.symm

/-- Occupied columns in the n by (n+1) rectangle, with a single spacer
    after occupied position t (all indices zero based). -/
def col (t i : Nat) : Nat := i + if t < i then 1 else 0

theorem col_adjacent_iff (t i : Nat) : col t (i+1) = col t i + 1 ↔ i ≠ t := by
  unfold col
  by_cases h : i < t
  · have h1 : ¬ t < i := by omega
    have h2 : ¬ t < i+1 := by omega
    simp [h1,h2]; omega
  · by_cases he : i = t
    · subst t
      simp
    · have h1 : t < i := by omega
      have h2 : t < i+1 := by omega
      simp [h1,h2,he]

/-- Literal occurrence in a full-row one-spacer rectangle.
    f selects occupied columns, so no selected position can be blank.
    The board corner is automatic in this rectangle. -/
def Occ (n t : Nat) (mask : Nat → Bool) (p w : Nat → Nat) : Prop :=
  ∃ f : Nat → Nat,
    (∀ i, i < n → f i < n) ∧
    (∀ i j, i < j → j < n → f i < f j) ∧
    (∀ i j, i < n → j < n → (p i < p j ↔ w (f i) < w (f j))) ∧
    (∀ i, i+1 < n → mask i = true → col t (f (i+1)) = col t (f i) + 1)

theorem occurrence_iff (n t : Nat) (ht : t+1 < n) (mask : Nat → Bool)
    (p w : Nat → Nat) (hp : PermRank n p) (hw : ∀ i, i < n → w i < n) :
    Occ n t mask p w ↔ (mask t = false ∧ ∀ i, i < n → p i = w i) := by
  constructor
  · rintro ⟨f,hb,hi,ho,ha⟩
    have hid := increasing_bounded_identity n f hb hi
    have hfalse : mask t = false := by
      cases hm : mask t with
      | false => rfl
      | true =>
        have h := ha t ht hm
        rw [hid t (by omega),hid (t+1) ht] at h
        have := (col_adjacent_iff t t).mp h
        contradiction
    refine ⟨hfalse, order_isomorphic_eq n p w hp hw ?_⟩
    intro i j hin hjn
    simpa [hid i hin,hid j hjn] using ho i j hin hjn
  · rintro ⟨hm,he⟩
    refine ⟨id,by simp,by intro i j hij _; exact hij,?_,?_⟩
    · intro i j hin hjn
      simp [he i hin,he j hjn]
    · intro i hin hi
      apply (col_adjacent_iff t i).mpr
      intro e
      subst i
      simp [hm] at hi

/-- General finite enumeration count: deleting the one matching row word
    from a duplicate-free enumeration removes exactly one entry. -/
theorem filter_ne_erase {α : Type} [BEq α] [LawfulBEq α] (p : α) (xs : List α)
    (hn : xs.Nodup) : xs.filter (fun x => !(x == p)) = xs.erase p := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have h := List.nodup_cons.mp hn
    by_cases he : a = p
    · subst a
      simp only [List.filter_cons, beq_self_eq_true, Bool.not_true, Bool.false_eq_true, ↓reduceIte,
        List.erase_cons_head]
      apply List.filter_eq_self.mpr
      intro x hx
      have hne : x ≠ p := by
        intro e
        subst x
        exact h.1 hx
      simpa using hne
    · have hb : (a == p) = false := by simpa using he
      rw [List.erase_cons_tail (a := p) (b := a) (by simp [hb])]
      simp [hb,ih h.2]

/-- Count contrast on any duplicate-free exhaustive rank-permutation list,
    using an arbitrary list representation of the matching rank word. -/
theorem mask_count_contrast {α : Type} [BEq α] [LawfulBEq α] (p : α) (xs : List α)
    (hn : xs.Nodup) (hp : p ∈ xs) :
    (xs.filter (fun _ => true)).length = xs.length ∧
    (xs.filter (fun x => !(x == p))).length = xs.length-1 ∧
    (xs.filter (fun _ => true)).length ≠ (xs.filter (fun x => !(x == p))).length := by
  have h : (xs.filter (fun x => !(x == p))).length = xs.length-1 := by
    rw [filter_ne_erase p xs hn,List.length_erase_of_mem hp]
  have hpos : 0 < xs.length := List.length_pos_of_mem hp
  have hall : xs.filter (fun _ => true) = xs := List.filter_eq_self.mpr (by simp)
  rw [hall,h]
  omega

/-- The list of rows after deleting the specified blank is a permutation
    of the n row ranks. -/
def rank (w : List Nat) (i : Nat) : Nat := w.getD i 0

theorem perm_rank (n : Nat) (w : List Nat) (hw : w.Perm (List.range n)) :
    PermRank n (rank w) := by
  have hl : w.length = n := by simpa using hw.length_eq
  have hd : w.Nodup := hw.nodup_iff.mpr List.nodup_range
  refine ⟨?_,?_,?_⟩
  · intro i hi
    have hi' : i < w.length := by omega
    have hm := List.getElem_mem hi'
    have hb := List.mem_range.mp (hw.mem_iff.mp hm)
    simpa [rank,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi'] using hb
  · intro i j hi hj he
    have hi' : i < w.length := by omega
    have hj' : j < w.length := by omega
    have he' : w[i] = w[j] := by
      simpa [rank,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi',List.getElem?_eq_getElem hj'] using he
    exact (List.Nodup.getElem_inj hd).mp he'
  · intro r hr
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem (hw.mem_iff.mpr (List.mem_range.mpr hr))
    refine ⟨i,by omega,?_⟩
    simpa [rank,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi] using he

theorem rank_eq_list (n : Nat) (p w : List Nat) (hp : p.length = n) (hw : w.length = n) :
    (∀ i, i < n → rank p i = rank w i) ↔ p = w := by
  constructor
  · intro h
    apply List.ext_getElem (by omega)
    intro i hi hj
    simpa [rank,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,List.getElem?_eq_getElem hj] using h i (by omega)
  · intro h
    subst w
    simp

theorem list_occurrence_iff (n t : Nat) (ht : t+1 < n) (mask : Nat → Bool)
    (p w : List Nat) (hp : p.Perm (List.range n)) (hw : w.Perm (List.range n)) :
    Occ n t mask (rank p) (rank w) ↔ (mask t = false ∧ p = w) := by
  rw [occurrence_iff n t ht mask _ _ (perm_rank n p hp) (perm_rank n w hw).1,
    rank_eq_list n p w (by simpa using hp.length_eq) (by simpa using hw.length_eq)]

noncomputable def avoiding (n t : Nat) (mask : Nat → Bool) (p : List Nat)
    (xs : List (List Nat)) : List (List Nat) := by
  classical
  exact xs.filter (fun w => decide (¬ Occ n t mask (rank p) (rank w)))

/-- The actual two-pattern theorem, for every duplicate-free complete
    enumeration of the fixed-empty-set rectangle's fillings. -/
theorem distinct_mask_counts (n t : Nat) (ht : t+1 < n)
    (m1 m2 : Nat → Bool) (h1 : m1 t = true) (h2 : m2 t = false)
    (p q : List Nat) (hp : p.Perm (List.range n)) (hq : q.Perm (List.range n))
    (xs : List (List Nat)) (hn : xs.Nodup)
    (hfull : ∀ w, w ∈ xs ↔ w.Perm (List.range n)) :
    (avoiding n t m1 p xs).length = xs.length ∧
    (avoiding n t m2 q xs).length = xs.length-1 ∧
    (avoiding n t m1 p xs).length ≠ (avoiding n t m2 q xs).length := by
  classical
  have ha : avoiding n t m1 p xs = xs.filter (fun _ => true) := by
    unfold avoiding
    apply List.filter_congr
    intro w hw
    have he := list_occurrence_iff n t ht m1 p w hp ((hfull w).mp hw)
    simp [he,h1]
  have hb : avoiding n t m2 q xs = xs.filter (fun w => !(w == q)) := by
    unfold avoiding
    apply List.filter_congr
    intro w hw
    have he := list_occurrence_iff n t ht m2 q w hq ((hfull w).mp hw)
    by_cases hwq : w = q
    · subst w
      simp [he,h2]
    · have hqw : q ≠ w := Ne.symm hwq
      simp [he,h2,hwq,hqw]
  rw [ha,hb]
  exact mask_count_contrast q xs hn ((hfull q).mpr hq)

#print axioms increasing_bounded_identity
#print axioms order_isomorphic_eq
#print axioms occurrence_iff
#print axioms mask_count_contrast
#print axioms list_occurrence_iff
#print axioms distinct_mask_counts
end BaxterMaskCritic
