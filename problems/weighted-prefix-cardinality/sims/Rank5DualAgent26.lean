import Std

/- The exact arithmetic of the dual-guided search. No LP solver is trusted.
   Variables have Boolean selections; row slacks are nonnegative integers. -/
namespace Rank5DualAgent26

def selected (r : Int) (x : Bool) : Int := if x then r else 0

def loss (r : Int) (x : Bool) : Int := max 0 r - selected r x

theorem loss_nonneg (r : Int) (x : Bool) : 0 <= loss r x := by
  cases x <;> simp [loss, selected] <;> omega

theorem sum_nonneg (xs : List Int) (h : ∀ a ∈ xs, 0 <= a) : 0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    omega

theorem member_le_sum (xs : List Int) (a : Int) (hm : a ∈ xs)
    (hn : ∀ b ∈ xs, 0 <= b) : a <= xs.sum := by
  induction xs with
  | nil => simp at hm
  | cons b ys ih =>
    have hb := hn b (by simp)
    have hys : ∀ c ∈ ys, 0 <= c := fun c hc => hn c (by simp [hc])
    simp only [List.sum_cons]
    rcases List.mem_cons.mp hm with he | he
    · have hsum := sum_nonneg ys hys
      omega
    · have hle := ih he hys
      omega

theorem total_loss_identity (xs : List (Int × Bool)) :
    (xs.map (fun p => max 0 p.1)).sum -
      (xs.map (fun p => selected p.1 p.2)).sum =
      (xs.map (fun p => loss p.1 p.2)).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hp : loss p.1 p.2 = max 0 p.1 - selected p.1 p.2 := rfl
    omega

theorem total_loss_nonneg (xs : List (Int × Bool)) :
    0 <= (xs.map (fun p => loss p.1 p.2)).sum := by
  apply sum_nonneg
  intro a ha
  obtain ⟨p, _, rfl⟩ := List.mem_map.mp ha
  exact loss_nonneg p.1 p.2

theorem each_loss_le_total (xs : List (Int × Bool)) (p : Int × Bool)
    (hm : p ∈ xs) :
    loss p.1 p.2 <= (xs.map (fun q => loss q.1 q.2)).sum := by
  apply member_le_sum
  · exact List.mem_map.mpr ⟨p, hm, rfl⟩
  · intro a ha
    obtain ⟨q, _, rfl⟩ := List.mem_map.mp ha
    exact loss_nonneg q.1 q.2

-- A large positive reduced cost forces inclusion; a negative one forces exclusion.
theorem forced_one (r delta : Int) (x : Bool) (hr : delta < r)
    (h : loss r x <= delta) : x = true := by
  cases x <;> simp_all [loss, selected] <;> omega

theorem forced_zero (r delta : Int) (x : Bool) (hr : r < -delta)
    (h : loss r x <= delta) : x = false := by
  cases x <;> simp_all [loss, selected] <;> omega

-- A row of large multiplier has zero integer slack in every potential counterexample.
theorem forced_tight (l s delta : Int) (hl : 0 <= l) (hs : 0 <= s)
    (hlarge : delta < l) (hbound : l * s <= delta) : s = 0 := by
  by_cases hn : s = 0
  · exact hn
  · have hs1 : 1 <= s := by omega
    have hh : l * 1 <= l * s := Int.mul_le_mul_of_nonneg_left hs1 hl
    simp at hh
    omega

-- If U - D*score is a sum of row losses and column losses, every such loss
-- lies below the budget U-D*threshold when the threshold is attained.
theorem threshold_slack (U D score threshold rowSum colSum : Int)
    (hD : 0 <= D) (hs : threshold <= score)
    (hid : U - D * score = rowSum + colSum)
    (hr : 0 <= rowSum) (hc : 0 <= colSum) :
    rowSum <= U - D * threshold ∧ colSum <= U - D * threshold := by
  have h := Int.mul_le_mul_of_nonneg_left hs hD
  omega

end Rank5DualAgent26
