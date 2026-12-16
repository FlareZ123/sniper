import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_080 : checkChunk 10240 128 = true := by decide +kernel
theorem chunk_081 : checkChunk 10368 128 = true := by decide +kernel
theorem chunk_082 : checkChunk 10496 128 = true := by decide +kernel
theorem chunk_083 : checkChunk 10624 128 = true := by decide +kernel
theorem chunk_084 : checkChunk 10752 128 = true := by decide +kernel
theorem chunk_085 : checkChunk 10880 128 = true := by decide +kernel
theorem chunk_086 : checkChunk 11008 128 = true := by decide +kernel
theorem chunk_087 : checkChunk 11136 128 = true := by decide +kernel

#check chunk_087
end FanoGameCertificateAgent17
