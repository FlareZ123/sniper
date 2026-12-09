import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def qVals : List Nat := [1, 2, 3, 4, 5]
def pVals : List Nat := List.range 15

/-- All reduced-ratio numerator/denominator candidates after the analytic
    argument has bounded q by 5 and established 2q < p < 3q. -/
def admissiblePairs : List (Nat × Nat) :=
  qVals.flatMap fun q =>
    pVals.flatMap fun p =>
      if 2 * q < p && p < 3 * q then [(p, q)] else []

def explicitPairs : List (Nat × Nat) :=
  [(5, 2), (7, 3), (8, 3), (9, 4), (10, 4), (11, 4),
   (11, 5), (12, 5), (13, 5), (14, 5)]

theorem admissible_pairs_exact : admissiblePairs = explicitPairs := by decide

def allDNotDivisors : Bool :=
  admissiblePairs.all fun pq =>
    !(decide ((pq.1 ^ 2 - 4 * pq.2 ^ 2) ∣ 24))

theorem no_candidate_difference_divides_24 : allDNotDivisors = true := by decide

/-- The finite arithmetic obstruction used after the paper proof bounds
    q <= 5. The analytic argument supplies q <= 5 and d | 24. -/
theorem no_divisor_case (p q : Nat) (hq : q <= 5)
    (hpLo : 2 * q < p) (hpHi : p < 3 * q) :
    ¬ (p ^ 2 - 4 * q ^ 2) ∣ 24 := by
  have hp : p <= 14 := by omega
  interval_cases q <;> interval_cases p <;> norm_num at *

#print axioms admissible_pairs_exact
#print axioms no_candidate_difference_divides_24
#print axioms no_divisor_case
