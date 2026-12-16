import Std

namespace BaxterSeparation

/-- French Young board: column heights weakly decrease, with the height
    bounded by the declared number of rows. Indices are zero-based. -/
structure Board where
  width : Nat
  height : Nat
  cap : Nat → Nat
  decreasing : ∀ i j, i ≤ j → j < width → cap j ≤ cap i
  bounded : ∀ i, i < width → cap i ≤ height

/-- Zero is an empty column, positive values are row numbers. -/
def value (w : List Nat) (i : Nat) : Nat := w.getD i 0

def Valid (b : Board) (w : List Nat) : Prop :=
  w.length = b.width ∧
  (∀ i, i < b.width → value w i ≤ b.cap i) ∧
  (∀ i j, i < b.width → j < b.width → i ≠ j →
    value w i ≠ 0 → value w i ≠ value w j)

def Standard (b : Board) (w : List Nat) : Prop :=
  Valid b w ∧
  (∀ i, i < b.width → 0 < value w i) ∧
  (∀ r, 0 < r → r ≤ b.height → ∃ i, i < b.width ∧ value w i = r)

/-- Literal Baxter 2-1-3 occurrence, with upper-right-corner condition. -/
def Classical213 (b : Board) (w : List Nat) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < b.width ∧
    0 < value w j ∧ value w j < value w i ∧ value w i < value w k ∧
    value w k ≤ b.cap k

/-- Literal Baxter 2-13 occurrence. -/
def Vincular213 (b : Board) (w : List Nat) : Prop :=
  ∃ i j, i < j ∧ j + 1 < b.width ∧
    0 < value w j ∧ value w j < value w i ∧ value w i < value w (j+1) ∧
    value w (j+1) ≤ b.cap (j+1)

