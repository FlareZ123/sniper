import Std

namespace HighestComplement22

-- Scalar core: the analytic proof supplies the binomial inequalities and
-- exact periodic-error estimates. No imported mathematical axioms.
theorem large_d_margin (d : Nat) (hd : 7 <= d) :
    4 * (d - 1) < 5 * (d - 2) := by omega

theorem five_d_margin (h : Nat) (hh : 14 <= h) : 8 < h := by omega

theorem three_d_margin (h : Nat) (hh : 5 <= h) : 4 < h := by omega

theorem large_d_contradiction (d h c u n : Nat)
    (hd : 7 <= d) (hh : 5 <= h) (hu : 0 < u) (hn : 0 < n)
    (hc : (d - 2) * (n * u) <= 2 * c) :
    2 * (d - 1) * (n * u) < h * c := by
  have hz : 0 < n * u := Nat.mul_pos hn hu
  have h1 := Nat.mul_lt_mul_of_pos_right (large_d_margin d hd) hz
  have h2 := Nat.mul_le_mul_left 5 hc
  have h3 := Nat.mul_le_mul_right (2 * c) hh
  have h4 : 2 * (2 * (d - 1) * (n * u)) < 2 * (h * c) := by
    calc
      2 * (2 * (d - 1) * (n * u)) = (4 * (d - 1)) * (n * u) := by
        simp only [← Nat.mul_assoc]
      _ < (5 * (d - 2)) * (n * u) := h1
      _ = 5 * ((d - 2) * (n * u)) := by ac_rfl
      _ <= 5 * (2 * c) := h2
      _ <= h * (2 * c) := h3
      _ = 2 * (h * c) := by ac_rfl
  omega

theorem three_d_contradiction (h c u : Nat)
    (hh : 5 <= h) (hu : 0 < u) (hc : u <= c) : 4 * u < h * c := by
  calc
    4 * u < 5 * u := Nat.mul_lt_mul_of_pos_right (by decide) hu
    _ <= h * c := Nat.mul_le_mul hh hc

theorem five_d_contradiction (h c u n : Nat)
    (hh : 14 <= h) (hu : 0 < u) (hn : 0 < n) (hc : n * u <= c) :
    8 * (n * u) < h * c := by
  calc
    8 * (n * u) < 14 * (n * u) := Nat.mul_lt_mul_of_pos_right (by decide) (Nat.mul_pos hn hu)
    _ <= h * c := Nat.mul_le_mul hh hc

-- The one-term same-divisibility comparison only uses a strict interval
-- error bound. Express the gap using a positive denominator d.
theorem one_term_margin (d h : Nat) (hd : 5 <= d) (hh : 5 <= h) :
    2 * (d - 1) < (d - 2) * h := by
  have h1 : 2 * (d - 1) < 5 * (d - 2) := by omega
  exact Nat.lt_of_lt_of_le h1 (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left (d-2) hh)

-- Progression indices and Vandermonde split: q-J is between 1 and R-2
-- unless it equals 1. These are arithmetic side conditions, not a
-- formalization of Vandermonde or the Fourier formula.
theorem split_positive (d l q j : Nat) (hd : 3 <= d)
    (hq : 1 <= q) (hl : l = q \/ l = q + 1)
    (hj : d * j <= l) : j < q := by
  have h3 : 3 * j <= d * j := Nat.mul_le_mul_right j hd
  omega

theorem split_one (d l q j : Nat) (hd : 5 <= d)
    (hq : 1 <= q) (hl : l = q \/ l = q+1)
    (hj : d*j <= l) (he : q = j+1) : q = 1 := by
  have h5 : 5 * j <= d*j := Nat.mul_le_mul_right j hd
  omega

#print axioms large_d_margin
#print axioms large_d_contradiction
#print axioms three_d_contradiction
#print axioms five_d_contradiction
#print axioms one_term_margin
#print axioms split_positive
#print axioms split_one
end HighestComplement22
