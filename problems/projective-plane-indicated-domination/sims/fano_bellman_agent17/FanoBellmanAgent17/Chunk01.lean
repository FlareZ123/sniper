import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_008 : checkChunk 1024 128 = true := by decide +kernel
theorem chunk_009 : checkChunk 1152 128 = true := by decide +kernel
theorem chunk_010 : checkChunk 1280 128 = true := by decide +kernel
theorem chunk_011 : checkChunk 1408 128 = true := by decide +kernel
theorem chunk_012 : checkChunk 1536 128 = true := by decide +kernel
theorem chunk_013 : checkChunk 1664 128 = true := by decide +kernel
theorem chunk_014 : checkChunk 1792 128 = true := by decide +kernel
theorem chunk_015 : checkChunk 1920 128 = true := by decide +kernel

#check chunk_015
end FanoGameCertificateAgent17
