import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_104 : checkChunk 13312 128 = true := by decide +kernel
theorem chunk_105 : checkChunk 13440 128 = true := by decide +kernel
theorem chunk_106 : checkChunk 13568 128 = true := by decide +kernel
theorem chunk_107 : checkChunk 13696 128 = true := by decide +kernel
theorem chunk_108 : checkChunk 13824 128 = true := by decide +kernel
theorem chunk_109 : checkChunk 13952 128 = true := by decide +kernel
theorem chunk_110 : checkChunk 14080 128 = true := by decide +kernel
theorem chunk_111 : checkChunk 14208 128 = true := by decide +kernel

#check chunk_111
end FanoGameCertificateAgent17
