import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block18 : checkBlock 1801 38 = true := by decide +kernel
#print axioms block18
end Q12CentralSieve108
