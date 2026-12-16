import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_032 : checkChunk 4096 128 = true := by decide +kernel
theorem chunk_033 : checkChunk 4224 128 = true := by decide +kernel
theorem chunk_034 : checkChunk 4352 128 = true := by decide +kernel
theorem chunk_035 : checkChunk 4480 128 = true := by decide +kernel
theorem chunk_036 : checkChunk 4608 128 = true := by decide +kernel
theorem chunk_037 : checkChunk 4736 128 = true := by decide +kernel
theorem chunk_038 : checkChunk 4864 128 = true := by decide +kernel
theorem chunk_039 : checkChunk 4992 128 = true := by decide +kernel

#check chunk_039
end FanoGameCertificateAgent17
