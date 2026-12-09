import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_048 : checkChunk 6144 128 = true := by decide +kernel
theorem chunk_049 : checkChunk 6272 128 = true := by decide +kernel
theorem chunk_050 : checkChunk 6400 128 = true := by decide +kernel
theorem chunk_051 : checkChunk 6528 128 = true := by decide +kernel
theorem chunk_052 : checkChunk 6656 128 = true := by decide +kernel
theorem chunk_053 : checkChunk 6784 128 = true := by decide +kernel
theorem chunk_054 : checkChunk 6912 128 = true := by decide +kernel
theorem chunk_055 : checkChunk 7040 128 = true := by decide +kernel

#check chunk_055
end FanoGameCertificateAgent17
