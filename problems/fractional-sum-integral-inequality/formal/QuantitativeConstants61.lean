import Std

/-!
Closed arithmetic support for four quantitative fractional-threshold proofs.

The 16 exported theorem groups cover all 64 named checks in:
  root_gap_constants61.py                 18 checks
  upper_gap_constants61.py                16 checks
  effective_onset_constants61.py          14 checks
  effective_asymptotic_constants61.py     16 checks

Chained Python comparisons are expanded into their separate propositions.
The six-term exponential lower bound retains every rational Taylor term.
All proofs use ordinary kernel reduction; no native_decide, external
oracle, custom axiom, or theorem about a real integral is used here.

These declarations certify only the displayed finite scalar formulas.
The integral, derivative, root-sign, and asymptotic bridges remain analytic.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuantitativeConstants61

/-- Root-gap checks 1--5: powers, exponential tangent, and last-cell moment. -/
theorem lower_beta_and_endpoint :
    (2 : Nat) ^ 8 * 4 ^ 7 < 9 ^ 7 ∧
    (2 : Nat) ^ 11 < 3 ^ 7 ∧
    (2 : Rat) < 1 + (3 : Rat) / 4 + ((3 : Rat) / 4) ^ 2 / 2 ∧
    ((20 : Rat) / 19) ^ 3 < (7 : Rat) / 6 ∧
    (49 : Rat) / 9 - (49 : Rat) / 100 = (4459 : Rat) / 900 := by
  decide +kernel

/-- Root-gap checks 6--10: error, main-term, and adjacent-index coefficients. -/
theorem lower_error_and_main_coefficients :
    ((176 : Rat) / 343) * ((4459 : Rat) / 1350) = (784784 : Rat) / 463050 ∧
    (784784 : Rat) / 463050 < 2 ∧
    ((11 : Rat) / 7) * ((21 : Rat) / 4) = (33 : Rat) / 4 ∧
    (23 : Rat) / 2 + (2 : Rat) / 3 = (73 : Rat) / 6 ∧
    (4 : Rat) / 3 + (2 : Rat) / 60 = (41 : Rat) / 30 ∧
    (41 : Rat) / 30 < (7 : Rat) / 5 ∧
    (120 : Rat) / 59 < (21 : Rat) / 10 := by
  decide +kernel

/-- Root-gap checks 11--14: coefficients in the exponent-derivative bound. -/
theorem lower_derivative_coefficients :
    ((73 : Rat) / 6) * ((21 : Rat) / 10) = (511 : Rat) / 20 ∧
    (33 : Rat) / 2 + (2 : Rat) / 5 = (169 : Rat) / 10 ∧
    (511 : Rat) / 20 < ((31 : Rat) / 10) * 11 ∧
    (511 : Rat) / 20 < ((41 : Rat) / 10) * 7 := by
  decide +kernel

/-- Root-gap checks 15--18: both exact increment margins and resulting gaps. -/
theorem lower_final_gaps :
    ((12 : Rat) / 35) * ((120 : Rat) / 121) - (1 : Rat) / 6
      = (881 : Rat) / 5082 ∧
    (1 : Rat) / 6 < (881 : Rat) / 5082 ∧
    (6 : Rat) * 20 * ((121 : Rat) / 120) = 121 ∧
    ((12 : Rat) / 35) * ((60 : Rat) / 61) - (1 : Rat) / 3
      = (5 : Rat) / 1281 ∧
    ((5 : Rat) / 1281) / (21 * ((61 : Rat) / 60))
      = (300 : Rat) / 1640961 ∧
    (1 : Rat) / 6000 < (300 : Rat) / 1640961 := by
  decide +kernel

/-- Upper-gap checks 1--4: global root margin and cell kernel powers. -/
theorem upper_cell_shift :
    (3 : Rat) / 8 < (2 : Rat) / 5 ∧
    ((21 : Rat) / 10) ^ 2 < 5 ∧
    (2 : Nat) ^ 18 < 6 ^ 7 ∧
    (6 : Rat) * ((21 : Rat) / 20) ^ 3 < 7 := by
  decide +kernel

