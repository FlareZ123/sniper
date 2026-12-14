import Std
import Lean.Elab.Tactic.Omega
open Lean Elab Tactic
set_option warningAsError true

namespace FourNineStructural38

def hits (a d : Nat) : Nat := 1 + (2000 - a) / d

theorem hits_ge_eight_of_d_le_250 {a d : Nat}
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 223 ≤ d) (hd250 : d ≤ 250) :
    8 ≤ hits a d := by
  have hdpos : 0 < d := by omega
  have hmul : 7 * d ≤ 2000 - a := by omega
  have hdiv : 7 ≤ (2000 - a) / d := (Nat.le_div_iff_mul_le hdpos).2 hmul
  unfold hits
  omega

theorem hits_eq_eight_of_d_223_250 {a d : Nat}
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 223 ≤ d) (hd250 : d ≤ 250)
    (hnoNine : hits a d ≤ 8) : hits a d = 8 := by
  exact Nat.le_antisymm hnoNine (hits_ge_eight_of_d_le_250 ha had hd hd250)

theorem hits_ge_seven_of_d_le_285 {a d : Nat}
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 251 ≤ d) (hd285 : d ≤ 285) :
    7 ≤ hits a d := by
  have hdpos : 0 < d := by omega
  have hmul : 6 * d ≤ 2000 - a := by omega
  have hdiv : 6 ≤ (2000 - a) / d := (Nat.le_div_iff_mul_le hdpos).2 hmul
  unfold hits
  omega

theorem hits_le_eight_of_d_ge_251 {a d : Nat}
    (ha : 1 ≤ a) (hd : 251 ≤ d) : hits a d ≤ 8 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 7 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits
  omega

theorem hits_ge_six_of_d_le_333 {a d : Nat}
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 286 ≤ d) (hd333 : d ≤ 333) :
    6 ≤ hits a d := by
  have hdpos : 0 < d := by omega
  have hmul : 5 * d ≤ 2000 - a := by omega
  have hdiv : 5 ≤ (2000 - a) / d := (Nat.le_div_iff_mul_le hdpos).2 hmul
  unfold hits
  omega

theorem hits_le_seven_of_d_ge_286 {a d : Nat}
    (ha : 1 ≤ a) (hd : 286 ≤ d) : hits a d ≤ 7 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 6 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits
  omega

theorem hits_ge_five_of_d_le_374 {a d : Nat}
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 334 ≤ d) (hd374 : d ≤ 374) :
    5 ≤ hits a d := by
  have hdpos : 0 < d := by omega
  have hmul : 4 * d ≤ 2000 - a := by omega
  have hdiv : 4 ≤ (2000 - a) / d := (Nat.le_div_iff_mul_le hdpos).2 hmul
  unfold hits
  omega

theorem hits_le_six_of_d_ge_334 {a d : Nat}
    (ha : 1 ≤ a) (hd : 334 ≤ d) : hits a d ≤ 6 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 5 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits
  omega

theorem hits_le_six_of_d_375_399 {a d : Nat}
    (ha : 1 ≤ a) (hd : 375 ≤ d) (hd399 : d ≤ 399) : hits a d ≤ 6 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 5 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits
  omega

theorem hits_le_five_of_d_400_499 {a d : Nat}
    (ha : 1 ≤ a) (hd : 400 ≤ d) (hd499 : d ≤ 499) : hits a d ≤ 5 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 4 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits
  omega

theorem hits_eq_four_of_d_500 {a : Nat} (ha : 1 ≤ a) (had : a ≤ 500)
    (hge : 4 ≤ hits a 500) : hits a 500 = 4 := by
  have hdiv : (2000 - a) / 500 ≤ 3 := by
    apply (Nat.div_le_iff_le_mul (by omega)).2
    omega
  unfold hits at *
  omega

theorem hits_eq_four_of_d_ge_501 {a d : Nat}
    (ha : 1 ≤ a) (hd : 501 ≤ d) (hge : 4 ≤ hits a d) : hits a d = 4 := by
  have hdpos : 0 < d := by omega
  have hdiv : (2000 - a) / d ≤ 3 :=
    (Nat.div_le_iff_le_mul hdpos).2 (by omega)
  unfold hits at *
  omega

theorem mandatory_223_224_start_gt201 {a d : Nat}
    (ha : 1 ≤ a) (hd : 223 ≤ d) (hd224 : d ≤ 224)
    (h8 : hits a d = 8) : 201 < a := by
  have hdpos : 0 < d := by omega
  have hdivlt : (2000 - a) / d < 8 := by
    unfold hits at h8
    omega
  have hmul : 2000 - a < 8 * d :=
    (Nat.div_lt_iff_lt_mul hdpos).1 hdivlt
  omega

theorem mandatory_223_232_successor_gt374 {a d : Nat}
    (ha : 1 ≤ a) (hd : 223 ≤ d) (hd232 : d ≤ 232)
    (h8 : hits a d = 8) : 374 < a + d := by
  have hdpos : 0 < d := by omega
  have hdivlt : (2000 - a) / d < 8 := by
    unfold hits at h8
    omega
  have hmul : 2000 - a < 8 * d :=
    (Nat.div_lt_iff_lt_mul hdpos).1 hdivlt
  omega

