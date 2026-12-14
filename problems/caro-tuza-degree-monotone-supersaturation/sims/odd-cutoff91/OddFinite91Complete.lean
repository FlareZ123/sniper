import OddFinite91Static1
import OddFinite91Static2
import OddFinite91Static3
import OddFinite91Static4
import OddFinite91Static5
import OddFinite91Dynamic

namespace OddFinite91
theorem staticCovered : Covers 250 600 StaticConclusion :=
  coverAppend covered_250_320 (coverAppend covered_320_390
    (coverAppend covered_390_460 (coverAppend covered_460_530 covered_530_600)))

theorem fullFiniteCoverage (k : Nat) (hlo : 200 ≤ k) (hhi : k < 600) :
    if k < 250 then DynamicConclusion k else StaticConclusion k := by
  by_cases hk : k < 250
  · simpa [hk] using covered_200_250 k hlo hk
  · simpa [hk] using staticCovered k (by omega) hhi

#print axioms fullFiniteCoverage
end OddFinite91
