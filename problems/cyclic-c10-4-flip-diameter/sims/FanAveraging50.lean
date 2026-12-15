import Lean

/-- Maximum entry of a finite list of natural-number incidences. -/
def maxEntry : List Nat → Nat
  | [] => 0
  | a :: xs => max a (maxEntry xs)

/-- A finite nonempty list has some entry at least its ceiling average.
This is the exact pigeonhole step used when averaging fan incidences
over the vertices of a cyclic polytope. -/
theorem sum_le_maxEntry_mul_length (xs : List Nat) :
    xs.sum ≤ maxEntry xs * xs.length := by
  induction xs with
  | nil => simp [maxEntry]
  | cons a xs ih =>
    simp only [List.sum_cons, List.length_cons, maxEntry]
    let M := max a (maxEntry xs)
    have ha : a ≤ M := Nat.le_max_left _ _
    have hm : maxEntry xs ≤ M := Nat.le_max_right _ _
    calc
      a + xs.sum ≤ a + maxEntry xs * xs.length := Nat.add_le_add_left ih _
      _ ≤ M + M * xs.length :=
        Nat.add_le_add ha (Nat.mul_le_mul_right _ hm)
      _ = M * (xs.length + 1) := by simp [Nat.mul_add, Nat.add_comm]

theorem maxEntry_mem (xs : List Nat) (hne : xs ≠ []) :
    maxEntry xs ∈ xs := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    simp only [maxEntry]
    by_cases h : a ≤ maxEntry xs
    · have heq : max a (maxEntry xs) = maxEntry xs := Nat.max_eq_right h
      rw [heq]
      by_cases hxs : xs = []
      · simp [hxs, maxEntry] at h
        simp [hxs, maxEntry, h]
      · exact List.mem_cons_of_mem a (maxEntry_mem xs hxs)
    · have heq : max a (maxEntry xs) = a := Nat.max_eq_left (Nat.le_of_not_ge h)
      rw [heq]
      simp

/-- Ceiling division, for a positive denominator. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

theorem ceilDiv_sum_le_maxEntry (xs : List Nat) (hne : xs ≠ []) :
    ceilDiv xs.sum xs.length ≤ maxEntry xs := by
  have hlen : 0 < xs.length := List.length_pos_iff.mpr hne
  have hsum := sum_le_maxEntry_mul_length xs
  have hbound :
      xs.sum + xs.length - 1 ≤ maxEntry xs * xs.length + xs.length - 1 := by
    omega
  unfold ceilDiv
  exact (Nat.div_le_iff_le_mul hlen).2 hbound

theorem exists_entry_ge_ceil_average (xs : List Nat) (hne : xs ≠ []) :
    ∃ x ∈ xs, ceilDiv xs.sum xs.length ≤ x := by
  exact ⟨maxEntry xs, maxEntry_mem xs hne, ceilDiv_sum_le_maxEntry xs hne⟩

/-- Conditional arithmetic form of the common-fan incidence bound:
each internal d-face contributes d+1 to the total incidence of one
triangulation, so two triangulations contribute 2(d+1)k. -/
theorem fan_incidence_ceiling (xs : List Nat) (hne : xs ≠ [])
    (hcount : xs.sum = 2 * (d + 1) * k) :
    ∃ x ∈ xs, ceilDiv (2 * (d + 1) * k) xs.length ≤ x := by
  have h := exists_entry_ge_ceil_average xs hne
  simpa [hcount] using h

/-- The arithmetic diameter expression obtained from two fan geodesics. -/
def fanDiameterBound (n d k : Nat) : Nat :=
  2 * k - ceilDiv (2 * (d + 1) * k) n

-- Regression values already present in the problem dossier.
example : fanDiameterBound 10 2 15 = 21 := by decide
example : fanDiameterBound 11 2 21 = 30 := by decide
example : fanDiameterBound 12 2 28 = 42 := by decide
example : fanDiameterBound 13 2 36 = 55 := by decide

/-- C(19,4) remains at 176 under fan averaging alone; this does not
resolve the documented 175--176 global diameter gap. -/
example : fanDiameterBound 19 2 105 = 176 := by decide

/-- Count vertices whose combined incidence is exactly 34. -/
def countAt34 : List Nat → Nat
  | [] => 0
  | x :: xs => (if x == 34 then 1 else 0) + countAt34 xs

theorem sum_le_34_mul_length (xs : List Nat)
    (hupper : ∀ x ∈ xs, x ≤ 34) : xs.sum ≤ 34 * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ 34 := hupper a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 34 := by
      intro x hx
      exact hupper x (by simp [hx])
    simp only [List.sum_cons, List.length_cons]
    have h := ih ht
    omega

theorem sum_le_33_mul_length_add_countAt34 (xs : List Nat)
    (hupper : ∀ x ∈ xs, x ≤ 34) :
    xs.sum ≤ 33 * xs.length + countAt34 xs := by
  induction xs with
  | nil => simp [countAt34]
  | cons a xs ih =>
    have ha : a ≤ 34 := hupper a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 34 := by
      intro x hx
      exact hupper x (by simp [hx])
    by_cases heq : a = 34
    · subst a
      simp only [List.sum_cons, List.length_cons, countAt34, beq_self_eq_true, ite_true]
      have h := ih ht
      omega
    · have ha' : a ≤ 33 := by omega
      simp only [List.sum_cons, List.length_cons, countAt34]
      have h := ih ht
      have hb : (a == 34) = false := by simp [heq]
      simp only [hb]
      omega

/-- A hypothetical diameter-176 pair in C(19,4) must have at least
three vertices with combined fan incidence exactly 34. -/
theorem c19_extremal_incidence_constraints (xs : List Nat)
    (hlen : xs.length = 19) (hsum : xs.sum = 630)
    (hupper : ∀ x ∈ xs, x ≤ 34) : countAt34 xs ≥ 3 := by
  have h := sum_le_33_mul_length_add_countAt34 xs hupper
  omega

example :
    countAt34 [34, 34, 34, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33] = 3 := by
  decide