/-- Upper-gap checks 5--8: error coefficients and the real-index power. -/
theorem upper_error_increment :
    (5 : Rat) * 7 * ((4 : Rat) / 7) / 6 = (10 : Rat) / 3 ∧
    ((176 : Rat) / 343) * ((10 : Rat) / 3) = (1760 : Rat) / 1029 ∧
    (1760 : Rat) / 1029 < 2 ∧
    (2 : Rat) / 7 + (3 : Rat) / 14 = (1 : Rat) / 2 ∧
    (7 : Nat) ^ 7 < 120 ^ 3 := by
  decide +kernel

/-- Upper-gap checks 9--12. The six exponential terms are written literally. -/
theorem upper_main_growth :
    (1 : Rat) / 2 + (1 : Rat) / 7 + (4 : Rat) / 833 = (1079 : Rat) / 1666 ∧
    (1079 : Rat) / 1666 < (2 : Rat) / 3 ∧
    (1 : Rat) + (5 : Rat) / 2
      + ((5 : Rat) / 2) ^ 2 / 2
      + ((5 : Rat) / 2) ^ 3 / 6
      + ((5 : Rat) / 2) ^ 4 / 24
      + ((5 : Rat) / 2) ^ 5 / 120 = (8963 : Rat) / 768 ∧
    (11 : Rat) < (8963 : Rat) / 768 ∧
    (100 : Nat) * 121 < 121 * 120 ∧
    ((5 : Rat) / 22) * ((11 : Rat) / 10) = (1 : Rat) / 4 := by
  decide +kernel

/-- Upper-gap checks 13--16: main term, derivative, and final strict gap. -/
theorem upper_derivative_and_gap :
    ((9 : Rat) / 4) * ((120 : Rat) / 121) ^ 2 = (32400 : Rat) / 14641 ∧
    (11 : Rat) / 5 < (32400 : Rat) / 14641 ∧
    (1 : Rat) + (2 : Rat) / (3 * 120) + (1 : Rat) / 5 = (217 : Rat) / 180 ∧
    (22 : Rat) / 5 - ((217 : Rat) / 180) * ((5 : Rat) / 11)
      = (7627 : Rat) / 1980 ∧
    (15 : Rat) / 4 < (7627 : Rat) / 1980 ∧
    ((4 : Rat) / 15) * ((2 : Rat) / 3 + (1 : Rat) / 240)
      = (161 : Rat) / 900 ∧
    (161 : Rat) / 900 < (1 : Rat) / 5 := by
  decide +kernel

/-- Onset checks 1--3: both arctangent polynomials and the first-cell tail. -/
theorem onset_pi_and_deficit :
    (4 : Rat) * ((1 : Rat) / 2 - (1 : Rat) / 24
      + (1 : Rat) / 3 - (1 : Rat) / 81) = (505 : Rat) / 162 ∧
    (31 : Rat) / 10 < (505 : Rat) / 162 ∧
    (4 : Rat) * ((1 : Rat) / 2 - (1 : Rat) / 24 + (1 : Rat) / 160
      + (1 : Rat) / 3 - (1 : Rat) / 81 + (1 : Rat) / 1215)
      = (6115 : Rat) / 1944 ∧
    (6115 : Rat) / 1944 < (63 : Rat) / 20 ∧
    ((7 : Rat) / 5) ^ 2 < 2 ∧
    (1250 : Rat) / 36288 < (1 : Rat) / 25 ∧
    (1 : Rat) / 25 + (1 : Rat) / 18 = (43 : Rat) / 450 := by
  decide +kernel

/-- Onset checks 4--6: beta logarithmic derivative and lower-test main term. -/
theorem onset_beta_and_lower_main :
    (2 : Nat) ^ 11 < 3 ^ 7 ∧
    ((3 : Rat) / 2) * ((3 : Rat) / 2 + (7 : Rat) / 3) = (23 : Rat) / 4 ∧
    ((1501 : Rat) / 1000) * ((63 : Rat) / 20) * ((4000 : Rat) / 3977)
      = (94563 : Rat) / 19885 ∧
    (94563 : Rat) / 19885 < (24 : Rat) / 5 := by
  decide +kernel

/-- Onset checks 7--9: lower-test error and the exact sum reaching one. -/
theorem onset_lower_error :
    ((43 : Rat) / 450) * ((500 : Rat) / 499) + (9167 : Rat) / 7350000
      = (1067222999 : Rat) / 11002950000 ∧
    (1067222999 : Rat) / 11002950000 < (1 : Rat) / 10 ∧
    ((51 : Rat) / 100) ^ 2 * ((151 : Rat) / 100)
      = (392751 : Rat) / 1000000 ∧
    (392751 : Rat) / 1000000 < (2 : Rat) / 5 ∧
    (24 : Rat) / 25 + (1 : Rat) / 25 = 1 := by
  decide +kernel

