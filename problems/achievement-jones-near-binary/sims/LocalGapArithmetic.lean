import Std

/-! Integer-scaled supporting lemmas for the constant-window and weighted
shell near-binary achievement-set proof. Real analysis is in the manuscript. -/
namespace LocalGapArithmetic

-- A long hull meeting the test interval contains one of its endpoints.
theorem endpoint_cover (a b u v : Int)
    (_hab : a <= b) (_huv : u <= v)
    (hlen : b-a <= v-u) (hmeet1 : u <= b) (hmeet2 : a <= v) :
    (u <= a /\ a <= v) \/ (u <= b /\ b <= v) := by omega

-- The half-open integer digit interval obtained by borrowing one unit.
-- Here s=2^k is even and >=4.  The allowable block digits are even in
-- [0,s-2] or odd in [s-1,2*s-3].
def goodDigit (s d : Int) : Prop :=
    (0 <= d /\ d <= s-2 /\ d % 2 = 0) \/
    (s-1 <= d /\ d <= 2*s-3 /\ d % 2 = 1)

theorem direct_or_borrow (s r : Int) (hs : 4 <= s) (he : s % 2 = 0)
    (hr : 0 <= r) (hr' : r < s) :
    goodDigit s r \/ goodDigit s (r+s) := by
  unfold goodDigit
  omega

theorem borrow_value (q r s : Int) :
    q*s+r = (q-1)*s+(r+s) := by grind

-- Given lower/upper adjacent prefix digit values, extending the radix
-- retains the full consecutive interval from (lo+1)*s-1 through
-- (hi+1)*s-1. The endpoint case uses digit s-1 directly.
theorem bottom_digit (s : Int) (hs : 4 <= s) (he : s % 2 = 0) :
    goodDigit s (s-1) := by unfold goodDigit; omega

theorem radix_extension (lo hi s q r : Int) (hs : 4 <= s)
    (_hlo : lo <= hi) (hr : 0 <= r) (hr' : r < s)
    (h1 : (lo+1)*s-1 <= q*s+r) (h2 : q*s+r <= (hi+1)*s-1) :
    lo <= q /\ q <= hi /\ (q = lo -> r = s-1) := by
  constructor
  · by_cases hn : lo <= q
    · exact hn
    · have hl : q <= lo-1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hl (by omega : 0 <= s)
      grind
  constructor
  · by_cases hn : q <= hi
    · exact hn
    · have hh : hi+1 <= q := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hh (by omega : 0 <= s)
      grind
  · intro hq
    subst q
    grind

-- Once a hull has at most k-1 possible labels, counting the two
-- endpoints bounds the number of labels intersecting the test interval.
theorem endpoint_count (k l r overlap : Nat) (hk : 0 < k)
    (hl : l < k) (hr : r < k) (ho : overlap <= l+r) :
    overlap <= 2*(k-1) := by omega

end LocalGapArithmetic

#print axioms LocalGapArithmetic.endpoint_cover
#print axioms LocalGapArithmetic.direct_or_borrow
#print axioms LocalGapArithmetic.borrow_value
#print axioms LocalGapArithmetic.bottom_digit
#print axioms LocalGapArithmetic.radix_extension
#print axioms LocalGapArithmetic.endpoint_count
