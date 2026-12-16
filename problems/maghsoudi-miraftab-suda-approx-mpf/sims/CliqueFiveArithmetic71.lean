import Std

set_option warningAsError true
set_option maxHeartbeats 8000000

namespace CliqueFiveArithmetic71

/-- Exact denominator-cleared cubic expansion for the p >= 2 branch.
    This is only ring arithmetic; graph hypotheses do not occur here. -/
theorem five_cubic_expansion (e p i h : Int) :
    ((3 * e + p - i + h) - p - 1) *
        ((2 * e + 3 * p + 2 * h) * (2 * e + 3 * p + 2 * h)) -
      2 * (3 * e + p - i + h) *
        (e * (2 * e + 3 * p + 2 * h) + p * (2 * e - p - 2 * i)) =
    4 * (h * h * h) +
      4 * (4 * e - i + 3 * p - 1) * (h * h) +
      (4 * e * (3 * e - i - 2) + 2 * p * (17 * e - 4 * i) +
        p * (11 * p - 12)) * h +
      2 * (e * e) * (p - 2) +
      2 * i * p * (5 * e - 2 * i) +
      7 * (p * p) * (e - i) +
      p * (e - p) * (16 * p - 12) +
      (p * p) * (18 * p - 21) := by
  grind

/-- The expanded cubic is strictly positive in the required integer cone. -/
theorem five_cubic_positive (e p i h : Int)
    (hp : 2 <= p) (hpe : p <= e) (hi : 0 <= i)
    (hie : i <= e) (hh : 0 <= h) :
    0 < ((3 * e + p - i + h) - p - 1) *
        ((2 * e + 3 * p + 2 * h) * (2 * e + 3 * p + 2 * h)) -
      2 * (3 * e + p - i + h) *
        (e * (2 * e + 3 * p + 2 * h) + p * (2 * e - p - 2 * i)) := by
  have he0 : 0 <= e := by omega
  have hp0 : 0 <= p := by omega
  have hpp : 0 < p := by omega
  have hee : 0 <= e * e := Int.mul_nonneg he0 he0
  have hpsq : 0 <= p * p := Int.mul_nonneg hp0 hp0
  have hpsqp : 0 < p * p := Int.mul_pos hpp hpp
  have hhsq : 0 <= h * h := Int.mul_nonneg hh hh
  have hhcube : 0 <= h * h * h := Int.mul_nonneg hhsq hh
  have t0 : 0 <= 4 * (h * h * h) := Int.mul_nonneg (by omega) hhcube
  have t1 : 0 <= 4 * (4 * e - i + 3 * p - 1) * (h * h) :=
    Int.mul_nonneg (by omega) hhsq
  have c1 : 0 <= 4 * e * (3 * e - i - 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have c2 : 0 <= 2 * p * (17 * e - 4 * i) :=
    Int.mul_nonneg (by omega) (by omega)
  have c3 : 0 <= p * (11 * p - 12) :=
    Int.mul_nonneg hp0 (by omega)
  have t2 : 0 <= (4 * e * (3 * e - i - 2) +
      2 * p * (17 * e - 4 * i) + p * (11 * p - 12)) * h :=
    Int.mul_nonneg (by omega) hh
  have t3 : 0 <= 2 * (e * e) * (p - 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have tip : 0 <= 2 * i * p := Int.mul_nonneg (by omega) hp0
  have t4 : 0 <= 2 * i * p * (5 * e - 2 * i) :=
    Int.mul_nonneg tip (by omega)
  have t5 : 0 <= 7 * (p * p) * (e - i) :=
    Int.mul_nonneg (by omega) (by omega)
  have tep : 0 <= p * (e - p) := Int.mul_nonneg hp0 (by omega)
  have t6 : 0 <= p * (e - p) * (16 * p - 12) :=
    Int.mul_nonneg tep (by omega)
  have t7 : 0 < (p * p) * (18 * p - 21) :=
    Int.mul_pos hpsqp (by omega)
  rw [five_cubic_expansion]
  omega

/-- No integer m above the claimed threshold satisfies the necessary
    denominator-cleared split inequality. -/
theorem five_cubic_obstruction (e p i m : Int)
    (hp : 2 <= p) (hpe : p <= e) (hi : 0 <= i) (hie : i <= e)
    (hm : 3 * e + p - i <= m)
    (hbad :
      (m - p - 1) *
        ((2 * m - 4 * e + p + 2 * i) * (2 * m - 4 * e + p + 2 * i)) <=
      2 * m * (e * (2 * m - 4 * e + p + 2 * i) +
        p * (2 * e - p - 2 * i))) : False := by
  let h := m - (3 * e + p - i)
  have hh : 0 <= h := by dsimp [h]; omega
  have hmrep : m = 3 * e + p - i + h := by dsimp [h]; omega
  have hqrep : 2 * m - 4 * e + p + 2 * i = 2 * e + 3 * p + 2 * h := by
    omega
  have hpos := five_cubic_positive e p i h hp hpe hi hie hh
  rw [hqrep, hmrep] at hbad
  omega

/-- Conditional endpoint: the analytic graph proof supplies hsplit.
    This theorem does not claim that hsplit follows from graph data. -/
theorem five_from_pge2_endpoint (n m t e p i : Int)
    (hp : 2 <= p) (hpe : p <= e) (hi : 0 <= i) (hie : i <= e)
    (hn : n = m + t) (ht : t <= 2 * e - p + 1 - i)
    (hsplit : 3 * e + p - i <= m ->
      (m - p - 1) *
        ((2 * m - 4 * e + p + 2 * i) * (2 * m - 4 * e + p + 2 * i)) <=
      2 * m * (e * (2 * m - 4 * e + p + 2 * i) +
        p * (2 * e - p - 2 * i))) : n <= 5 * e - 2 * i := by
  by_cases hgood : n <= 5 * e - 2 * i
  · exact hgood
  · have hm : 3 * e + p - i <= m := by omega
    exact False.elim (five_cubic_obstruction e p i m hp hpe hi hie hm (hsplit hm))

/-- In the p=1 branch, a clean degree >=4 gives an impossible incidence bound. -/
theorem p_one_degree_four_impossible (e i m : Int)
    (he : 2 <= e) (hi : 0 <= i)
    (hm : 3 * e + 1 - i <= m)
    (hdegree : 3 * m <= 8 * e - 4 * i) : False := by
  omega

/-- The matching argument supplies the upper bound m <= 2e-i+2. -/
theorem p_one_matching_contradiction (e i m : Int)
    (he : 2 <= e) (hm : 3 * e + 1 - i <= m)
    (hmatching : m <= 2 * e - i + 2) : False := by
  omega

/-- Conditional p=1 endpoint, with the combinatorial matching conclusion explicit. -/
theorem five_from_matching_endpoint (n m t e i : Int)
    (he : 2 <= e) (hn : n = m + t) (ht : t <= 2 * e - i)
    (hmatching : 3 * e + 1 - i <= m -> m <= 2 * e - i + 2) :
    n <= 5 * e - 2 * i := by
  by_cases hgood : n <= 5 * e - 2 * i
  · exact hgood
  · have hm : 3 * e + 1 - i <= m := by omega
    exact False.elim (p_one_matching_contradiction e i m he hm (hmatching hm))

#print axioms five_cubic_expansion
#print axioms five_cubic_positive
#print axioms five_cubic_obstruction
#print axioms five_from_pge2_endpoint
#print axioms p_one_degree_four_impossible
#print axioms p_one_matching_contradiction
#print axioms five_from_matching_endpoint

end CliqueFiveArithmetic71
