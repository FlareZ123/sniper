import Lean

/-!
The arithmetic core of the order-13 two-deletion reduction.

For a 13-vertex system R, the planar-quartet deletion identity is
  sum_v p(R-v) = 9 p(R).
The preceding exact order-12 theorem gives p(R-v) <= 345.
A putative order-13 counterexample has p(R) >= 491.  If at most one
12-deletion had p >= 340, the deletion sum would be at most
345 + 12*339 = 4413, below 9*491 = 4419.
-/

theorem order13_counterexample_deletion_sum
    (p : Nat) (hp : 491 <= p) : 4419 <= 9 * p := by
  omega

theorem order13_one_high_bound_arithmetic :
    345 + 12 * 339 < 9 * 491 := by
  decide

theorem order13_at_most_one_high_sum
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 : Nat)
    (hcap : a0 <= 345)
    (hmax : a1 <= a0 ∧ a2 <= a0 ∧ a3 <= a0 ∧ a4 <= a0 ∧
      a5 <= a0 ∧ a6 <= a0 ∧ a7 <= a0 ∧ a8 <= a0 ∧
      a9 <= a0 ∧ a10 <= a0 ∧ a11 <= a0 ∧ a12 <= a0)
    (hno : (a0 < 340 ∨ a1 < 340) ∧ (a0 < 340 ∨ a2 < 340) ∧
      (a0 < 340 ∨ a3 < 340) ∧ (a0 < 340 ∨ a4 < 340) ∧
      (a0 < 340 ∨ a5 < 340) ∧ (a0 < 340 ∨ a6 < 340) ∧
      (a0 < 340 ∨ a7 < 340) ∧ (a0 < 340 ∨ a8 < 340) ∧
      (a0 < 340 ∨ a9 < 340) ∧ (a0 < 340 ∨ a10 < 340) ∧
      (a0 < 340 ∨ a11 < 340) ∧ (a0 < 340 ∨ a12 < 340))
    : a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12 <= 4413 := by
  rcases hno with ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12⟩
  by_cases h : a0 < 340
  · omega
  · rcases h1 with h0 | h1
    · omega
    · rcases h2 with h0 | h2
      · omega
      · rcases h3 with h0 | h3
        · omega
        · rcases h4 with h0 | h4
          · omega
          · rcases h5 with h0 | h5
            · omega
            · rcases h6 with h0 | h6
              · omega
              · rcases h7 with h0 | h7
                · omega
                · rcases h8 with h0 | h8
                  · omega
                  · rcases h9 with h0 | h9
                    · omega
                    · rcases h10 with h0 | h10
                      · omega
                      · rcases h11 with h0 | h11
                        · omega
                        · rcases h12 with h0 | h12
                          · omega
                          · omega

theorem order13_two_high_deletions
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 : Nat)
    (hsum : 4419 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12)
    (hcap : a0 <= 345)
    (hmax : a1 <= a0 ∧ a2 <= a0 ∧ a3 <= a0 ∧ a4 <= a0 ∧
      a5 <= a0 ∧ a6 <= a0 ∧ a7 <= a0 ∧ a8 <= a0 ∧
      a9 <= a0 ∧ a10 <= a0 ∧ a11 <= a0 ∧ a12 <= a0)
    : ¬ ((a0 < 340 ∨ a1 < 340) ∧ (a0 < 340 ∨ a2 < 340) ∧
      (a0 < 340 ∨ a3 < 340) ∧ (a0 < 340 ∨ a4 < 340) ∧
      (a0 < 340 ∨ a5 < 340) ∧ (a0 < 340 ∨ a6 < 340) ∧
      (a0 < 340 ∨ a7 < 340) ∧ (a0 < 340 ∨ a8 < 340) ∧
      (a0 < 340 ∨ a9 < 340) ∧ (a0 < 340 ∨ a10 < 340) ∧
      (a0 < 340 ∨ a11 < 340) ∧ (a0 < 340 ∨ a12 < 340)) := by
  intro hno
  have hb := order13_at_most_one_high_sum a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 hcap hmax hno
  omega


/-- The old order-10 bound omitted one of the ten deletion terms. -/
theorem old_order10_at_most_one_high_not_strict :
    6 * 144 <= 90 + 9 * 87 := by
  decide

/-- Corrected complete two-parent inequalities, counting all m deletions. -/
theorem high_chain_two_parent_cuts :
    4 + 5 * 3 < 2 * 10 ∧
    12 + 6 * 9 < 3 * 24 ∧
    26 + 7 * 23 < 4 * 48 ∧
    52 + 8 * 47 < 5 * 86 ∧
    90 + 9 * 85 < 6 * 144 ∧
    150 + 10 * 143 < 7 * 227 ∧
    230 + 11 * 226 < 8 * 340 ∧
    345 + 12 * 339 < 9 * 491 := by
  decide

/-- Exact average-deletion ceilings for the corrected cut vector. -/
theorem high_chain_largest_parent_ceilings :
    6 * 4 >= 2 * 10 ∧ 6 * 3 < 2 * 10 ∧
    7 * 11 >= 3 * 24 ∧ 7 * 10 < 3 * 24 ∧
    8 * 24 >= 4 * 48 ∧ 8 * 23 < 4 * 48 ∧
    9 * 48 >= 5 * 86 ∧ 9 * 47 < 5 * 86 ∧
    10 * 87 >= 6 * 144 ∧ 10 * 86 < 6 * 144 ∧
    11 * 145 >= 7 * 227 ∧ 11 * 144 < 7 * 227 ∧
    12 * 227 >= 8 * 340 ∧ 12 * 226 < 8 * 340 ∧
    13 * 340 >= 9 * 491 ∧ 13 * 339 < 9 * 491 := by
  decide
