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
  b.base + if b.occupied = b.capacity then (b.occupied : Int) * b.slope
    else min 0 ((b.occupied : Int) * b.slope)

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
      have hmin : min 0 ((b.occupied : Int) * b.slope) ≤ 0 := Int.min_le_left _ _
      omega
    · have hmul : (b.occupied : Int) * b.slope ≤ (x : Int) * b.slope :=
        Int.mul_le_mul_of_nonpos_right (by omega) (by omega)
      have hmin : min 0 ((b.occupied : Int) * b.slope) ≤
          (b.occupied : Int) * b.slope := Int.min_le_right _ _
      omega

theorem endpoint_attained (b : Block) :
    ∃ x, admissible b x ∧ endpointMin b = cost b x := by
  by_cases hfull : b.occupied = b.capacity
  · refine ⟨b.occupied, ⟨Nat.le_refl _, ?_⟩, ?_⟩
    · intro _
      rfl
    · simp [endpointMin, cost, hfull]
  · by_cases hsign : 0 ≤ b.slope
    · refine ⟨0, ⟨Nat.zero_le _, ?_⟩, ?_⟩
      · intro h
        exact False.elim (hfull h)
      · unfold endpointMin cost
        simp [hfull, Int.min_eq_left (by
          have : 0 ≤ (b.occupied : Int) * b.slope := Int.mul_nonneg (by omega) hsign
          exact this)]
    · refine ⟨b.occupied, ⟨Nat.le_refl _, ?_⟩, ?_⟩
      · intro _
        rfl
      · unfold endpointMin cost
        simp [hfull, Int.min_eq_right (by
          have : (b.occupied : Int) * b.slope ≤ 0 :=
            Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
          exact this)]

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

theorem total_attained (bs : List Block) :
    ∃ xs, xs.length = bs.length ∧ Aligned bs xs ∧
      totalMin bs = totalCost bs xs := by
  induction bs with
  | nil => exact ⟨[], rfl, by simp [Aligned], by simp [totalMin, totalCost]⟩
  | cons b bs ih =>
    obtain ⟨xs, hlen, hall, heq⟩ := ih
    obtain ⟨x, hgood, hcost⟩ := endpoint_attained b
    refine ⟨x :: xs, by simp [hlen], ?_, ?_⟩
    · exact ⟨hgood, hall⟩
    · simp [totalMin, totalCost, hcost, heq]

def mixedBlocks : List Block :=
  [{capacity := 4, occupied := 2, base := 8, slope := -3},
   {capacity := 3, occupied := 3, base := 6, slope := 5},
   {capacity := 6, occupied := 1, base := 10, slope := -7}]

theorem mixedBlocks_minimum : totalMin mixedBlocks = 26 := by decide

theorem mixedBlocks_has_attaining_completion :
    ∃ xs, xs.length = mixedBlocks.length ∧
      Aligned mixedBlocks xs ∧
      totalCost mixedBlocks xs = 26 := by
  obtain ⟨xs, hlen, hall, heq⟩ := total_attained mixedBlocks
  exact ⟨xs, hlen, hall, heq.symm.trans mixedBlocks_minimum⟩

#print axioms endpoint_lower
#print axioms endpoint_attained
#print axioms total_lower
#print axioms total_attained

end MeteredCommonCompletion63
