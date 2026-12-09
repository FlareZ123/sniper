import Q12CentralSieve108
open Q12CentralSieve108
namespace Q12CentralSieve108
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem block12 : checkBlock 1201 100 = true := by decide +kernel
#print axioms block12
theorem block13 : checkBlock 1301 100 = true := by decide +kernel
#print axioms block13
theorem block14 : checkBlock 1401 100 = true := by decide +kernel
#print axioms block14
end Q12CentralSieve108
