import Std

namespace LocalPeeling15

attribute [-simp] List.contains_eq_mem
set_option linter.unusedSimpArgs false

structure Rect where
  row : Nat → Bool
  col : Nat → Bool

abbrev Matrix := Nat → Nat → Bool

def rowLoad (rs : List Rect) (x : Nat) : Nat := rs.countP (fun r => r.row x)
def colLoad (rs : List Rect) (y : Nat) : Nat := rs.countP (fun r => r.col y)
def pairCount (rs : List Rect) (x y : Nat) : Nat := rs.countP (fun r => r.row x && r.col y)

def Valid (M : Matrix) (A B : List Nat) (rs : List Rect) : Prop :=
  (∀ x y, pairCount rs x y = if A.contains x && B.contains y && M x y then 1 else 0) ∧
  (∀ x, A.contains x = false → rowLoad rs x = 0) ∧
  (∀ y, B.contains y = false → colLoad rs y = 0)

def Bound (rs : List Rect) (T : Nat) : Prop :=
  (∀ x, rowLoad rs x ≤ T) ∧ (∀ y, colLoad rs y ≤ T)

def HasPart (M : Matrix) (A B : List Nat) (T : Nat) : Prop :=
  ∃ rs : List Rect, Valid M A B rs ∧ Bound rs T

def restrictRect (A B : List Nat) (r : Rect) : Rect :=
  ⟨fun x => A.contains x && r.row x, fun y => B.contains y && r.col y⟩

def restrictPart (A B : List Nat) (rs : List Rect) : List Rect :=
  rs.map (restrictRect A B)

theorem row_restrict (A B : List Nat) (rs : List Rect) (x : Nat) :
    rowLoad (restrictPart A B rs) x = if A.contains x then rowLoad rs x else 0 := by
  cases hx : A.contains x <;> simp [rowLoad, restrictPart, restrictRect, List.countP_map, Function.comp_def, hx]

theorem col_restrict (A B : List Nat) (rs : List Rect) (y : Nat) :
    colLoad (restrictPart A B rs) y = if B.contains y then colLoad rs y else 0 := by
  cases hy : B.contains y <;> simp [colLoad, restrictPart, restrictRect, List.countP_map, Function.comp_def, hy]

theorem pair_restrict (A B : List Nat) (rs : List Rect) (x y : Nat) :
    pairCount (restrictPart A B rs) x y =
      if A.contains x && B.contains y then pairCount rs x y else 0 := by
  cases hx : A.contains x <;> cases hy : B.contains y <;>
    simp [pairCount, restrictPart, restrictRect, List.countP_map, Function.comp_def, hx, hy]

