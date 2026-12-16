import Lean
open Lean

def localSlack (p d : Int) : Int := 2 * (42 - 2*p + 5*d)

theorem local_slack_nonneg (p d : Int)
    (hp : 0 <= p) (hple : p <= 28) (hd : 0 <= d)
    (hcase2 : 22 <= p -> p <= 26 -> 2 <= d)
    (hcase3 : 27 <= p -> 3 <= d) :
    0 <= localSlack p d := by
  unfold localSlack
  by_cases h : p <= 21
  · omega
  · by_cases h' : p <= 26
    · have h22 : 22 <= p := by omega
      have hd' := hcase2 h22 h'
      omega
    · have h27 : 27 <= p := by omega
      have hd' := hcase3 h27
      omega

theorem local_slack_even (p d : Int) :
    ∃ z : Int, localSlack p d = 2*z := by
  exact ⟨42 - 2*p + 5*d, rfl⟩

theorem nine_set_slack_residue (pX TX S : Int)
    (hS : S = 36*2184 - 940*pX - 30*TX) : S % 10 = 4 := by
  omega

theorem nine_set_slack_ge_four (pX TX S : Int)
    (hS : S = 36*2184 - 940*pX - 30*TX)
    (hnonneg : 0 <= S) : 4 <= S := by
  omega

-- Exact integer consequences of the (m-1)-subset incidence recurrence
-- and the gcd congruence for S_m. Combinatorial incidence is documented
-- in the accompanying manuscript, not asserted by these arithmetic lemmas.
theorem lift10 (S p u : Int)
    (hS : S = 20 * (13104 - 94*p - 5*u))
    (hrec : 40 <= 3*S) : 20 <= S := by omega

theorem lift11 (S p u : Int)
    (hS : S = 10 * (72072 - 329*p - 15*u))
    (hrec : 220 <= 4*S) : 60 <= S := by omega

theorem lift12 (S p u : Int)
    (hS : S = 14 * (123552 - 376*p - 15*u))
    (hrec : 720 <= 5*S) : 154 <= S := by omega

theorem lift13 (S p u : Int)
    (hS : S = 56 * (66924 - 141*p - 5*u))
    (hrec : 2002 <= 6*S) : 336 <= S := by omega

theorem lift14 (S p u : Int)
    (hS : S = 48 + 120 * (62462 - 94*p - 3*u))
    (hrec : 4704 <= 7*S) : 768 <= S := by omega

theorem lift15 (S p u : Int)
    (hS : S = 30 * (468468 - 517*p - 15*u))
    (hrec : 11520 <= 8*S) : 1440 <= S := by omega

theorem lift16 (S p u : Int)
    (hS : S = 110 * (227136 - 188*p - 5*u))
    (hrec : 23040 <= 9*S) : 2640 <= S := by omega

theorem lift17 (S p u : Int)
    (hS : S = 44 * (965328 - 611*p - 15*u))
    (hrec : 44880 <= 10*S) : 4488 <= S := by omega

theorem lift18 (S p u : Int)
    (hS : S = 52 * (1336608 - 658*p - 15*u))
    (hrec : 80784 <= 11*S) : 7384 <= S := by omega

theorem lift19 (S p u : Int)
    (hS : S = 182 + 910 * (120931 - 47*p - u))
    (hrec : 140296 <= 12*S) : 12012 <= S := by omega

theorem mean19_reduction : 12012 * 323 = 77 * 50388 := by omega

theorem finite_correction_reduction :
    77 * 151810 = 11 * 323 * 3290 := by omega

theorem coefficient19_exact :
    8 * (79 * 151810 + 11 * 235) * 15181 =
      13612 * (3 * 235 * 151810) := by omega

theorem coefficient19_improves_previous :
    13612 * 8883 > 7964 * 15181 := by omega

#print axioms local_slack_nonneg
#print axioms local_slack_even
#print axioms nine_set_slack_residue
#print axioms nine_set_slack_ge_four
#print axioms lift10
#print axioms lift11
#print axioms lift12
#print axioms lift13
#print axioms lift14
#print axioms lift15
#print axioms lift16
#print axioms lift17
#print axioms lift18
#print axioms lift19
#print axioms mean19_reduction
#print axioms finite_correction_reduction
#print axioms coefficient19_exact
#print axioms coefficient19_improves_previous
