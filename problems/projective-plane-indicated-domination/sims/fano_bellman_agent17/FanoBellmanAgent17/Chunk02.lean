import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_016 : checkChunk 2048 128 = true := by decide +kernel
theorem chunk_017 : checkChunk 2176 128 = true := by decide +kernel
theorem chunk_018 : checkChunk 2304 128 = true := by decide +kernel
theorem chunk_019 : checkChunk 2432 128 = true := by decide +kernel
theorem chunk_020 : checkChunk 2560 128 = true := by decide +kernel
theorem chunk_021 : checkChunk 2688 128 = true := by decide +kernel
theorem chunk_022 : checkChunk 2816 128 = true := by decide +kernel
theorem chunk_023 : checkChunk 2944 128 = true := by decide +kernel

#check chunk_023
end FanoGameCertificateAgent17
