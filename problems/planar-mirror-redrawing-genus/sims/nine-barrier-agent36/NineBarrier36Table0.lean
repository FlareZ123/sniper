import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem table0 : checkTablesAt 0 = true := by decide
theorem table1 : checkTablesAt 1 = true := by decide
theorem table2 : checkTablesAt 2 = true := by decide
theorem table3 : checkTablesAt 3 = true := by decide
theorem table4 : checkTablesAt 4 = true := by decide
#print axioms table0
#print axioms table1
#print axioms table2
#print axioms table3
#print axioms table4
end NineBarrier36
