import Lean

namespace NandakumarCentralSkewAgent142

-- Exact rational filter witness. Start with m=3/10, u=4/5, v=3/8 and
-- H=2mu/(1+u^2), J=2mv/(1+v^2). Set a=23/40 and C=(1-a)^2+B.
-- The chosen a is deliberately not asserted to satisfy the full scalar
-- stationary compatibility equation: this is a counterexample to deriving
-- the new secant from the older necessary-filter inequalities alone.

-- Exact coordinates: H=12/41, J=72/365, Q=HJ=864/14965.
theorem q_coordinate_identity : 12 * 72 * 14965 = 864 * 41 * 365 := by decide

-- B=(H-J)^2=(1428/14965)^2=2039184/223951225.
theorem b_numerator_identity : 1428^2 = 2039184 := by decide
theorem b_denominator_identity : 14965^2 = 223951225 := by decide

-- C=(1-a)^2+B=2719383937/14332878400.
theorem c_coordinate_identity :
    2719383937 * (1600 * 223951225) =
      14332878400 * (289 * 223951225 + 2039184 * 1600) := by decide

-- The old sharp product test (2a+Q)^3 > 27Q passes.
theorem old_product_passes :
    (23 * 14965 + 864 * 20)^3 * 14965 >
      27 * 864 * (20 * 14965)^3 := by decide

-- The old height-product test 8a^3 > 27Q(1-a^2) also passes.
theorem old_height_product_passes :
    8 * 23^3 * 14965 * 1600 > 27 * 864 * 1071 * 40^3 := by decide

-- The chord cap (1-Q-C)^3 > 27QC passes, with 1-Q-C positive.
theorem chord_gap_positive : 10785989823 > 0 := by decide
theorem chord_product_passes :
    10785989823^3 * 14965 >
      27 * 864 * 2719383937 * 14332878400^2 := by decide

-- The symmetric endpoint root m_s of f(m)=a lies in (13/50,3/10),
-- since f(13/50)<23/40<f(3/10), f(x)=x(3-x)/(1+x).
theorem f_13_50_below_a :
    40 * 13 * 137 < 23 * 50 * 63 := by decide
theorem f_3_10_above_a : 40 * 81 > 23 * 130 := by decide

-- Therefore S(a)^2=4m_s^3/(1+m_s)^2 > 26/625 > J^2.
-- The sharp smaller-height envelope necessarily passes because it is >=S(a).
theorem symmetric_height_lower_bound_beats_J :
    26 * 365^2 > 625 * 72^2 := by decide

-- The root m0 of Q=4m^3/(1+m)^2 exceeds 287/1000.
theorem m0_lower_bracket :
    864 * 1000 * 1287^2 > 14965 * 4 * 287^3 := by decide

-- Thus a0=f(m0)>f(287/1000)>a.
theorem f_287_1000_above_a :
    40 * 287 * 2713 > 23 * 1000 * 1287 := by decide

-- The cube-root lambda=Q^(1/3) is greater than 3/8.
theorem lambda_lower_bracket : 864 * 512 > 14965 * 27 := by decide

theorem q_below_one : 864 < 14965 := by decide
theorem three_eighths_above_q : 3 * 14965 > 8 * 864 := by decide

-- Combining lambda>3/8 and a0>f(287/1000), the secant lower bound
-- already exceeds B=(H-J)^2 by this exact positive rational margin.
theorem skew_secant_strict_margin :
    37983 * 19303 * 223951225 >
      2039184 * 119720 * 643500 := by decide

-- The witness is synthetic scalar filter data, not a heptagon realization.
-- It demonstrates that the skew secant is a genuinely independent necessary
-- filter: product, height-product, chord, and smaller-height tests all pass.

end NandakumarCentralSkewAgent142
