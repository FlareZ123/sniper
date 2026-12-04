import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_096 : checkChunk 12288 128 = true := by decide +kernel
theorem chunk_097 : checkChunk 12416 128 = true := by decide +kernel
theorem chunk_098 : checkChunk 12544 128 = true := by decide +kernel
theorem chunk_099 : checkChunk 12672 128 = true := by decide +kernel
theorem chunk_100 : checkChunk 12800 128 = true := by decide +kernel
theorem chunk_101 : checkChunk 12928 128 = true := by decide +kernel
theorem chunk_102 : checkChunk 13056 128 = true := by decide +kernel
theorem chunk_103 : checkChunk 13184 128 = true := by decide +kernel

#check chunk_103
end FanoGameCertificateAgent17
