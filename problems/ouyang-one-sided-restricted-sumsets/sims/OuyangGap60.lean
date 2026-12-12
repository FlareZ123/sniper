import Std

namespace OuyangGap60

-- All sums are over explicit finite duplicate-free index lists.
def sumW (f : Nat → Nat) (xs : List Nat) : Nat := (xs.map f).sum

theorem sumW_nil (f : Nat → Nat) : sumW f [] = 0 := rfl

theorem sumW_cons (f : Nat → Nat) (i : Nat) (xs : List Nat) :
    sumW f (i :: xs) = f i + sumW f xs := rfl

theorem sumW_add (f g : Nat → Nat) (xs : List Nat) :
    sumW (fun i => f i + g i) xs = sumW f xs + sumW g xs := by
  induction xs with
  | nil => rfl
  | cons i xs ih => simp only [sumW_cons, ih]; omega

theorem sumW_congr (f g : Nat → Nat) (xs : List Nat)
    (h : ∀ i ∈ xs, f i = g i) : sumW f xs = sumW g xs := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    rw [sumW_cons, sumW_cons, h i (by simp), ih (fun j hj => h j (by simp [hj]))]

theorem sumW_zero (f : Nat → Nat) (xs : List Nat)
    (h : ∀ i ∈ xs, f i = 0) : sumW f xs = 0 := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    rw [sumW_cons, h i (by simp), ih (fun j hj => h j (by simp [hj]))]

theorem sumW_filter_pos (f : Nat → Nat) (xs : List Nat) :
    sumW f (xs.filter fun i => f i > 0) = sumW f xs := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    by_cases h : f i > 0
    · simp [h, sumW_cons, ih]
    · have h0 : f i = 0 := by omega
      simp [sumW_cons, ih, h0]

theorem sumW_erase (f : Nat → Nat) (xs : List Nat) (i : Nat) (hi : i ∈ xs) :
    sumW f xs = f i + sumW f (xs.erase i) := by
  have h := (List.perm_cons_erase hi).map f
  exact h.sum_nat

theorem sumW_subset_le (f : Nat → Nat) (ys xs : List Nat)
    (hy : ys.Nodup) (hs : ∀ i ∈ ys, i ∈ xs) : sumW f ys ≤ sumW f xs := by
  induction ys generalizing xs with
  | nil => simp [sumW]
  | cons i ys ih =>
    have hi : i ∈ xs := hs i (by simp)
    have hnd := List.nodup_cons.mp hy
    have hsub : ∀ j ∈ ys, j ∈ xs.erase i := by
      intro j hj
      have hji : j ≠ i := by
        intro eq; subst j; exact hnd.1 hj
      exact (List.mem_erase_of_ne hji).mpr (hs j (by simp [hj]))
    have hh := ih (xs.erase i) hnd.2 hsub
    rw [sumW_erase f xs i hi, sumW_cons]
    omega

def next (n i : Nat) : Nat := if i + 1 = n then 0 else i + 1

theorem next_lt (n i : Nat) (hi : i < n) : next n i < n := by
  unfold next; split <;> omega

theorem next_ne (n i : Nat) (hn : 4 ≤ n) (_hi : i < n) : next n i ≠ i := by
  unfold next; split <;> omega

theorem next_inj (n i j : Nat) (_hi : i < n) (_hj : j < n)
    (h : next n i = next n j) : i = j := by
  unfold next at h; split at h <;> split at h <;> omega

theorem next_no_two (n i : Nat) (hn : 4 ≤ n) (_hi : i < n) :
    next n (next n i) ≠ i := by
  unfold next; split <;> split <;> omega

theorem next_no_three (n i : Nat) (hn : 4 ≤ n) (_hi : i < n) :
    next n (next n (next n i)) ≠ i := by
  unfold next; split <;> split <;> try split
  all_goals omega

-- Two distinct edges in a cycle can only intersect if they are adjacent.
def adjacent (n i j : Nat) : Prop := next n i = j ∨ next n j = i

