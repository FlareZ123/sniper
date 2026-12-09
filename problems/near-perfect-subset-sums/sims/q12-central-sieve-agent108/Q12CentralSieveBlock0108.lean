import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block00 : checkBlock 1 100 = true := by decide +kernel
#print axioms block00
theorem block01 : checkBlock 101 100 = true := by decide +kernel
#print axioms block01
theorem block02 : checkBlock 201 100 = true := by decide +kernel
#print axioms block02
end Q12CentralSieve108
