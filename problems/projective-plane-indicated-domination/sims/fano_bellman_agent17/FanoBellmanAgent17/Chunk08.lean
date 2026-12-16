import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_064 : checkChunk 8192 128 = true := by decide +kernel
theorem chunk_065 : checkChunk 8320 128 = true := by decide +kernel
theorem chunk_066 : checkChunk 8448 128 = true := by decide +kernel
theorem chunk_067 : checkChunk 8576 128 = true := by decide +kernel
theorem chunk_068 : checkChunk 8704 128 = true := by decide +kernel
theorem chunk_069 : checkChunk 8832 128 = true := by decide +kernel
theorem chunk_070 : checkChunk 8960 128 = true := by decide +kernel
theorem chunk_071 : checkChunk 9088 128 = true := by decide +kernel

#check chunk_071
end FanoGameCertificateAgent17
