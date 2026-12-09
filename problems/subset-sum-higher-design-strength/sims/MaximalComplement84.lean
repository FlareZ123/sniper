import Std

namespace MaximalComplement84

-- Let q be the ceiling of gap/d. Only its lower-bound characterization
-- is needed: d*(q-1)<gap. The gap is a nonzero multiple of an odd h>=3,
-- so gap>=3 and gap cannot be 4.
theorem matched_margin (d gap q : Int) (hd : 3 <= d) (hg : 3 <= gap)
    (h4 : gap ≠ 4) (hq : 1 <= q) (hl : d*(q-1) < gap) :
    2*q < gap := by
  have hm := Int.mul_le_mul_of_nonneg_right hd (by omega : 0 <= q-1)
  by_cases hh : 5 <= gap
  · omega
  · have hg3 : gap = 3 := by omega
    subst gap
    omega

-- The single unmatched interval can lose at most one unit after deleting
-- the two endpoint contributions.
theorem extra_margin (d len q : Int) (hd : 3 <= d) (hn : 1 <= len)
    (hq : 1 <= q) (hl : d*(q-1) < len) :
    -1 <= len-2*q := by
  have hm := Int.mul_le_mul_of_nonneg_right hd (by omega : 0 <= q-1)
  omega

theorem negative_extra_only_one (d len q : Int) (hd : 3 <= d)
    (hn : 1 <= len) (hq : 1 <= q) (hl : d*(q-1) < len)
    (hneg : len-2*q < 0) : len = 1 := by
  have hm := Int.mul_le_mul_of_nonneg_right hd (by omega : 0 <= q-1)
  omega

-- For p=3 and d different from p, the only potentially marginal gap is 3.
theorem larger_margin (d gap q : Int) (hd : 5 <= d) (hg : 6 <= gap)
    (hq : 1 <= q) (hl : d*(q-1) < gap) : 2*q+2 <= gap := by
  have hm := Int.mul_le_mul_of_nonneg_right hd (by omega : 0 <= q-1)
  omega

-- The p=3 residual uses two indices separated by 9-3=6. No d>=5
-- odd prime (indeed no d>=5 other than 6) can divide their difference.
theorem exceptional_divisibility (d i j : Int) (hd : 5 <= d)
    (hodd : d % 2 = 1) (hgap : i-j=6)
    (hi : d ∣ i) (hj : d ∣ j) : False := by
  have h : d ∣ (6 : Int) := by
    rw [← hgap]
    exact Int.dvd_sub hi hj
  obtain ⟨a, ha⟩ := h
  have hapos : 0 < a := by
    by_cases hn : 0 < a
    · exact hn
    · have hb := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 <= d) (by omega : a <= 0)
      omega
  have hsmall : a < 2 := by
    by_cases hn : a < 2
    · exact hn
    · have hb := Int.mul_le_mul_of_nonneg_left (by omega : 2 <= a) (by omega : 0 <= d)
      omega
  have ha1 : a = 1 := by omega
  subst a
  omega

#print axioms matched_margin
#print axioms extra_margin
#print axioms negative_extra_only_one
#print axioms larger_margin
#print axioms exceptional_divisibility

end MaximalComplement84
