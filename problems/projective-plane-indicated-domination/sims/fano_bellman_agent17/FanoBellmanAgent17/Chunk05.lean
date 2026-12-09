import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_040 : checkChunk 5120 128 = true := by decide +kernel
theorem chunk_041 : checkChunk 5248 128 = true := by decide +kernel
theorem chunk_042 : checkChunk 5376 128 = true := by decide +kernel
theorem chunk_043 : checkChunk 5504 128 = true := by decide +kernel
theorem chunk_044 : checkChunk 5632 128 = true := by decide +kernel
theorem chunk_045 : checkChunk 5760 128 = true := by decide +kernel
theorem chunk_046 : checkChunk 5888 128 = true := by decide +kernel
theorem chunk_047 : checkChunk 6016 128 = true := by decide +kernel

#check chunk_047
end FanoGameCertificateAgent17
