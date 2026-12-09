import Lean

namespace ClonePeriod3

structure Row where
  w : Int
  slack : Int
  h : Int

def rowScore (d l : Int) (r : Row) : Int := (l * r.w + r.slack) / d

def rowsScore (d l : Int) (rs : List Row) : Int := (rs.map (rowScore d l)).sum

def periodWeight (rs : List Row) : Int := (rs.map Row.h).sum

theorem row_period (d L l q : Int) (r : Row) (hd : d ≠ 0)
    (hr : L * r.w = d * r.h) :
    rowScore d (l + q * L) r = rowScore d l r + q * r.h := by
  unfold rowScore
  rw [show (l + q * L) * r.w + r.slack =
    l * r.w + r.slack + (q * r.h) * d by
      calc
        _ = l * r.w + r.slack + q * (L * r.w) := by grind
        _ = _ := by rw [hr]; grind]
  exact Int.add_mul_ediv_right _ _ hd

theorem rows_period (d L l q : Int) (rs : List Row) (hd : d ≠ 0)
    (hr : ∀ r ∈ rs, L * r.w = d * r.h) :
    rowsScore d (l + q * L) rs = rowsScore d l rs + q * periodWeight rs := by
  induction rs with
  | nil => simp [rowsScore, periodWeight]
  | cons r rs ih =>
    have h1 := hr r (by simp)
    have h2 : ∀ r ∈ rs, L * r.w = d * r.h := fun r h => hr r (by simp [h])
    simp only [rowsScore, periodWeight, List.map_cons, List.sum_cons] at *
    rw [row_period d L l q r hd h1, ih h2, Int.mul_add]
    omega

theorem exclusive_period (a L l q s : Int) (ha : a ≠ 0) (b : Int)
    (hL : L = a * b) :
    (l + q * L + s) / a = (l + s) / a + q * b := by
  rw [show l + q * L + s = l + s + (q * b) * a by rw [hL]; grind]
  exact Int.add_mul_ediv_right _ _ ha

def unclamped (R d a l s : Int) (rs : List Row) : Int :=
  R - l + rowsScore d l rs + (l+s)/a

def clamped (R d a l s cap : Int) (rs : List Row) : Int :=
  R - l + rowsScore d l rs + min cap ((l+s)/a)

theorem unclamped_period (R d a L l q s b : Int) (rs : List Row)
    (hd : d ≠ 0) (ha : a ≠ 0) (hL : L = a*b)
    (hr : ∀ r ∈ rs, L*r.w = d*r.h) (hw : periodWeight rs + b = L) :
    unclamped R d a (l+q*L) s rs = unclamped R d a l s rs := by
  unfold unclamped
  rw [rows_period d L l q rs hd hr, exclusive_period a L l q s ha b hL]
  have he : q * periodWeight rs + q*b = q*L := by
    rw [← Int.mul_add, hw]
  omega

theorem reduced_period_dominates (R d a L l q s b cap : Int) (rs : List Row)
    (hd : d ≠ 0) (ha : a ≠ 0) (hL : L = a*b)
    (hr : ∀ r ∈ rs, L*r.w = d*r.h) (hw : periodWeight rs + b = L)
    (hcap : (l+s)/a ≤ cap) :
    clamped R d a (l+q*L) s cap rs ≤ clamped R d a l s cap rs := by
  have h := unclamped_period R d a L l q s b rs hd ha hL hr hw
  unfold clamped unclamped at *
  rw [Int.min_eq_right hcap]
  have hm := Int.min_le_right cap ((l+q*L+s)/a)
  omega

theorem no_clamp_reduced (a b l : Int) (ha : 0 < a) (hl : l < a*b) :
    l/a ≤ b-1 ∧ (l+1)/a ≤ b := by
  have h := Int.ediv_lt_of_lt_mul ha (show l < b*a by simpa [Int.mul_comm] using hl)
  have h2 := Int.ediv_le_of_le_mul ha (show l+1 ≤ b*a by rw [Int.mul_comm b a]; omega)
  omega

theorem spare_own_pure (a b l : Int) (ha : 0 < a) (hl : l < a*b-1) :
    (l+1)/a ≤ b-1 := by
  have h := Int.ediv_lt_of_lt_mul ha (show l+1 < b*a by rw [Int.mul_comm b a]; omega)
  omega

