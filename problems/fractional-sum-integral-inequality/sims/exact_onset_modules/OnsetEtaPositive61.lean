import OnsetPowersA61
import OnsetPowersB61
import OnsetPowersC61
import OnsetPowersD61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ExactOnset61

def etaPositiveValue : Interval := ⟨(70042500079922679771089242111312417614476528266170190558308245361165384114363 : Int), (70042500079922679771089242111312417614816810633091129022557200443052143780207 : Int), true⟩

theorem eta_positive : eulerEta powersA false = etaPositiveValue := by
  unfold powersA
  rw [chunk_a_A, chunk_a_B, chunk_a_C, chunk_a_D]
  decide +kernel

end ExactOnset61
