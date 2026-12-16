import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem table5 : checkTablesAt 5 = true := by decide
theorem table6 : checkTablesAt 6 = true := by decide
theorem table7 : checkTablesAt 7 = true := by decide
theorem table8 : checkTablesAt 8 = true := by decide
#print axioms table5
#print axioms table6
#print axioms table7
#print axioms table8
end NineBarrier36
