import Std

namespace MeteredCommonCompletion63

structure Block where
  capacity : Nat
  occupied : Nat
  base : Int
  slope : Int
  deriving Repr

def admissible (b : Block) (x : Nat) : Prop :=
  x ≤ b.occupied ∧ (b.occupied = b.capacity → x = b.occupied)

def endpointMin (b : Block) : Int :=
  if b.occupied = b.capacity then b.base + (b.occupied : Int) * b.slope
  else if 0 ≤ b.slope then b.base else b.base + (b.occupied : Int) * b.slope

def cost (b : Block) (x : Nat) : Int := b.base + (x : Int) * b.slope

def totalMin : List Block → Int
  | [] => 0
  | b :: bs => endpointMin b + totalMin bs

def totalCost : List Block → List Nat → Int
  | [], _ => 0
  | b :: bs, x :: xs => cost b x + totalCost bs xs
  | _ :: _, [] => 0

theorem endpoint_lower (b : Block) (x : Nat) (hx : admissible b x) :
    endpointMin b ≤ cost b x := by
  rcases hx with ⟨hxo, hs⟩
  unfold endpointMin cost
  by_cases hfull : b.occupied = b.capacity
  · simp [hfull, hs hfull]
  · simp [hfull]
    by_cases hsign : 0 ≤ b.slope
    · have hnonneg : (0 : Int) ≤ (x : Int) * b.slope :=
        Int.mul_nonneg (by omega) hsign
      omega
    · have hmul : (b.occupied : Int) * b.slope ≤ (x : Int) * b.slope :=
        Int.mul_le_mul_of_nonpos_right (by omega) (by omega)
      omega

def minimizingOffset (b : Block) : Nat :=
  if b.occupied = b.capacity then b.occupied
  else if 0 ≤ b.slope then 0 else b.occupied

theorem minimizingOffset_admissible (b : Block) :
    admissible b (minimizingOffset b) := by
  unfold minimizingOffset admissible
  by_cases hfull : b.occupied = b.capacity
  · simp [hfull]
  · by_cases hsign : 0 ≤ b.slope <;> simp [hfull, hsign]

theorem minimizingOffset_attains (b : Block) :
    endpointMin b = cost b (minimizingOffset b) := by
  unfold endpointMin cost minimizingOffset
  by_cases hfull : b.occupied = b.capacity
  · simp [hfull]
  · by_cases hsign : 0 ≤ b.slope <;> simp [hfull, hsign]

def Aligned : List Block → List Nat → Prop
  | [], [] => True
  | b :: bs, x :: xs => admissible b x ∧ Aligned bs xs
  | _, _ => False

theorem total_lower (bs : List Block) (xs : List Nat)
    (hall : Aligned bs xs) :
    totalMin bs ≤ totalCost bs xs := by
  induction bs generalizing xs with
  | nil => cases xs <;> simp [totalMin, totalCost]
  | cons b bs ih =>
    cases xs with
    | nil => simp [Aligned] at hall
    | cons x xs =>
      simp only [Aligned] at hall
      rcases hall with ⟨hb, htail⟩
      simp [totalMin, totalCost]
      exact Int.add_le_add (endpoint_lower b x hb) (ih xs htail)

def minimizingOffsets (bs : List Block) : List Nat := bs.map minimizingOffset

theorem minimizingOffsets_aligned (bs : List Block) :
    Aligned bs (minimizingOffsets bs) := by
  induction bs with
  | nil => simp [Aligned, minimizingOffsets]
  | cons b bs ih =>
    change admissible b (minimizingOffset b) ∧ Aligned bs (minimizingOffsets bs)
    exact ⟨minimizingOffset_admissible b, ih⟩

theorem total_attained (bs : List Block) :
    totalMin bs = totalCost bs (minimizingOffsets bs) := by
  induction bs with
  | nil => simp [totalMin, totalCost]
  | cons b bs ih =>
    change endpointMin b + totalMin bs =
      cost b (minimizingOffset b) + totalCost bs (minimizingOffsets bs)
    rw [minimizingOffset_attains b, ih]

def mixedBlocks : List Block :=
  [{capacity := 4, occupied := 2, base := 8, slope := -3},
   {capacity := 3, occupied := 3, base := 6, slope := 5},
   {capacity := 6, occupied := 1, base := 10, slope := -7}]

theorem mixedBlocks_minimum : totalMin mixedBlocks = 26 := by decide

theorem mixedBlocks_has_attaining_completion :
    ∃ xs, xs.length = mixedBlocks.length ∧
      Aligned mixedBlocks xs ∧
      totalCost mixedBlocks xs = 26 := by
  refine ⟨minimizingOffsets mixedBlocks, ?_, minimizingOffsets_aligned mixedBlocks, ?_⟩
  · simp [minimizingOffsets]
  · exact (total_attained mixedBlocks).symm.trans mixedBlocks_minimum

#print axioms endpoint_lower
#print axioms minimizingOffset_admissible
#print axioms minimizingOffset_attains
#print axioms total_lower
#print axioms minimizingOffsets_aligned
#print axioms total_attained

end MeteredCommonCompletion63
