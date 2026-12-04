import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_024 : checkChunk 3072 128 = true := by decide +kernel
theorem chunk_025 : checkChunk 3200 128 = true := by decide +kernel
theorem chunk_026 : checkChunk 3328 128 = true := by decide +kernel
theorem chunk_027 : checkChunk 3456 128 = true := by decide +kernel
theorem chunk_028 : checkChunk 3584 128 = true := by decide +kernel
theorem chunk_029 : checkChunk 3712 128 = true := by decide +kernel
theorem chunk_030 : checkChunk 3840 128 = true := by decide +kernel
theorem chunk_031 : checkChunk 3968 128 = true := by decide +kernel

#check chunk_031
end FanoGameCertificateAgent17
