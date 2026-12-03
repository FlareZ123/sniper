import Std

namespace OddGroupParityAgent2

-- A row of nonnegative matching multiplicities indexed by the cross colours
-- incident with one group. Every entry contributes absolute error from 1.
def dev (x : Nat) : Nat := if x = 0 then 1 else x - 1

def rowError (xs : List Nat) : Nat := (xs.map dev).sum

theorem sum_eq_length_of_zero_error (xs : List Nat) (h : rowError xs = 0) :
    xs.sum = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp [rowError, List.sum_cons] at h
    have hx : dev x = 0 := by omega
    have ht : rowError xs = 0 := by simpa [rowError] using (show (xs.map dev).sum = 0 by omega)
    have he : x = 1 := by
      unfold dev at hx
      split at hx <;> omega
    simp [he, ih ht]
    omega

theorem odd_sum_even_length_forces_error (xs : List Nat)
    (hodd : xs.sum % 2 = 1) (heven : xs.length % 2 = 0) :
    1 ≤ rowError xs := by
  by_cases hz0 : rowError xs = 0
  · have hz := hz0
    have heq := sum_eq_length_of_zero_error xs hz
    omega
  · omega

-- Sum the row errors over all groups with odd residual degree.
-- `rows` contains exactly those groups. Each bad cross colour is counted at
-- most twice across these rows; this incidence inequality is the only
-- graph-specific counting hypothesis of the arithmetic kernel.
theorem sum_errors_ge_length (rows : List (List Nat))
    (h : ∀ xs ∈ rows, xs.sum % 2 = 1 ∧ xs.length % 2 = 0) :
    rows.length ≤ (rows.map rowError).sum := by
  induction rows with
  | nil => simp
  | cons xs rows ih =>
    have hx := h xs (by simp)
    have hr : ∀ ys ∈ rows, ys.sum % 2 = 1 ∧ ys.length % 2 = 0 := by
      intro ys hy
      exact h ys (by simp [hy])
    have h1 := odd_sum_even_length_forces_error xs hx.1 hx.2
    have h2 := ih hr
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    omega

theorem parity_lower_bound (s crossError totalError : Nat) (rows : List (List Nat))
    (hrows : rows.length = s - 1)
    (hpar : ∀ xs ∈ rows, xs.sum % 2 = 1 ∧ xs.length % 2 = 0)
    (hinc : (rows.map rowError).sum ≤ 2 * crossError)
    (htotal : crossError ≤ totalError) :
    s - 1 ≤ 2 * totalError := by
  have h := sum_errors_ge_length rows hpar
  omega

-- Equal total counts force even L1 error, which strengthens the lower bound
-- to 2 ceil((s-1)/4) = 2 floor((s+1)/4) for odd s.
theorem rounded_lower_bound (s f : Nat) (hs : s % 2 = 1)
    (hf : f % 2 = 0) (h : s - 1 ≤ 2 * f) :
    2 * ((s+1)/4) ≤ f := by omega

#print axioms parity_lower_bound
#print axioms rounded_lower_bound

end OddGroupParityAgent2