/-- Strict crossing in an interval of a sequence avoiding its threshold. -/
theorem crossing (f : Nat → Nat) (y j k : Nat)
    (hjk : j < k) (hj : f j < y) (hk : y < f k)
    (hneq : ∀ t, j ≤ t → t ≤ k → f t ≠ y) :
    ∃ t, j ≤ t ∧ t < k ∧ f t < y ∧ y < f (t+1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : f k < y
    · exact ⟨k, by omega, by omega, h, by simpa [Nat.succ_eq_add_one] using hk⟩
    · have he := hneq k (by omega) (by omega)
      have h' : y < f k := by omega
      have hjk' : j < k := by
        by_cases heq : j = k
        · subst k
          omega
        · omega
      obtain ⟨t, ht, htk, hlow, hhigh⟩ := ih hjk' h' (fun t h1 h2 => hneq t h1 (by omega))
      exact ⟨t, ht, by omega, hlow, hhigh⟩

/-- Stronger than standard-fillings equality: every valid filling without
    empty columns has the same pointwise avoidance predicate. -/
theorem noEmptyColumns_equivalence (b : Board) (w : List Nat)
    (hv : Valid b w) (hpos : ∀ i, i < b.width → 0 < value w i) :
    Classical213 b w ↔ Vincular213 b w := by
  constructor
  · rintro ⟨i,j,k,hij,hjk,hkw,hj,hji,hik,hcap⟩
    have hiw : i < b.width := by omega
    have hip : value w i ≠ 0 := by omega
    have hneq : ∀ t, j ≤ t → t ≤ k → value w t ≠ value w i := by
      intro t ht1 ht2 he
      exact hv.2.2 i t hiw (by omega) (by omega) hip he.symm
    obtain ⟨t,hjt,htk,hlow,hhigh⟩ := crossing (value w) (value w i) j k hjk hji hik hneq
    exact ⟨i,t,by omega,by omega,hpos t (by omega),hlow,hhigh,hv.2.1 (t+1) (by omega)⟩
  · rintro ⟨i,j,hij,hj,hpos,hji,hik,hcap⟩
    exact ⟨i,j,j+1,hij,by omega,hj,hpos,hji,hik,hcap⟩

theorem standard_equivalence (b : Board) (w : List Nat) (hs : Standard b w) :
    Classical213 b w ↔ Vincular213 b w :=
  noEmptyColumns_equivalence b w hs.1 hs.2.1

/-- Boolean occurrence tests over all bounded column indices. -/
def classicalB (b : Board) (w : List Nat) : Bool :=
  (List.range b.width).any fun i =>
  (List.range b.width).any fun j =>
  (List.range b.width).any fun k =>
    decide (i < j ∧ j < k ∧ 0 < value w j ∧ value w j < value w i ∧
      value w i < value w k ∧ value w k ≤ b.cap k)

def vincularB (b : Board) (w : List Nat) : Bool :=
  (List.range b.width).any fun i =>
  (List.range b.width).any fun j =>
    decide (i < j ∧ j + 1 < b.width ∧ 0 < value w j ∧
      value w j < value w i ∧ value w i < value w (j+1) ∧
      value w (j+1) ≤ b.cap (j+1))

theorem classicalB_correct (b : Board) (w : List Nat) :
    classicalB b w = true ↔ Classical213 b w := by
  simp only [classicalB, Classical213, List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨i,hi,j,hj,k,hk,hij,hjk,hpos,hji,hik,hcap⟩
    exact ⟨i,j,k,hij,hjk,hk,hpos,hji,hik,hcap⟩
  · rintro ⟨i,j,k,hij,hjk,hk,hpos,hji,hik,hcap⟩
    exact ⟨i,by omega,j,by omega,k,hk,hij,hjk,hpos,hji,hik,hcap⟩

theorem vincularB_correct (b : Board) (w : List Nat) :
    vincularB b w = true ↔ Vincular213 b w := by
  simp only [vincularB, Vincular213, List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨i,hi,j,hj,hij,hwidth,hpos,hji,hik,hcap⟩
    exact ⟨i,j,hij,hwidth,hpos,hji,hik,hcap⟩
  · rintro ⟨i,j,hij,hwidth,hpos,hji,hik,hcap⟩
    exact ⟨i,by omega,j,by omega,hij,hwidth,hpos,hji,hik,hcap⟩

/-- Every enumeration of standard fillings gives the same filtered list,
    hence exactly the same count, not just an injection. -/
theorem standard_avoidance_lists_equal (b : Board) (ws : List (List Nat))
    (hs : ∀ w, w ∈ ws → Standard b w) :
    ws.filter (fun w => !classicalB b w) = ws.filter (fun w => !vincularB b w) := by
  apply List.filter_congr
  intro w hw
  have he : classicalB b w = vincularB b w :=
    Bool.eq_iff_iff.mpr ((classicalB_correct b w).trans
      ((standard_equivalence b w (hs w hw)).trans (vincularB_correct b w).symm))
  rw [he]

/-- Exact rectangular Young board of three rows and four columns. -/
def rectangle : Board where
  width := 4
  height := 3
  cap := fun _ => 3
  decreasing := by intros; omega
  bounded := by intros; omega

/-- All six partial fillings with column 2 (zero-based) empty and no empty row. -/
def six : List (List Nat) :=
  [[1,2,0,3], [1,3,0,2], [2,1,0,3], [2,3,0,1], [3,1,0,2], [3,2,0,1]]

def Fixed (w : List Nat) : Prop :=
  Valid rectangle w ∧
  (∀ i, i < rectangle.width → (value w i = 0 ↔ i = 2)) ∧
  (∀ r, 0 < r → r ≤ rectangle.height → ∃ i, i < rectangle.width ∧ value w i = r)

/-- Finite predicates for the witness. -/
def fixedB (w : List Nat) : Bool :=
  decide (w.length = 4) &&
  (List.range 4).all (fun i => decide (value w i ≤ 3)) &&
  (List.range 4).all (fun i => (List.range 4).all (fun j =>
    decide (i ≠ j → value w i ≠ 0 → value w i ≠ value w j))) &&
  (List.range 4).all (fun i => decide (value w i = 0 ↔ i = 2)) &&
  [1,2,3].all (fun r => (List.range 4).any (fun i => decide (value w i = r)))

theorem fixedB_correct (w : List Nat) : fixedB w = true ↔ Fixed w := by
  simp only [fixedB, Fixed, Valid, rectangle, Bool.and_eq_true, List.all_eq_true,
    List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨⟨⟨hlen,hcap⟩,hdist⟩,hzero⟩,hrows⟩
    exact ⟨⟨hlen,hcap,fun i j hi hj => hdist i hi j hj⟩,hzero,fun r h1 h2 => hrows r (by
      have hr : r = 1 ∨ r = 2 ∨ r = 3 := by omega
      rcases hr with h|h|h <;> simp [h])⟩
  · rintro ⟨⟨hlen,hcap,hdist⟩,hzero,hrows⟩
    exact ⟨⟨⟨⟨hlen,hcap⟩,fun i hi j hj => hdist i j hi hj⟩,hzero⟩,fun r hr => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with h|h|h <;> subst r <;> exact hrows _ (by decide) (by decide)⟩

/-- Cartesian digit enumerator with a proof of coverage. -/
def words (h : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range (h+1)).flatMap fun a => (words h n).map (fun w => a :: w)

theorem words_cover (h n : Nat) (w : List Nat)
    (hlen : w.length = n) (hbound : ∀ a, a ∈ w → a ≤ h) : w ∈ words h n := by
  induction n generalizing w with
  | zero =>
    have he := List.length_eq_zero_iff.mp hlen
    subst w
    simp [words]
  | succ n ih =>
    cases w with
    | nil => simp at hlen
    | cons a w =>
      simp only [words, List.mem_flatMap, List.mem_range, List.mem_map]
      exact ⟨a,by have := hbound a (by simp); omega,w,ih w (by simpa using hlen)
        (fun x hx => hbound x (by simp [hx])),rfl⟩

theorem fixed_in_words (w : List Nat) (hf : Fixed w) : w ∈ words 3 4 := by
  apply words_cover 3 4 w hf.1.1
  intro a ha
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem ha
  have hi4 : i < rectangle.width := by rw [← hf.1.1]; exact hi
  have hb := hf.1.2.1 i hi4
  rw [value, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, he] at hb
  exact hb

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_enumeration : (words 3 4).filter fixedB = six := by decide

theorem witness_exhaustive (w : List Nat) : Fixed w ↔ w ∈ six := by
  rw [← witness_enumeration, List.mem_filter, fixedB_correct]
  exact ⟨fun h => ⟨fixed_in_words w h,h⟩, fun h => h.2⟩

theorem six_nodup : six.Nodup := by decide

theorem witness_counts :
    (six.filter (fun w => !classicalB rectangle w)).length = 5 ∧
    (six.filter (fun w => !vincularB rectangle w)).length = 6 := by decide

/-- The two certified components of Baxter's existential separation. -/
theorem separation :
    (∀ b w, Standard b w → (Classical213 b w ↔ Vincular213 b w)) ∧
    (∀ w, Fixed w ↔ w ∈ six) ∧ six.Nodup ∧
    (six.filter (fun w => !classicalB rectangle w)).length ≠
    (six.filter (fun w => !vincularB rectangle w)).length := by
  refine ⟨standard_equivalence,witness_exhaustive,six_nodup,?_⟩
  rw [witness_counts.1,witness_counts.2]
  decide

#print axioms standard_equivalence
#print axioms classicalB_correct
#print axioms vincularB_correct
#print axioms standard_avoidance_lists_equal
#print axioms witness_exhaustive
#print axioms witness_counts
#print axioms separation

/-- Length-two ascending patterns. The largest selected row is in the
    last column, so the top-right-corner condition follows from validity. -/
def Classical12 (b : Board) (w : List Nat) : Prop :=
  ∃ i j, i < j ∧ j < b.width ∧ 0 < value w i ∧
    value w i < value w j ∧ value w j ≤ b.cap j

def Consecutive12 (b : Board) (w : List Nat) : Prop :=
  ∃ i, i+1 < b.width ∧ 0 < value w i ∧
    value w i < value w (i+1) ∧ value w (i+1) ≤ b.cap (i+1)

theorem ascending_step (f : Nat → Nat) (i j : Nat) (hij : i < j)
    (h : f i < f j) : ∃ t, i ≤ t ∧ t < j ∧ f t < f (t+1) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases ht : f j < f (j+1)
    · exact ⟨j,by omega,by omega,ht⟩
    · have h' : f i < f j := by omega
      have hij' : i < j := by
        by_cases he : i = j
        · subst j; omega
        · omega
      obtain ⟨t,hit,htj,hlt⟩ := ih hij' h'
      exact ⟨t,hit,by omega,hlt⟩

theorem noEmptyColumns12 (b : Board) (w : List Nat)
    (hv : Valid b w) (hp : ∀ i, i < b.width → 0 < value w i) :
    Classical12 b w ↔ Consecutive12 b w := by
  constructor
  · rintro ⟨i,j,hij,hj,_,hlt,_⟩
    obtain ⟨t,_,ht,hlt'⟩ := ascending_step (value w) i j hij hlt
    exact ⟨t,by omega,hp t (by omega),hlt',hv.2.1 (t+1) (by omega)⟩
  · rintro ⟨i,hi,hpos,hlt,hcap⟩
    exact ⟨i,i+1,by omega,hi,hpos,hlt,hcap⟩

theorem standard12 (b : Board) (w : List Nat) (hs : Standard b w) :
    Classical12 b w ↔ Consecutive12 b w := noEmptyColumns12 b w hs.1 hs.2.1

def classical12B (b : Board) (w : List Nat) : Bool :=
  (List.range b.width).any fun i => (List.range b.width).any fun j =>
    decide (i < j ∧ 0 < value w i ∧ value w i < value w j ∧ value w j ≤ b.cap j)

def consecutive12B (b : Board) (w : List Nat) : Bool :=
  (List.range b.width).any fun i =>
    decide (i+1 < b.width ∧ 0 < value w i ∧ value w i < value w (i+1) ∧
      value w (i+1) ≤ b.cap (i+1))

theorem classical12B_correct (b : Board) (w : List Nat) :
    classical12B b w = true ↔ Classical12 b w := by
  simp only [classical12B, Classical12, List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨i,hi,j,hj,hij,hp,hlt,hcap⟩
    exact ⟨i,j,hij,hj,hp,hlt,hcap⟩
  · rintro ⟨i,j,hij,hj,hp,hlt,hcap⟩
    exact ⟨i,by omega,j,hj,hij,hp,hlt,hcap⟩

theorem consecutive12B_correct (b : Board) (w : List Nat) :
    consecutive12B b w = true ↔ Consecutive12 b w := by
  simp only [consecutive12B, Consecutive12, List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨i,_,hi,hp,hlt,hcap⟩
    exact ⟨i,hi,hp,hlt,hcap⟩
  · rintro ⟨i,hi,hp,hlt,hcap⟩
    exact ⟨i,by omega,hi,hp,hlt,hcap⟩

theorem standard12_avoidance_lists_equal (b : Board) (ws : List (List Nat))
    (hs : ∀ w, w ∈ ws → Standard b w) :
    ws.filter (fun w => !classical12B b w) = ws.filter (fun w => !consecutive12B b w) := by
  apply List.filter_congr
  intro w hw
  have he : classical12B b w = consecutive12B b w :=
    Bool.eq_iff_iff.mpr ((classical12B_correct b w).trans
      ((standard12 b w (hs w hw)).trans (consecutive12B_correct b w).symm))
  rw [he]

def rectangle12 : Board where
  width := 3
  height := 2
  cap := fun _ => 2
  decreasing := by intros; omega
  bounded := by intros; omega

def two : List (List Nat) := [[1,0,2],[2,0,1]]

def Fixed12 (w : List Nat) : Prop :=
  Valid rectangle12 w ∧
  (∀ i, i < rectangle12.width → (value w i = 0 ↔ i = 1)) ∧
  (∀ r, 0 < r → r ≤ rectangle12.height → ∃ i, i < rectangle12.width ∧ value w i = r)

def fixed12B (w : List Nat) : Bool :=
  decide (w.length = 3) &&
  (List.range 3).all (fun i => decide (value w i ≤ 2)) &&
  (List.range 3).all (fun i => (List.range 3).all (fun j =>
    decide (i ≠ j → value w i ≠ 0 → value w i ≠ value w j))) &&
  (List.range 3).all (fun i => decide (value w i = 0 ↔ i = 1)) &&
  [1,2].all (fun r => (List.range 3).any (fun i => decide (value w i = r)))

theorem fixed12B_correct (w : List Nat) : fixed12B w = true ↔ Fixed12 w := by
  simp only [fixed12B, Fixed12, Valid, rectangle12, Bool.and_eq_true, List.all_eq_true,
    List.any_eq_true, List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨⟨⟨hlen,hcap⟩,hdist⟩,hzero⟩,hrows⟩
    exact ⟨⟨hlen,hcap,fun i j hi hj => hdist i hi j hj⟩,hzero,fun r h1 h2 => hrows r (by
      have hr : r = 1 ∨ r = 2 := by omega
      rcases hr with h|h <;> simp [h])⟩
  · rintro ⟨⟨hlen,hcap,hdist⟩,hzero,hrows⟩
    exact ⟨⟨⟨⟨hlen,hcap⟩,fun i hi j hj => hdist i j hi hj⟩,hzero⟩,fun r hr => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with h|h <;> subst r <;> exact hrows _ (by decide) (by decide)⟩

theorem fixed12_in_words (w : List Nat) (hf : Fixed12 w) : w ∈ words 2 3 := by
  apply words_cover 2 3 w hf.1.1
  intro a ha
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem ha
  have hi3 : i < rectangle12.width := by rw [← hf.1.1]; exact hi
  have hb := hf.1.2.1 i hi3
  rw [value, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, he] at hb
  exact hb

theorem witness12_enumeration : (words 2 3).filter fixed12B = two := by decide

theorem witness12_exhaustive (w : List Nat) : Fixed12 w ↔ w ∈ two := by
  rw [← witness12_enumeration, List.mem_filter, fixed12B_correct]
  exact ⟨fun h => ⟨fixed12_in_words w h,h⟩, fun h => h.2⟩

theorem two_nodup : two.Nodup := by decide

theorem witness12_counts :
    (two.filter (fun w => !classical12B rectangle12 w)).length = 1 ∧
    (two.filter (fun w => !consecutive12B rectangle12 w)).length = 2 := by decide

theorem separation12 :
    (∀ b w, Standard b w → (Classical12 b w ↔ Consecutive12 b w)) ∧
    (∀ w, Fixed12 w ↔ w ∈ two) ∧ two.Nodup ∧
    (two.filter (fun w => !classical12B rectangle12 w)).length ≠
    (two.filter (fun w => !consecutive12B rectangle12 w)).length := by
  refine ⟨standard12,witness12_exhaustive,two_nodup,?_⟩
  rw [witness12_counts.1,witness12_counts.2]
  decide

#print axioms standard12
#print axioms classical12B_correct
#print axioms consecutive12B_correct
#print axioms standard12_avoidance_lists_equal
#print axioms witness12_exhaustive
#print axioms witness12_counts
#print axioms separation12

end BaxterSeparation