/-- Every order-11 system with p >= 226 has two order-10 deletions with p >= 144. -/
theorem order11_226_requires_two_order10_parents :
    150 + 10 * 143 < 7 * 226 := by
  decide

/-- Incidence ceilings: 26 (respectively 29) high 11-sets force 18 (20) high 10-sets. -/
theorem high_order11_incidence_ceilings :
    3 * 18 >= 2 * 26 ∧ 3 * 17 < 2 * 26 ∧
    3 * 20 >= 2 * 29 ∧ 3 * 19 < 2 * 29 := by
  decide

/-- The forced order-10 parents imply further order-9 incidence ceilings. -/
theorem high_order10_to_order9_incidence_ceilings :
    4 * 9 >= 2 * 18 ∧ 4 * 8 < 2 * 18 ∧
    4 * 10 >= 2 * 20 ∧ 4 * 9 < 2 * 20 := by
  decide

/-- The order-12 global cap follows by averaging the order-11 cap over deletions. -/
theorem order12_cap_from_order11 (p : Nat) (h : 8 * p <= 12 * 230) : p <= 345 := by
  omega

/-- The deletion-average maximum is itself in the preceding high family. -/
theorem high_chain_largest_parent_covers_previous_cut :
    4 >= 4 ∧ 11 >= 10 ∧ 24 >= 24 ∧ 48 >= 48 ∧
    87 >= 86 ∧ 145 >= 144 ∧ 227 >= 227 ∧ 340 >= 340 := by
  decide


/-- The order-14 deletion identity propagates the order-13 cap 490 exactly.
If all fourteen 13-point deletions have p<=490, then 10*p(R)<=14*490,
so the order-14 planar-quartet count is at most 686. -/
theorem order14_cap_from_order13_deletions
    (p d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 d10 d11 d12 d13 : Nat)
    (hdel : 10 * p = d0+d1+d2+d3+d4+d5+d6+d7+d8+d9+d10+d11+d12+d13)
    (h0 : d0 <= 490) (h1 : d1 <= 490) (h2 : d2 <= 490)
    (h3 : d3 <= 490) (h4 : d4 <= 490) (h5 : d5 <= 490)
    (h6 : d6 <= 490) (h7 : d7 <= 490) (h8 : d8 <= 490)
    (h9 : d9 <= 490) (h10 : d10 <= 490) (h11 : d11 <= 490)
    (h12 : d12 <= 490) (h13 : d13 <= 490) : p <= 686 := by
  omega

/-- C(14,4)-H(14)=1001-315=686: this is exactly Archdeacon's order-14 target. -/
theorem order14_planar_cap_is_archdeacon_target : 1001 - 315 = 686 := by
  decide


/-! Conditional next-stage route: if the sharp order-13 cap 490 is established,
then order 14 has cap 686 by deletion averaging. The following cuts would make
an exact two-parent search for a hypothetical order-15 counterexample (p>=925)
complete, conditional on those caps and on the same gluing engine. -/
/-- Strict two-parent inequalities for the proposed order-6 through order-15 chain. -/
theorem order15_chain_two_parent_cuts :
    4 + 5 * 3 < 2 * 10 ∧
    12 + 6 * 9 < 3 * 24 ∧
    26 + 7 * 23 < 4 * 47 ∧
    52 + 8 * 46 < 5 * 85 ∧
    90 + 9 * 84 < 6 * 142 ∧
    150 + 10 * 141 < 7 * 223 ∧
    230 + 11 * 222 < 8 * 335 ∧
    345 + 12 * 334 < 9 * 484 ∧
    490 + 13 * 483 < 10 * 678 ∧
    686 + 14 * 677 < 11 * 925 := by
  decide

/-- Exact average-deletion ceilings for the proposed order-15 chain. -/
theorem order15_chain_largest_parent_ceilings :
    6 * 4 >= 2 * 10 ∧ 6 * 3 < 2 * 10 ∧
    7 * 11 >= 3 * 24 ∧ 7 * 10 < 3 * 24 ∧
    8 * 24 >= 4 * 47 ∧ 8 * 23 < 4 * 47 ∧
    9 * 48 >= 5 * 85 ∧ 9 * 47 < 5 * 85 ∧
    10 * 86 >= 6 * 142 ∧ 10 * 85 < 6 * 142 ∧
    11 * 142 >= 7 * 223 ∧ 11 * 141 < 7 * 223 ∧
    12 * 224 >= 8 * 335 ∧ 12 * 223 < 8 * 335 ∧
    13 * 336 >= 9 * 484 ∧ 13 * 335 < 9 * 484 ∧
    14 * 485 >= 10 * 678 ∧ 14 * 484 < 10 * 678 ∧
    15 * 679 >= 11 * 925 ∧ 15 * 678 < 11 * 925 := by
  decide

/-- The order-15 counterexample threshold is one above the conjectured planar cap. -/
theorem order15_planar_cap_is_924 : 1365 - 441 = 924 := by
  decide