theorem at_most_one_child_le374 {a d x y j k : Nat}
    (ha : 1 ≤ a) (hd : 201 ≤ d)
    (hj : 1 ≤ j) (hk : 1 ≤ k)
    (hx : x = a + j * d) (hy : y = a + k * d)
    (hx374 : x ≤ 374) (hy374 : y ≤ 374) : x = y := by
  have hjlt : j < 2 := by
    by_cases hj2 : 2 ≤ j
    · have hm : 2 * d ≤ j * d := Nat.mul_le_mul_right d hj2
      omega
    · omega
  have hklt : k < 2 := by
    by_cases hk2 : 2 ≤ k
    · have hm : 2 * d ≤ k * d := Nat.mul_le_mul_right d hk2
      omega
    · omega
  have hj1 : j = 1 := by omega
  have hk1 : k = 1 := by omega
  have hx' : x = a + d := by simpa [hj1] using hx
  have hy' : y = a + d := by simpa [hk1] using hy
  omega

theorem roots_at_least_229 (roots children : Nat)
    (hpartition : roots + children = 374)
    (hchildren : children ≤ 145) : 229 ≤ roots := by omega

theorem optional_starts_at_most_374 (roots : Nat)
    (hroots : 229 ≤ roots) : 73 ≤ roots - 156 := by omega

theorem optional_starts_at_most_201 (roots : Nat)
    (hroots : roots = 201) : 47 ≤ roots - 154 := by omega

theorem list_sum_le_eight (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ 8) : xs.sum ≤ 8 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ 8 := h x (by simp)
      have ht : xs.sum ≤ 8 * xs.length := by
        apply ih
        intro y hy
        exact h y (by simp [hy])
      simp only [List.sum_cons, List.length_cons]
      omega

theorem list_sum_le_seven (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ 7) : xs.sum ≤ 7 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ 7 := h x (by simp)
      have ht : xs.sum ≤ 7 * xs.length := by
        apply ih
        intro y hy
        exact h y (by simp [hy])
      simp only [List.sum_cons, List.length_cons]
      omega

theorem list_sum_le_six (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ 6) : xs.sum ≤ 6 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ 6 := h x (by simp)
      have ht : xs.sum ≤ 6 * xs.length := by
        apply ih
        intro y hy
        exact h y (by simp [hy])
      simp only [List.sum_cons, List.length_cons]
      omega

theorem list_sum_le_five (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ 5) : xs.sum ≤ 5 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ 5 := h x (by simp)
      have ht : xs.sum ≤ 5 * xs.length := by
        apply ih
        intro y hy
        exact h y (by simp [hy])
      simp only [List.sum_cons, List.length_cons]
      omega

theorem mandatory_size_upper_from_lists
    (g251 g286 g334 : List Nat)
    (h251 : g251.length = 35)
    (h286 : g286.length = 48)
    (h334 : g334.length = 41)
    (hb251 : ∀ x ∈ g251, x ≤ 8)
    (hb286 : ∀ x ∈ g286, x ≤ 7)
    (hb334 : ∀ x ∈ g334, x ≤ 6) :
    28 * 8 + g251.sum + g286.sum + g334.sum ≤ 1086 := by
  have h1 := list_sum_le_eight g251 hb251
  have h2 := list_sum_le_seven g286 hb286
  have h3 := list_sum_le_six g334 hb334
  omega

theorem mid_capacity_upper_from_lists
    (six other : List Nat)
    (h6 : ∀ x ∈ six, x ≤ 6)
    (h5 : ∀ x ∈ other, x ≤ 5)
    (hcount : six.length ≤ 25) :
    six.sum + other.sum ≤ 5 * (six.length + other.length) + 25 := by
  have h1 := list_sum_le_six six h6
  have h2 := list_sum_le_five other h5
  omega

theorem mandatory_size_upper
    (s251 s286 s334 : Nat)
    (h251 : s251 ≤ 35 * 8)
    (h286 : s286 ≤ 48 * 7)
    (h334 : s334 ≤ 41 * 6) :
    28 * 8 + s251 + s286 + s334 ≤ 1086 := by
  omega

theorem exact_cover_capacity_cut
    (H m S Q : Nat)
    (hS : S ≤ 1086)
    (hQ : Q ≤ 5 * m + 25)
    (hcover : 2000 = 36 + S + 4 * H + Q) :
    853 ≤ 5 * m + 4 * H := by
  omega

theorem mid_rows_ge_97_when_H93
    (m : Nat) (hcut : 853 ≤ 5 * m + 4 * 93) : 97 ≤ m := by omega

theorem mid_rows_ge_96_when_H94
    (m : Nat) (hcut : 853 ≤ 5 * m + 4 * 94) : 96 ≤ m := by omega

theorem mid_rows_lower_bound
    (H m : Nat)
    (hH : H = 93 ∨ H = 94)
    (hcut : 853 ≤ 5 * m + 4 * H) :
    96 ≤ m := by
  rcases hH with hH | hH <;> omega

theorem mid_rows_plus_high_lower_bound
    (H m : Nat)
    (hH : H = 93 ∨ H = 94)
    (hcut : 853 ≤ 5 * m + 4 * H) :
    190 ≤ m + H := by
  rcases hH with hH | hH <;> omega

theorem total_selected_rows_lower_bound
    (H m : Nat)
    (hH : H = 93 ∨ H = 94)
    (hcut : 853 ≤ 5 * m + 4 * H) :
    346 ≤ 4 + 152 + m + H := by
  have h := mid_rows_plus_high_lower_bound H m hH hcut
  omega

end FourNineStructural38
