import Std

namespace MarginalInsertion122

/-- The two universal error bounds differ by this factored expression
(after multiplication by m). -/
theorem envelope_difference (m D s : Int) :
    m*(D-s)^2-D^2-(m*s^2-2*s*D) = (m-1)*D*(D-2*s) := by
  grind

/-- On s <= D <= 2s the feasible-schedule bound is at most
(1-4/m)s^2 for m >= 3, after multiplication by m. -/
theorem slack_interval_factor (m D s : Int) :
    (m-4)*s^2-(m*(D-s)^2-D^2) = (2*s-D)*((m-1)*D-2*s) := by
  grind

theorem slack_interval_bound (m D s : Int) (hm : 3 ≤ m) (hs : 0 ≤ s)
    (h1 : s ≤ D) (h2 : D ≤ 2*s) :
    m*(D-s)^2-D^2 ≤ (m-4)*s^2 := by
  have hD : 0 ≤ D := by omega
  have ha : 0 ≤ 2*s-D := by omega
  have hb : 0 ≤ (m-1)*D-2*s := by
    have h := Int.mul_nonneg (show 0 ≤ m-3 by omega) hD
    grind
  have hp := Int.mul_nonneg ha hb
  have hf := slack_interval_factor m D s
  omega

theorem direct_large_slack (m D s : Int) (hs : 0 ≤ s) (h : 2*s ≤ D) :
    m*s^2-2*s*D ≤ (m-4)*s^2 := by
  have hp := Int.mul_nonneg (show 0 ≤ 2*s by omega) (show 0 ≤ D-2*s by omega)
  grind

theorem two_machine_factor (D s : Int) :
    -s^2-(2*(D-s)^2-D^2) = (D-s)*(3*s-D) := by
  grind

theorem two_machine_small_slack (D s : Int) (_hs : 0 ≤ s)
    (h1 : s ≤ D) (h2 : D ≤ 2*s) :
    2*(D-s)^2-D^2 ≤ -s^2 := by
  have hp := Int.mul_nonneg (show 0 ≤ D-s by omega) (show 0 ≤ 3*s-D by omega)
  have hf := two_machine_factor D s
  omega

/-- When D >= 2s, the column schedule with two equal initial deficits
has error at least that of the row insertion; denominators cleared by 2m. -/
theorem column_row_difference (m D s : Int) :
    m*(D^2-2*D*s+2*s^2)-2*(D^2+m*s^2-2*s*D) = (m-2)*D*(D-2*s) := by
  grind

/-- Balanced radix 3 with digits in [-2,2] has no nonzero zero-sum
representation.  This is uniqueness at zero, not uniqueness of every
integer representation (the latter would be false with these digits). -/
def radix : List Int → Int
  | [] => 0
  | x :: xs => x+3*radix xs

theorem radix_zero (xs : List Int)
    (h : ∀ x ∈ xs, -2 ≤ x ∧ x ≤ 2) (hz : radix xs = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have he : a+3*radix as = 0 := hz
    have h0 : a = 0 := by omega
    have ht : radix as = 0 := by omega
    have hrest := ih (fun x hx => h x (by simp [hx])) ht
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using h0
    · exact hrest x hx

#print axioms envelope_difference
#print axioms slack_interval_factor
#print axioms slack_interval_bound
#print axioms direct_large_slack
#print axioms two_machine_factor
#print axioms two_machine_small_slack
#print axioms column_row_difference
#print axioms radix_zero
end MarginalInsertion122
