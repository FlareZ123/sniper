import Std

def max0 : List Nat → Nat
  | [] => 0
  | x :: xs => max x (max0 xs)

theorem max0_le_of_all_le {H : List Nat} {u : Nat}
    (h : ∀ x ∈ H, x ≤ u) : max0 H ≤ u := by
  induction H with
  | nil => simp [max0]
  | cons a tail ih =>
      simp only [max0]
      apply Nat.max_le.mpr
      constructor
      · exact h a (by simp)
      · apply ih
        intro x hx
        exact h x (by simp [hx])

theorem mem_le_max0 {H : List Nat} {x : Nat} (h : x ∈ H) : x ≤ max0 H := by
  induction H with
  | nil => simp at h
  | cons a tail ih =>
      simp only [max0]
      simp only [List.mem_cons] at h
      rcases h with h | h
      · subst x
        exact Nat.le_max_left _ _
      · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem one_le_max0_of_all_pos {H : List Nat}
    (hpos : H ≠ []) (h : ∀ x ∈ H, 1 ≤ x) : 1 ≤ max0 H := by
  cases H with
  | nil => contradiction
  | cons a tail =>
      simp only [max0]
      have ha : 1 ≤ a := h a (by simp)
      exact Nat.le_trans ha (Nat.le_max_left _ _)

theorem max0_perm {H K : List Nat} (h : H.Perm K) : max0 H = max0 K := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [max0, ih]
  | swap a b tail =>
      simp [max0, Nat.max_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

def LuckyStep (H K : List Nat) : Prop :=
  ∃ m, H.Perm (K ++ [m]) ∧ (K = [] → m = 1) ∧ (∀ x ∈ K, x ≤ m)

def UnluckyStep (H K : List Nat) : Prop :=
  ∃ v u rest, H.Perm (v :: v :: rest) ∧ K.Perm (u :: rest) ∧
    (∀ x ∈ H, 1 ≤ x) ∧ (∀ x ∈ H, x ≤ u)

theorem unlucky_max_mono {H K : List Nat} (h : UnluckyStep H K) :
    2 ≤ H.length ∧ K.length + 1 = H.length ∧ max0 H ≤ max0 K ∧ 1 ≤ max0 H := by
  rcases h with ⟨v, u, rest, hH, hK, hpos, hbound⟩
  have hHlen := hH.length_eq
  have hKlen := hK.length_eq
  simp at hHlen hKlen
  have hsize : 2 ≤ H.length := by omega
  have hlen : K.length + 1 = H.length := by omega
  have hle : max0 H ≤ u := max0_le_of_all_le hbound
  have hu_mem : u ∈ K := (hK.mem_iff).2 (by simp)
  have hu : u ≤ max0 K := mem_le_max0 hu_mem
  have hmax : max0 H ≤ max0 K := Nat.le_trans hle hu
  have hpos' : 1 ≤ max0 H := one_le_max0_of_all_pos (by intro h; simp [h] at hsize) hpos
  exact ⟨hsize, hlen, hmax, hpos'⟩

inductive Hist : List Nat → Nat → Prop
  | done : Hist [] 0
  | lucky {H K r} : LuckyStep H K → Hist K r → Hist H (r + 1)
  | unlucky {H K r} : UnluckyStep H K → Hist K r → Hist H r

theorem zero_hist_empty {H : List Nat} {r : Nat} (h : Hist H r) (hr : r = 0) : H = [] := by
  induction h with
  | done => rfl
  | lucky hs ht ih => omega
  | unlucky hs ht ih =>
      have hk := ih hr
      have hs' := unlucky_max_mono hs
      rcases hs' with ⟨hsize, hlen, hmax, hpos⟩
      rw [hk] at hlen
      simp at hlen
      omega

theorem one_hist_max_one {H : List Nat} {r : Nat} (h : Hist H r) (hr : r = 1) : max0 H = 1 := by
  induction h with
  | done => omega
  | lucky hs ht ih =>
      rename_i H' K' r'
      have hr0 : r' = 0 := by omega
      have hk : K' = [] := zero_hist_empty ht hr0
      rcases hs with ⟨m, hEq, hSingleton, hmax⟩
      have hm : m = 1 := hSingleton hk
      have hMaxEq : max0 H' = max0 [m] := by
        apply max0_perm
        simpa [hk] using hEq
      rw [hMaxEq, hm]
      simp [max0]
  | unlucky hs ht ih =>
      rename_i H' K' r'
      have hK : max0 K' = 1 := ih hr
      have hs' := unlucky_max_mono hs
      rcases hs' with ⟨hsize, hlen, hmax, hpos⟩
      omega

def ones : Nat → List Nat
  | 0 => []
  | n + 1 => 1 :: ones n

theorem mem_ones {n x : Nat} (h : x ∈ ones n) : x = 1 := by
  induction n with
  | zero => simp [ones] at h
  | succ n ih =>
      simp [ones] at h
      rcases h with h | h
      · exact h
      · exact ih h

theorem ones_hist : ∀ n, Hist (ones (n + 1)) 1 := by
  intro n
  induction n with
  | zero =>
      change Hist [1] 1
      exact Hist.lucky (H := [1]) (K := []) (r := 0)
        ⟨1, List.Perm.refl _, by intro h; rfl, by simp⟩ Hist.done
  | succ n ih =>
      apply (Hist.unlucky (H := ones (n + 2)) (K := ones (n + 1)) (r := 1))
      · refine ⟨1, 1, ones n, ?_, ?_, ?_, ?_⟩
        · simp [ones]
        · simp [ones]
        · intro x hx
          have hx' : x ∈ ones (n + 2) := by simpa [ones] using hx
          rw [mem_ones hx']
          omega
        · intro x hx
          have hx' : x ∈ ones (n + 2) := by simpa [ones] using hx
          rw [mem_ones hx']
          omega
      · exact ih

theorem max0_ones (n : Nat) : max0 (ones (n + 1)) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change max 1 (max0 (ones (n + 1))) = 1
      rw [ih]
      rfl

theorem max0_append_single (xs : List Nat) (m : Nat) :
    max0 (xs ++ [m]) = max (max0 xs) m := by
  induction xs with
  | nil => simp [max0]
  | cons a tail ih =>
      simp only [List.cons_append, max0]
      rw [ih]
      exact (Nat.max_assoc a (max0 tail) m).symm

theorem max0_ones_append (n : Nat) :
    max0 (ones (n + 1) ++ [n + 2]) = n + 2 := by
  rw [max0_append_single, max0_ones]
  omega

theorem high_hist (n : Nat) : Hist (ones (n + 1) ++ [n + 2]) 2 := by
  apply Hist.lucky
  · refine ⟨n + 2, List.Perm.refl _, ?_, ?_⟩
    · intro h
      simp [ones] at h
    · intro x hx
      have hx' := mem_ones hx
      omega
  · simpa using ones_hist n

/-- At every common order, one-A and two-A reverse histories have unbounded max displacement. -/
theorem no_uniform_max_shift (C : Nat) :
    ∃ H1 H2, Hist H1 1 ∧ Hist H2 2 ∧ H1.length = H2.length ∧
      max0 H1 + C < max0 H2 := by
  refine ⟨ones (C + 2), ones (C + 1) ++ [C + 2], ?_, ?_, ?_, ?_⟩
  · exact ones_hist (C + 1)
  · exact high_hist C
  · simp [ones]
  · rw [max0_ones (C + 1), max0_ones_append C]
    omega