theorem no_three_adjacent (n i j k : Nat) (hn : 4 ≤ n)
    (hi : i < n) (hj : j < n) (hk : k < n)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (aij : adjacent n i j) (aik : adjacent n i k) (ajk : adjacent n j k) : False := by
  unfold adjacent at *
  rcases aij with h | h <;> rcases aik with g | g <;> rcases ajk with f | f
  · exact hjk (h.symm.trans g)
  · exact hjk (h.symm.trans g)
  · exact next_no_three n i hn hi (by rw [h, f, g])
  · exact hij (g.symm.trans f)
  · exact hik (h.symm.trans f)
  · exact next_no_three n j hn hj (by rw [h, g, f])
  · exact hjk (next_inj n j k hj hk (h.trans g.symm))
  · exact hjk (next_inj n j k hj hk (h.trans g.symm))

-- A heavy edge has weight at least c-1 at its two endpoints.
theorem heavy_adjacent (n c : Nat) (w : Nat → Nat) (hn : 4 ≤ n)
    (_hc : 3 ≤ c) (hs : sumW w (List.range n) < 2 * (c-1))
    (i j : Nat) (hi : i < n) (hj : j < n) (hij : i ≠ j)
    (hw1 : c-1 ≤ w i + w (next n i))
    (hw2 : c-1 ≤ w j + w (next n j)) : adjacent n i j := by
  by_cases h : adjacent n i j
  · exact h
  · unfold adjacent at h
    have hij' : next n i ≠ j := fun e => h (Or.inl e)
    have hji' : next n j ≠ i := fun e => h (Or.inr e)
    have hnext : next n i ≠ next n j := fun e => hij (next_inj n i j hi hj e)
    have hni := next_ne n i hn hi
    have hnj := next_ne n j hn hj
    have hnd : [i, next n i, j, next n j].Nodup := by
      simp [hij, hij', hnext, Ne.symm hni, Ne.symm hnj,
        Ne.symm hji']
    have hle := sumW_subset_le w [i, next n i, j, next n j] (List.range n) hnd
      (by intro k hk; simp at hk; rcases hk with h | h | h | h <;> subst k <;>
          simp [hi, hj, next_lt n i hi, next_lt n j hj])
    simp only [sumW_cons, sumW_nil, Nat.add_zero] at hle
    omega

def trunc (g : Nat → Nat) (c i : Nat) : Nat := min (g i) (c-1)
def zeros (g : Nat → Nat) (c i : Nat) : Nat := g i - trunc g c i
def ones (w : Nat → Nat) (n c i : Nat) : Nat :=
    w i + w (next n i) + 1 - (c-1)

-- Universal weighted-cycle inequality for zero- or one-hit intervals.
-- The manuscript proves the exact correspondence with cyclic gap counts.
theorem gap_bound (n c : Nat) (g : Nat → Nat)
    (hn : 4 ≤ n) (hc : 3 ≤ c)
    (hs : sumW g (List.range n) < 2*(c-1)) :
    sumW (zeros g c) (List.range n) +
      sumW (ones (trunc g c) n c) (List.range n) ≤
        sumW g (List.range n) - (c-3) := by
  let w := trunc g c
  let z := zeros g c
  let e := ones w n c
  let I := List.range n
  let H := I.filter fun i => e i > 0
  have hw (i : Nat) : w i ≤ c-1 := Nat.min_le_right ..
  have hadd : sumW g I = sumW w I + sumW z I := by
    rw [← sumW_add]
    apply sumW_congr
    intro i _
    unfold w z zeros trunc
    have h := Nat.min_le_left (g i) (c-1)
    omega
  have heq : sumW e H = sumW e I := sumW_filter_pos e I
  have hnd : H.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hH (i : Nat) (hi : i ∈ H) : i < n ∧ 0 < e i := by
    simpa [H, I] using hi
  have ha (i j : Nat) (hi : i ∈ H) (hj : j ∈ H) (hne : i ≠ j) :
      adjacent n i j := by
    have h1 := (hH i hi).2
    have h2 := (hH j hj).2
    unfold e ones at h1 h2
    have hsw : sumW w (List.range n) < 2*(c-1) := by
      change sumW w I < 2*(c-1)
      change sumW g I < 2*(c-1) at hs
      omega
    exact heavy_adjacent n c w hn hc hsw i j (hH i hi).1 (hH j hj).1 hne
      (by omega) (by omega)
  change sumW z I + sumW e I ≤ sumW g I - (c-3)
  rw [← heq]
  cases hh : H with
  | nil =>
    have hz : sumW z I = 0 := by
      apply sumW_zero
      intro i hi
      have hi' : i < n := List.mem_range.mp hi
      by_cases h : z i = 0
      · exact h
      · have hwi : w i = c-1 := by
          unfold z zeros trunc at h
          unfold w trunc
          by_cases hle : g i ≤ c-1
          · rw [Nat.min_eq_left hle] at h; omega
          · exact Nat.min_eq_right (by omega)
        have hp : e i > 0 := by unfold e ones; omega
        have hm : i ∈ H := by simp [H, I, hi', hp]
        rw [hh] at hm
        exact False.elim (List.not_mem_nil hm)
    rw [hz, sumW_nil]
    omega
  | cons i tail =>
    have hiH : i ∈ H := by rw [hh]; simp
    have hi := (hH i hiH).1
    have hip := (hH i hiH).2
    cases ht : tail with
    | nil =>
      have hn' := next_lt n i hi
      have hne := next_ne n i hn hi
      have hle := sumW_subset_le w [i,next n i] I
        (by simp [Ne.symm hne]) (by intro k hk; simp at hk; rcases hk with rfl | rfl <;> exact List.mem_range.mpr (by assumption))
      simp only [sumW_cons, sumW_nil, Nat.add_zero] at hle
      simp only [sumW_cons, sumW_nil, Nat.add_zero]
      unfold e ones at hip ⊢
      omega
    | cons j rest =>
      have hjH : j ∈ H := by rw [hh, ht]; simp
      have hj := (hH j hjH).1
      have hjp := (hH j hjH).2
      have hij : i ≠ j := by rw [hh, ht] at hnd; simp at hnd; exact hnd.1.1
      have hadj := ha i j hiH hjH hij
      cases hr : rest with
      | nil =>
        have two_adj_bound (a b : Nat) (ha' : a < n) (hb' : b < n)
            (hab : next n a = b) (hneq : a ≠ b) :
            w a + w (next n a) + w b + w (next n b) ≤ sumW w I + (c-1) := by
          have hna := next_ne n b hn hb'
          have hnb : next n b ≠ a := by
            intro h
            exact next_no_two n a hn ha' (by rw [hab, h])
          have hl := sumW_subset_le w [a,b,next n b] I
            (by simp [hneq, Ne.symm hna, Ne.symm hnb])
            (by intro k hk; simp at hk; rcases hk with rfl | rfl | rfl <;>
                exact List.mem_range.mpr (by first | assumption | exact next_lt n b hb'))
          simp only [sumW_cons, sumW_nil, Nat.add_zero] at hl
          rw [hab]
          have hwb := hw b
          omega
        have hle : w i + w (next n i) + w j + w (next n j) ≤ sumW w I + (c-1) := by
          rcases hadj with h | h
          · exact two_adj_bound i j hi hj h hij
          · have hh' := two_adj_bound j i hj hi h (Ne.symm hij)
            omega
        simp only [sumW_cons, sumW_nil, Nat.add_zero]
        change sumW z I + (e i + e j) ≤ sumW g I - (c-3)
        unfold e ones at hip hjp ⊢
        omega
      | cons k ks =>
        have hkH : k ∈ H := by rw [hh, ht, hr]; simp
        have hk := (hH k hkH).1
        rw [hh, ht, hr] at hnd
        have hik : i ≠ k := by simp at hnd; exact hnd.1.2.1
        have hjk : j ≠ k := by simp at hnd; exact hnd.2.1.1
        exact False.elim (no_three_adjacent n i j k hn hi hj hk hij hik hjk hadj
          (ha i k hiH hkH hik) (ha j k hjH hkH hjk))

#print axioms heavy_adjacent
#print axioms gap_bound

end OuyangGap60
