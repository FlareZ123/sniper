import Std

/-!
# Arithmetic thresholds for the conditional six-line AP completion in C_49.

The accompanying manuscript supplies the additive-combinatorial arguments:
Cauchy--Davenport in F_5 and the C_49 multi-progression theorem. This file
checks the exact integer thresholds used in the one- and two-large-direction
cases. It does not formalize those group-theoretic inputs.
-/

theorem sixline_t1_small_mass_from_regularity
    (p1 p2 p3 p4 p5 m1 m2 m3 m4 m5 : Nat)
    (hm1 : 1 ≤ m1) (hm2 : 1 ≤ m2) (hm3 : 1 ≤ m3)
    (hm4 : 1 ≤ m4) (hm5 : 1 ≤ m5)
    (hc1 : m1 ≤ 4) (hc2 : m2 ≤ 4) (hc3 : m3 ≤ 4)
    (hc4 : m4 ≤ 4) (hc5 : m5 ≤ 4)
    (hr1 : p1 = 0 ∨ p1 + 1 ≤ m1)
    (hr2 : p2 = 0 ∨ p2 + 1 ≤ m2)
    (hr3 : p3 = 0 ∨ p3 + 1 ≤ m3)
    (hr4 : p4 = 0 ∨ p4 + 1 ≤ m4)
    (hr5 : p5 = 0 ∨ p5 + 1 ≤ m5)
    (hout : 8 ≤ p1 + p2 + p3 + p4 + p5) :
    11 ≤ m1 + m2 + m3 + m4 + m5 := by
  omega

theorem sixline_t1_projection_cauchy_davenport_threshold
    (small : Nat) (hSmall : 11 ≤ small) :
    5 ≤ small - 4 := by
  omega

theorem sixline_t1_large_progression_mass
    (E z small large : Nat)
    (hExcess : z + 7 ≤ E) (hSmall : small ≤ 20)
    (hTotal : large + small + z = 258 + E) :
    245 ≤ large := by
  omega

theorem sixline_t1_c49_sum_threshold
    (large : Nat) (hLarge : 245 ≤ large) :
    54 ≤ large / 5 + 5 := by
  omega

theorem sixline_t2_large_progression_mass
    (E z small a b : Nat)
    (hExcess : z + 8 ≤ E) (hSmall : small ≤ 16)
    (hTotal : a + b + small + z = 258 + E) :
    250 ≤ a + b := by
  omega

theorem sixline_t2_floor_sum_lower
    (a b : Nat) (hMass : 250 ≤ a + b) :
    49 ≤ a / 5 + b / 5 := by
  omega

theorem sixline_t2_low_case_residue_mass
    (E z small a b : Nat)
    (hExcess : z + 8 ≤ E)
    (hTotal : a + b + small + z = 258 + E)
    (hFloor : a / 5 + b / 5 = 49) :
    13 ≤ small := by
  omega

theorem sixline_t2_low_case_has_remainder
    (a b : Nat) (hMass : 250 ≤ a + b)
    (hFloor : a / 5 + b / 5 = 49) :
    5 ≤ a % 5 + b % 5 := by
  omega

theorem sixline_t2_high_case_c49_sum_threshold
    (qa qb : Nat) (hFloor : 50 ≤ qa + qb) :
    54 ≤ qa + qb + 4 := by
  omega

theorem sixline_t2_low_case_c49_sum_threshold
    (qa qb : Nat) (hFloor : qa + qb = 49) :
    54 ≤ qa + 1 + qb + 4 := by
  omega

theorem sixline_t2_projection_cauchy_davenport_threshold
    (small : Nat) (hSmall : 13 ≤ small) :
    5 ≤ small - 3 := by
  omega

#print axioms sixline_t1_small_mass_from_regularity
#print axioms sixline_t1_projection_cauchy_davenport_threshold
#print axioms sixline_t1_large_progression_mass
#print axioms sixline_t1_c49_sum_threshold
#print axioms sixline_t2_large_progression_mass
#print axioms sixline_t2_floor_sum_lower
#print axioms sixline_t2_low_case_residue_mass
#print axioms sixline_t2_low_case_has_remainder
#print axioms sixline_t2_high_case_c49_sum_threshold
#print axioms sixline_t2_low_case_c49_sum_threshold
#print axioms sixline_t2_projection_cauchy_davenport_threshold