theorem valid_restrict {M : Matrix} {A B A' B' : List Nat} {rs : List Rect}
    (hv : Valid M A B rs)
    (ha : ∀ x, A'.contains x = true → A.contains x = true)
    (hb : ∀ y, B'.contains y = true → B.contains y = true) :
    Valid M A' B' (restrictPart A' B' rs) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y
    rw [pair_restrict]
    cases hx : A'.contains x <;> cases hy : B'.contains y <;> simp [hx, hy]
    rw [hv.1 x y, ha x hx, hb y hy]
    simp
  · intro x hx
    simp [row_restrict, hx]
  · intro y hy
    simp [col_restrict, hy]

def good (A : List Nat) (f : Nat → Nat) (T : Nat) : List Nat :=
  A.filter (fun x => decide (f x ≤ T))
def bad (A : List Nat) (f : Nat → Nat) (T : Nat) : List Nat :=
  A.filter (fun x => decide (T < f x))

theorem contains_good (A : List Nat) (f : Nat → Nat) (T x : Nat) :
    (good A f T).contains x = (A.contains x && decide (f x ≤ T)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.contains_iff_mem, good, List.mem_filter, Bool.and_eq_true, decide_eq_true_eq]

theorem contains_bad (A : List Nat) (f : Nat → Nat) (T x : Nat) :
    (bad A f T).contains x = (A.contains x && decide (T < f x)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.contains_iff_mem, bad, List.mem_filter, Bool.and_eq_true, decide_eq_true_eq]

theorem markov_list (A : List Nat) (f : Nat → Nat) (T : Nat) :
    (bad A f T).length * T ≤ (A.map f).sum := by
  induction A with
  | nil => simp [bad]
  | cons a A ih =>
    by_cases h : T < f a
    · simp [bad, h, Nat.succ_mul] at ih ⊢
      omega
    · simp [bad, h] at ih ⊢
      omega

theorem sum_ge_of_mem (A : List Nat) (f : Nat → Nat) (x : Nat) (hx : x ∈ A) :
    f x ≤ (A.map f).sum := by
  induction A with
  | nil => simp at hx
  | cons a A ih =>
    simp only [List.mem_cons] at hx
    simp only [List.map_cons, List.sum_cons]
    rcases hx with h | h
    · subst a
      omega
    · have := ih h
      omega

theorem bad_size (A : List Nat) (f : Nat → Nat) (C h : Nat) (hc : 0 < C)
    (hs : (A.map f).sum ≤ (C * 4^h) * A.length) :
    4096 * (bad A f (4096 * (C * 4^h))).length ≤ A.length := by
  have hz := Nat.le_trans (markov_list A f (4096 * (C * 4^h))) hs
  have hp : 0 < C * 4^h := Nat.mul_pos hc (Nat.pow_pos (by decide))
  apply Nat.le_of_mul_le_mul_right (c := C * 4^h) _ hp
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hz

theorem child_product_left {p q p' h : Nat}
    (hb : 4096 * p' ≤ p) (hp : p * q ≤ 4096^(h+1)) :
    p' * q ≤ 4096^h := by
  have hz := Nat.mul_le_mul_right q hb
  have ht : 4096 * (p' * q) ≤ 4096 * 4096^h := by
    rw [← Nat.mul_assoc]
    exact Nat.le_trans hz (by simpa [Nat.pow_succ, Nat.mul_comm] using hp)
  exact Nat.le_of_mul_le_mul_left ht (by decide)

theorem child_product_right {p q q' h : Nat}
    (hb : 4096 * q' ≤ q) (hp : p * q ≤ 4096^(h+1)) :
    p * q' ≤ 4096^h := by
  have := child_product_left (p:=q) (q:=p) (p':=q') (h:=h) hb (by simpa [Nat.mul_comm] using hp)
  simpa [Nat.mul_comm] using this

theorem good_good {M : Matrix} {A B : List Nat} {rs : List Rect} {T : Nat}
    (hv : Valid M A B rs) :
    HasPart M (good A (rowLoad rs) T) (good B (colLoad rs) T) T := by
  refine ⟨restrictPart (good A (rowLoad rs) T) (good B (colLoad rs) T) rs, valid_restrict hv ?_ ?_, ?_⟩
  · intro x hx
    rw [contains_good] at hx
    exact (Bool.and_eq_true_iff.mp hx).1
  · intro y hy
    rw [contains_good] at hy
    exact (Bool.and_eq_true_iff.mp hy).1
  · constructor
    · intro x
      rw [row_restrict]
      cases hx : (good A (rowLoad rs) T).contains x with
      | false => simp
      | true =>
        simp only [Bool.true_eq, ite_true]
        rw [contains_good] at hx
        exact of_decide_eq_true (Bool.and_eq_true_iff.mp hx).2
    · intro y
      rw [col_restrict]
      cases hy : (good B (colLoad rs) T).contains y with
      | false => simp
      | true =>
        simp only [Bool.true_eq, ite_true]
        rw [contains_good] at hy
        exact of_decide_eq_true (Bool.and_eq_true_iff.mp hy).2

-- Four blocks are pair-disjoint. A vertex belongs to only two of them.
theorem merge_four {M : Matrix} {A B : List Nat} {f g : Nat → Nat} {T L : Nat}
    (h00 : HasPart M (good A f T) (good B g T) T)
    (h01 : HasPart M (good A f T) (bad B g T) L)
    (h10 : HasPart M (bad A f T) (good B g T) L)
    (h11 : HasPart M (bad A f T) (bad B g T) L) :
    HasPart M A B (T + 2*L) := by
  obtain ⟨r00, v00, b00⟩ := h00
  obtain ⟨r01, v01, b01⟩ := h01
  obtain ⟨r10, v10, b10⟩ := h10
  obtain ⟨r11, v11, b11⟩ := h11
  refine ⟨r00 ++ r01 ++ r10 ++ r11, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro x y
    simp only [pairCount, List.countP_append]
    change pairCount r00 x y + pairCount r01 x y + pairCount r10 x y + pairCount r11 x y = _
    rw [v00.1, v01.1, v10.1, v11.1]
    simp only [contains_good, contains_bad]
    cases hx : A.contains x <;> cases hy : B.contains y <;>
      by_cases hf : f x ≤ T <;> by_cases hg : g y ≤ T <;> simp [hx, hy, hf, hg, Nat.not_lt_of_ge, Nat.lt_of_not_ge, Nat.not_le]
  · intro x hx
    have hgood : (good A f T).contains x = false := by simp [contains_good, hx]
    have hbad : (bad A f T).contains x = false := by simp [contains_bad, hx]
    simp only [rowLoad, List.countP_append]
    change rowLoad r00 x + rowLoad r01 x + rowLoad r10 x + rowLoad r11 x = 0
    rw [v00.2.1 x hgood, v01.2.1 x hgood, v10.2.1 x hbad, v11.2.1 x hbad]
  · intro y hy
    have hgood : (good B g T).contains y = false := by simp [contains_good, hy]
    have hbad : (bad B g T).contains y = false := by simp [contains_bad, hy]
    simp only [colLoad, List.countP_append]
    change colLoad r00 y + colLoad r01 y + colLoad r10 y + colLoad r11 y = 0
    rw [v00.2.2 y hgood, v01.2.2 y hbad, v10.2.2 y hgood, v11.2.2 y hbad]
  · intro x
    simp only [rowLoad, List.countP_append]
    change rowLoad r00 x + rowLoad r01 x + rowLoad r10 x + rowLoad r11 x ≤ _
    by_cases hf : f x ≤ T
    · have hbad : (bad A f T).contains x = false := by simp [contains_bad, Nat.not_lt_of_ge hf]
      rw [v10.2.1 x hbad, v11.2.1 x hbad]
      have := b00.1 x
      have := b01.1 x
      omega
    · have hgood : (good A f T).contains x = false := by simp [contains_good, hf]
      rw [v00.2.1 x hgood, v01.2.1 x hgood]
      have := b10.1 x
      have := b11.1 x
      omega
  · intro y
    simp only [colLoad, List.countP_append]
    change colLoad r00 y + colLoad r01 y + colLoad r10 y + colLoad r11 y ≤ _
    by_cases hg : g y ≤ T
    · have hbad : (bad B g T).contains y = false := by simp [contains_bad, Nat.not_lt_of_ge hg]
      rw [v01.2.2 y hbad, v11.2.2 y hbad]
      have := b00.2 y
      have := b10.2 y
      omega
    · have hgood : (good B g T).contains y = false := by simp [contains_good, hg]
      rw [v00.2.2 y hgood, v10.2.2 y hgood]
      have := b01.2 y
      have := b11.2 y
      omega

theorem empty_part (M : Matrix) (A B : List Nat) (T : Nat) (he : A = [] ∨ B = []) : HasPart M A B T := by
  refine ⟨[], ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro x y
    rcases he with h | h <;> simp [pairCount, h]
  · simp [rowLoad]
  · simp [colLoad]
  · simp [rowLoad]
  · simp [colLoad]

-- Normalized weighted average guarantee, after rounding t^(1/3) to 4^h.
def AvgAvail (M : Matrix) (C : Nat) : Prop :=
  ∀ (A B : List Nat) (h : Nat), 0 < A.length → 0 < B.length →
    A.length * B.length ≤ 4096^h →
    ∃ rs : List Rect, Valid M A B rs ∧
      (A.map (rowLoad rs)).sum ≤ (C * 4^h) * A.length ∧
      (B.map (colLoad rs)).sum ≤ (C * 4^h) * B.length

theorem bound_weaken {M : Matrix} {A B : List Nat} {U V : Nat}
    (hh : HasPart M A B U) (hu : U ≤ V) : HasPart M A B V := by
  obtain ⟨rs,hv,hb⟩ := hh
  exact ⟨rs,hv,⟨fun x => Nat.le_trans (hb.1 x) hu, fun y => Nat.le_trans (hb.2 y) hu⟩⟩

-- Exact abstract conversion; no geometric assumption is hidden in the recursion.
theorem local_partition {M : Matrix} {C : Nat} (hc : 0 < C) (hav : AvgAvail M C) :
    ∀ (h : Nat) (A B : List Nat), A.length * B.length ≤ 4096^h →
      HasPart M A B (8192 * (C * 4^h)) := by
  intro h
  induction h with
  | zero =>
    intro A B hp
    by_cases ha : A = []
    · exact empty_part M A B _ (Or.inl ha)
    by_cases hb : B = []
    · exact empty_part M A B _ (Or.inr hb)
    have pa : 0 < A.length := List.length_pos_iff.mpr ha
    have pb : 0 < B.length := List.length_pos_iff.mpr hb
    have hpa : A.length ≤ 1 := Nat.le_trans (by simpa using Nat.mul_le_mul_left A.length pb) hp
    have hpb : B.length ≤ 1 := Nat.le_trans (by simpa using Nat.mul_le_mul_right B.length pa) hp
    obtain ⟨rs,hv,ha',hb'⟩ := hav A B 0 pa pb hp
    refine ⟨rs,hv,⟨?_,?_⟩⟩
    · intro x
      cases hx : A.contains x
      · rw [hv.2.1 x hx]; omega
      · have hs := sum_ge_of_mem A (rowLoad rs) x (List.contains_iff_mem.mp hx)
        have ht := Nat.mul_le_mul_left (C * 4^0) hpa
        simp at ht ha' ⊢
        omega
    · intro y
      cases hy : B.contains y
      · rw [hv.2.2 y hy]; omega
      · have hs := sum_ge_of_mem B (colLoad rs) y (List.contains_iff_mem.mp hy)
        have ht := Nat.mul_le_mul_left (C * 4^0) hpb
        simp at ht hb' ⊢
        omega
  | succ h ih =>
    intro A B hp
    by_cases ha : A = []
    · exact empty_part M A B _ (Or.inl ha)
    by_cases hb : B = []
    · exact empty_part M A B _ (Or.inr hb)
    have pa : 0 < A.length := List.length_pos_iff.mpr ha
    have pb : 0 < B.length := List.length_pos_iff.mpr hb
    obtain ⟨rs,hv,ha',hb'⟩ := hav A B (h+1) pa pb hp
    let T := 4096 * (C * 4^(h+1))
    let L := 8192 * (C * 4^h)
    let ag := good A (rowLoad rs) T
    let ab := bad A (rowLoad rs) T
    let bg := good B (colLoad rs) T
    let bb := bad B (colLoad rs) T
    have hbadA : 4096 * ab.length ≤ A.length := bad_size A _ C (h+1) hc ha'
    have hbadB : 4096 * bb.length ≤ B.length := bad_size B _ C (h+1) hc hb'
    have hag : ag.length ≤ A.length := List.length_filter_le _ _
    have hbg : bg.length ≤ B.length := List.length_filter_le _ _
    have hab : ab.length ≤ A.length := List.length_filter_le _ _
    have hbb : bb.length ≤ B.length := List.length_filter_le _ _
    have hleft := child_product_left hbadA hp
    have hright := child_product_right hbadB hp
    have h00 : HasPart M ag bg T := good_good hv
    have h01 : HasPart M ag bb L := ih ag bb (Nat.le_trans (Nat.mul_le_mul_right _ hag) hright)
    have h10 : HasPart M ab bg L := ih ab bg (Nat.le_trans (Nat.mul_le_mul_left _ hbg) hleft)
    have h11 : HasPart M ab bb L := ih ab bb (Nat.le_trans (Nat.mul_le_mul_left _ hbb) hleft)
    apply bound_weaken (merge_four h00 h01 h10 h11)
    dsimp [T,L]
    rw [Nat.pow_succ, ← Nat.mul_assoc C]
    omega

#print axioms markov_list
#print axioms bad_size
#print axioms child_product_left
#print axioms good_good
#print axioms merge_four
#print axioms local_partition

end LocalPeeling15
