import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block06 : checkBlock 601 100 = true := by decide +kernel
#print axioms block06
theorem block07 : checkBlock 701 100 = true := by decide +kernel
#print axioms block07
theorem block08 : checkBlock 801 100 = true := by decide +kernel
#print axioms block08
end Q12CentralSieve108
