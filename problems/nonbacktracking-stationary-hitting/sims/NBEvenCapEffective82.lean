import Std
namespace NBEvenEffective82
/- Exact endpoint arithmetic only; graph-theoretic lemmas remain in manuscript. -/
theorem bulkGap : (1000000 : Int) * 1 < 9970 * 101 := by decide
#print axioms bulkGap
theorem bulkCut : (999984 : Int) * 1 < 4960075000 * 1 := by decide
#print axioms bulkCut
theorem bulkDiagonal : (333367 : Int) * 1000 < 1001 * 333328 := by decide
#print axioms bulkDiagonal
theorem highDiagonal : (6661500151 : Int) * 1 < 5 * 1659975100 := by decide
#print axioms highDiagonal
theorem defectBound : (14499 : Int) * 100000000 < 146679307 * 10000 := by decide
#print axioms defectBound
theorem metricBound : (14499 : Int) * 100000000 < 162899307 * 10000 := by decide
#print axioms metricBound
theorem deletionTrace : (29349 : Int) * 250 < 9 * 830000 := by decide
#print axioms deletionTrace
theorem deletionLoss : (997249 : Int) * 500 < 121 * 4150000 := by decide
#print axioms deletionLoss
theorem spectralLoss : (160087808436737 : Int) * 100 < 1 * 16471599000000000 := by decide
#print axioms spectralLoss
theorem mixedSmallK : (25000207 : Int) * 4 < 1 * 2000000000000 := by decide
#print axioms mixedSmallK
theorem mixedLargeK : (30029500003 : Int) * 1 < 1 * 500000000000 := by decide
#print axioms mixedLargeK
theorem singleSmallK : (163 : Int) * 3 < 2 * 3000000 := by decide
#print axioms singleSmallK
theorem singleLargeK : (1000100001 : Int) * 3 < 1 * 50000000000 := by decide
#print axioms singleLargeK
end NBEvenEffective82
