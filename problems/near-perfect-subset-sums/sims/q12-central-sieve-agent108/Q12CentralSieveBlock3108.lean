import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block09 : checkBlock 901 100 = true := by decide +kernel
#print axioms block09
theorem block10 : checkBlock 1001 100 = true := by decide +kernel
#print axioms block10
theorem block11 : checkBlock 1101 100 = true := by decide +kernel
#print axioms block11
end Q12CentralSieve108
