import Std

theorem int_list_sq_sum_le_support (xs : List Int)
    (h : ∀ x, x ∈ xs → x.natAbs ≤ 1) :
    (xs.map (fun x => x * x)).sum ≤ ((xs.filter (fun x => x != 0)).length : Int) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a.natAbs ≤ 1 := h a (by simp)
    have ht : ∀ x, x ∈ xs → x.natAbs ≤ 1 := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    by_cases hz : a = 0
    · simp [hz] at hs ⊢
      exact hs
    · have hp : a.natAbs ≠ 0 := by
        intro hh
        exact hz (Int.natAbs_eq_zero.mp hh)
      have hn : a.natAbs = 1 := by omega
      have hv : a = 1 ∨ a = -1 := Int.natAbs_eq_iff.mp hn
      rcases hv with h | h
      · simp [h] at hs ⊢
        omega
      · simp [h] at hs ⊢
        omega

def length60Profiles : List (List Nat) :=
  [[3,0,1,0,12,0,0,0,0], [3,0,1,13,2,3,0,0,0],
   [3,0,1,14,4,2,0,0,0], [3,0,1,15,6,1,0,0,0],
   [3,0,1,17,1,3,0,0,0], [3,0,1,18,3,2,0,0,0]]

def profileG1 (p : List Nat) : Nat :=
  p.zipWith (fun n i => n * [0,0,0,1,2,3,1,2,2][i]!) (List.range p.length) |>.sum

def profileG2 (p : List Nat) : Nat :=
  p.zipWith (fun n i => n * [0,0,0,1,4,9,1,4,4][i]!) (List.range p.length) |>.sum

theorem length60_profiles_have_g1_lt_32_and_g2_eq_48 :
    ∀ p ∈ length60Profiles, profileG1 p < 32 ∧ profileG2 p = 48 := by
  intro p hp
  simp [length60Profiles] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem length60_profiles_excluded_by_support_bound :
    ∀ p ∈ length60Profiles, profileG2 p ≤ 46 → False := by
  intro p hp hsmall
  have h := length60_profiles_have_g1_lt_32_and_g2_eq_48 p hp
  omega


theorem signed_total_lower_bound (t : Int)
    (hlo : -60 <= t) (hmod : t % 16 = 12) : -52 <= t := by
  omega

theorem eB_lower_bound (t a0 : Int)
    (hlo : -60 <= t) (hmod : t % 16 = 12) (ha0 : 0 <= a0) :
    14 <= (164 + t) / 8 + 2 * a0 := by
  omega
