import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block03 : checkBlock 301 100 = true := by decide +kernel
#print axioms block03
theorem block04 : checkBlock 401 100 = true := by decide +kernel
#print axioms block04
theorem block05 : checkBlock 501 100 = true := by decide +kernel
#print axioms block05
end Q12CentralSieve108
