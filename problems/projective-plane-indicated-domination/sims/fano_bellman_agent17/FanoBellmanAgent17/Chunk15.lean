import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_120 : checkChunk 15360 128 = true := by decide +kernel
theorem chunk_121 : checkChunk 15488 128 = true := by decide +kernel
theorem chunk_122 : checkChunk 15616 128 = true := by decide +kernel
theorem chunk_123 : checkChunk 15744 128 = true := by decide +kernel
theorem chunk_124 : checkChunk 15872 128 = true := by decide +kernel
theorem chunk_125 : checkChunk 16000 128 = true := by decide +kernel
theorem chunk_126 : checkChunk 16128 128 = true := by decide +kernel
theorem chunk_127 : checkChunk 16256 128 = true := by decide +kernel

#check chunk_127
end FanoGameCertificateAgent17