/-- Onset checks 10--14: upper test and the finite parameter cutoff. -/
theorem onset_upper_and_index :
    (100 : Rat) < ((8 : Rat) / 3) ^ 5 ∧
    (99 : Nat) ^ 2 < 9999 ∧
    ((3 : Rat) / 2) * ((9999 : Rat) / 10000) * ((89 : Rat) / 90)
      * ((31 : Rat) / 10 - (2 : Rat) / 99) = (27407461 : Rat) / 6000000 ∧
    (9 : Rat) / 2 < (27407461 : Rat) / 6000000 ∧
    ((2 : Rat) / 9) * ((9 : Rat) / 2) = 1 ∧
    (1 : Rat) / (100 * ((1 : Rat) / 1000) ^ 2) = 10000 ∧
    (10000 : Rat) < (1 : Rat) / (81 * ((1 : Rat) / 1000) ^ 2) := by
  decide +kernel

/-- Effective-asymptotic checks 1--4: exact continuous and deficit tails. -/
theorem asymptotic_continuous_remainder :
    ((20 : Rat) / 19) ^ 2 < (10 : Rat) / 9 ∧
    ((10 : Rat) / 9) * ((1 : Rat) / 7) / ((10 : Rat) / 7) = (1 : Rat) / 9 ∧
    ((10 : Rat) / 9) / ((5 : Rat) / 2) = (4 : Rat) / 9 ∧
    ((8 : Rat) / 231) * ((20 : Rat) / 19) = (160 : Rat) / 4389 ∧
    (160 : Rat) / 4389 < (1 : Rat) / 18 := by
  decide +kernel

/-- Effective-asymptotic checks 5--8: remainder size and coefficient derivative. -/
theorem asymptotic_error_and_derivative :
    (1 : Rat) / 9 + (4 : Rat) / 9 + (1 : Rat) / 18 = (11 : Rat) / 18 ∧
    (11 : Rat) / 18 < 1 ∧
    ((4 : Rat) / 7) * ((9167 : Rat) / 735) = (36668 : Rat) / 5145 ∧
    (36668 : Rat) / 5145 < 8 ∧
    ((2 : Rat) / 21) * (2 + (10 : Rat) / 3) = (32 : Rat) / 63 ∧
    (12 : Rat) / 77 + ((4 : Rat) / 7) * ((32 : Rat) / 63) + (6370 : Rat) / 1089
      = (37326 : Rat) / 5929 ∧
    (37326 : Rat) / 5929 < 7 := by
  decide +kernel

/-- Effective-asymptotic checks 9--12: root-error coefficients and log cutoff. -/
theorem asymptotic_root_error :
    ((23 : Rat) / 4) / (1 - (23 : Rat) / 3600) = (20700 : Rat) / 3577 ∧
    (20700 : Rat) / 3577 < 6 ∧
    (6 : Rat) / 81 + (7 : Rat) / 108 + (1 : Rat) / 150 = (131 : Rat) / 900 ∧
    ((1 : Rat) / 32 - (1 : Rat) / 81) * 8 = (49 : Rat) / 324 ∧
    (131 : Rat) / 900 < (49 : Rat) / 324 ∧
    (3 : Nat) ^ 8 < 10000 := by
  decide +kernel

/-- Effective-asymptotic checks 13--16: inverse staircase error constants. -/
theorem asymptotic_inverse_error :
    (10001 : Rat) / 320000 < (1 : Rat) / 31 ∧
    ((10001 : Rat) / 10000) / (18 * 100) < (1 : Rat) / 1000 ∧
    (1 : Rat) / 1000 < (8 : Rat) / 930 ∧
    (1 : Rat) / 81 + (1 : Rat) / 1000000 < (1 : Rat) / 64 ∧
    (1 : Rat) / 8 + (1 : Rat) / 9 = (17 : Rat) / 72 ∧
    (17 : Rat) / 72 < (1 : Rat) / 4 ∧
    ((1 : Rat) / 30) * ((1 : Rat) / 4) * 10 * 2 = (1 : Rat) / 6 := by
  decide +kernel

end QuantitativeConstants61

