import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_112 : checkChunk 14336 128 = true := by decide +kernel
theorem chunk_113 : checkChunk 14464 128 = true := by decide +kernel
theorem chunk_114 : checkChunk 14592 128 = true := by decide +kernel
theorem chunk_115 : checkChunk 14720 128 = true := by decide +kernel
theorem chunk_116 : checkChunk 14848 128 = true := by decide +kernel
theorem chunk_117 : checkChunk 14976 128 = true := by decide +kernel
theorem chunk_118 : checkChunk 15104 128 = true := by decide +kernel
theorem chunk_119 : checkChunk 15232 128 = true := by decide +kernel

#check chunk_119
end FanoGameCertificateAgent17
