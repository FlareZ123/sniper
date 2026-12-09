import Lean

namespace SplitMatroidExchangeDistance
namespace OrderedPairSwapCount

/-- Pair counting on six points gives 3h <= 15. If h = 5, the
point-incidence parity obstruction rules out equality. -/
theorem forbidden_triples_le_four
    (h : Nat)
    (hPairCount : 3 * h <= 15)
    (hNotFive : h != 5) :
    h <= 4 := by
  omega

/-- At most eight ordered three-exchange sequences are blocked by
each forbidden triple; at most four forbidden triples leave at least
four of the 36 sequences unblocked. -/
theorem surviving_exchange_sequences
    (h : Nat)
    (hBound : h <= 4) :
    36 - 8 * h >= 4 := by
  omega

/-- The arithmetic conclusion of the 36-sequence count. -/
theorem blocked_sequences_strictly_less_than_all
    (h : Nat)
    (hBound : h <= 4) :
    8 * h < 36 := by
  omega

end OrderedPairSwapCount
end SplitMatroidExchangeDistance
