import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block15 : checkBlock 1501 100 = true := by decide +kernel
#print axioms block15
theorem block16 : checkBlock 1601 100 = true := by decide +kernel
#print axioms block16
theorem block17 : checkBlock 1701 100 = true := by decide +kernel
#print axioms block17
end Q12CentralSieve108
