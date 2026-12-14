import OnsetPowersA61
import OnsetPowersB61
import OnsetPowersC61
import OnsetPowersD61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ExactOnset61

def etaNegativeValue : Interval := ⟨(44013159587647579253037597353185109865835796882197099024815491984203976194453 : Int), (44013159587647579253037597353185109866176079249118037512440427162871898708497 : Int), true⟩

theorem eta_negative : eulerEta powersB true = etaNegativeValue := by
  unfold powersB
  rw [chunk_b_A, chunk_b_B, chunk_b_C, chunk_b_D]
  decide +kernel

end ExactOnset61
