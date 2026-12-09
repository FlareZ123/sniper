import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_000 : checkChunk 0 128 = true := by decide +kernel
theorem chunk_001 : checkChunk 128 128 = true := by decide +kernel
theorem chunk_002 : checkChunk 256 128 = true := by decide +kernel
theorem chunk_003 : checkChunk 384 128 = true := by decide +kernel
theorem chunk_004 : checkChunk 512 128 = true := by decide +kernel
theorem chunk_005 : checkChunk 640 128 = true := by decide +kernel
theorem chunk_006 : checkChunk 768 128 = true := by decide +kernel
theorem chunk_007 : checkChunk 896 128 = true := by decide +kernel

#check chunk_007
end FanoGameCertificateAgent17
