import Std

def noAdjacentOne : List Nat → Prop
| [] => True
| [_] => True
| a :: b :: xs => (a = 1 → b ≠ 1) ∧ noAdjacentOne (b :: xs)

def nonOneCount : List Nat → Nat
| [] => 0
| x :: xs => (if x = 1 then 0 else 1) + nonOneCount xs

def excess (c : Nat) : Nat := if c < 2 then 0 else c - 1

def spineCost (c : Nat) : Nat := if c = 1 then 0 else if c = 0 then 1 else excess c

theorem nonOne_ge_half : ∀ xs, noAdjacentOne xs → xs.length / 2 ≤ nonOneCount xs
| [], _ => by simp [nonOneCount]
| [a], _ => by simp [nonOneCount]
| a :: b :: tail, h => by
    have hpair : a = 1 → b ≠ 1 := h.1
    have htail : noAdjacentOne tail := by
      cases tail with
      | nil => simp [noAdjacentOne]
      | cons c more => exact h.2.2
    have ih := nonOne_ge_half tail htail
    have hcount : 1 ≤ (if a = 1 then 0 else 1) + (if b = 1 then 0 else 1) := by
      by_cases ha : a = 1
      · have hb := hpair ha
        simp [ha, hb]
      · simp [ha]
    have hdiv : (tail.length + 2) / 2 = tail.length / 2 + 1 := by omega
    simp only [nonOneCount, List.length_cons]
    rw [hdiv]
    omega
termination_by xs _ => xs.length

theorem spineCost_strong (c : Nat) :
    (if c = 1 then 0 else 1) + (if c = 3 then 1 else 0) ≤ spineCost c := by
  by_cases h1 : c = 1
  · subst c
    simp [spineCost]
  · by_cases h0 : c = 0
    · subst c
      simp [spineCost]
    · by_cases h3 : c = 3
      · subst c
        simp [spineCost, excess]
      · by_cases h2 : c = 2
        · subst c
          simp [spineCost, excess]
        · have hc : 2 ≤ c := by omega
          have hc3 : 4 ≤ c := by omega
          have hsub : 1 ≤ c - 1 := by omega
          simp [spineCost, h1, h0, h3, excess, Nat.not_lt.mpr hc]
          omega

theorem nonOne_plus_three_le_spineCost_sum : ∀ xs,
    nonOneCount xs + (if 3 ∈ xs then 1 else 0) ≤ (xs.map spineCost).sum
| [] => by simp [nonOneCount]
| a :: xs => by
    by_cases ha : a = 3
    · subst a
      have ih := nonOne_plus_three_le_spineCost_sum xs
      simp [nonOneCount, List.map_cons, List.sum_cons, spineCost, excess] at *
      omega
    · have hne : 3 ≠ a := Ne.symm ha
      have hs := spineCost_strong a
      have ih := nonOne_plus_three_le_spineCost_sum xs
      simp [nonOneCount, List.map_cons, List.sum_cons, List.mem_cons, ha, hne] at *
      omega

theorem excess_le (c : Nat) : excess c ≤ c := by
  unfold excess
  split <;> omega

theorem excess_sum_le (ys : List Nat) : (ys.map excess).sum ≤ ys.sum := by
  induction ys with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (excess_le a) ih

theorem positive_sum_eq (ys : List Nat) (hpos : ∀ y ∈ ys, 0 < y) :
    ys.length + (ys.map excess).sum = ys.sum := by
  induction ys with
  | nil => simp
  | cons a as ih =>
    have ha : 0 < a := hpos a (by simp)
    have ht : ∀ y ∈ as, 0 < y := by
      intro y hy
      exact hpos y (by simp [hy])
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have hone : 1 + excess a = a := by
      unfold excess
      split <;> omega
    have htail := ih ht
    omega

theorem block_cost_bound (c : Nat) (ys : List Nat)
    (hlen : 2 ≤ ys.length) (hc : c ≤ 3)
    (hproper : ∀ y ∈ ys, y ≠ c) :
    1 + spineCost c + (ys.map excess).sum ≤ c + ys.sum := by
  by_cases hzero : c = 0
  · subst c
    have hpos : ∀ y ∈ ys, 0 < y := by
      intro y hy
      have hne := hproper y hy
      omega
    have hsum := positive_sum_eq ys hpos
    simp [spineCost]
    omega
  · have hcpos : 0 < c := by omega
    have hcost : 1 + spineCost c = c := by
      have hcCases : c = 1 ∨ c = 2 ∨ c = 3 := by omega
      rcases hcCases with rfl | rfl | rfl <;> simp [spineCost, excess]
    have hsum := excess_sum_le ys
    calc
      1 + spineCost c + (ys.map excess).sum ≤ 1 + spineCost c + ys.sum := Nat.add_le_add_left hsum _
      _ = c + ys.sum := by rw [hcost]