theorem terminal_row (d L : Int) (r : Row) (hd : 0 < d)
    (hr : L*r.w = d*r.h) (hw : 0 < r.w ∧ r.w < d)
    (ht : 0 ≤ r.slack ∧ r.slack < d) :
    rowScore d (L-1) r = r.h - (if r.slack < r.w then 1 else 0) := by
  unfold rowScore
  rw [show (L-1)*r.w+r.slack = r.slack-r.w+r.h*d by
    calc
      _ = L*r.w+(r.slack-r.w) := by grind
      _ = _ := by rw [hr]; grind]
  rw [Int.add_mul_ediv_right _ _ (by omega : d ≠ 0)]
  by_cases hb : r.slack < r.w
  · rw [ite_eq_left hb, Int.ediv_eq_neg_one_of_neg_of_le (by omega) (by omega)]
    omega
  · rw [ite_eq_right hb, Int.ediv_eq_zero_of_lt (by omega) (by omega)]
    omega

def badCount (rs : List Row) : Int :=
  (rs.map (fun r => if r.slack < r.w then (1 : Int) else 0)).sum

theorem terminal_rows (d L : Int) (rs : List Row) (hd : 0 < d)
    (hr : ∀ r ∈ rs, L*r.w = d*r.h ∧ 0 < r.w ∧ r.w < d ∧
      0 ≤ r.slack ∧ r.slack < d) :
    rowsScore d (L-1) rs = periodWeight rs - badCount rs := by
  induction rs with
  | nil => simp [rowsScore, periodWeight, badCount]
  | cons r rs ih =>
    have h := hr r (by simp)
    have h2 : ∀ r ∈ rs, L*r.w = d*r.h ∧ 0 < r.w ∧ r.w < d ∧ 0 ≤ r.slack ∧ r.slack < d :=
      fun r hh => hr r (by simp [hh])
    simp only [rowsScore, periodWeight, badCount, List.map_cons, List.sum_cons] at *
    rw [terminal_row d L r hd h.1 ⟨h.2.1,h.2.2.1⟩ h.2.2.2, ih h2]
    omega

theorem bad_nonnegative (rs : List Row) : 0 ≤ badCount rs := by
  induction rs with
  | nil => simp [badCount]
  | cons r rs ih =>
    simp only [badCount, List.map_cons, List.sum_cons] at *
    split <;> omega

theorem no_bad_iff (rs : List Row) : badCount rs = 0 ↔ ∀ r ∈ rs, r.w ≤ r.slack := by
  induction rs with
  | nil => simp [badCount]
  | cons r rs ih =>
    have hn := bad_nonnegative rs
    simp only [badCount, List.map_cons, List.sum_cons, List.mem_cons, forall_eq_or_imp] at *
    by_cases h : r.slack < r.w
    · rw [ite_eq_left h]
      constructor
      · omega
      · intro hh; omega
    · rw [ite_eq_right h]
      simp only [Int.zero_add]
      rw [ih]
      simp [show r.w ≤ r.slack by omega]

theorem terminal_equality (R d a L b : Int) (rs : List Row) (hd : 0 < d)
    (ha : 0 < a) (hL : L = a*b) (hw : periodWeight rs+b=L)
    (hr : ∀ r ∈ rs, L*r.w = d*r.h ∧ 0 < r.w ∧ r.w < d ∧ 0 ≤ r.slack ∧ r.slack < d)
    (he : R+1 ≤ clamped R d a (L-1) 1 b rs) :
    ∀ r ∈ rs, r.w ≤ r.slack := by
  have hb : L/a=b := by
    rw [hL, Int.mul_comm]
    exact Int.mul_ediv_cancel b (by omega)
  have hh : (L-1+1)/a=b := by rw [show L-1+1=L by omega, hb]
  unfold clamped at he
  rw [terminal_rows d L rs hd hr, hh, Int.min_self] at he
  have hn := bad_nonnegative rs
  exact (no_bad_iff rs).mp (by omega)

#print axioms row_period
#print axioms rows_period
#print axioms unclamped_period
#print axioms reduced_period_dominates
#print axioms no_clamp_reduced
#print axioms spare_own_pure
#print axioms terminal_row
#print axioms terminal_rows
#print axioms no_bad_iff
#print axioms terminal_equality
end ClonePeriod3
