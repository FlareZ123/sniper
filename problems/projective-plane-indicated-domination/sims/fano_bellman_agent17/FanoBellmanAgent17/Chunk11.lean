import FanoBellmanAgent17.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

theorem chunk_088 : checkChunk 11264 128 = true := by decide +kernel
theorem chunk_089 : checkChunk 11392 128 = true := by decide +kernel
theorem chunk_090 : checkChunk 11520 128 = true := by decide +kernel
theorem chunk_091 : checkChunk 11648 128 = true := by decide +kernel
theorem chunk_092 : checkChunk 11776 128 = true := by decide +kernel
theorem chunk_093 : checkChunk 11904 128 = true := by decide +kernel
theorem chunk_094 : checkChunk 12032 128 = true := by decide +kernel
theorem chunk_095 : checkChunk 12160 128 = true := by decide +kernel

#check chunk_095
end FanoGameCertificateAgent17
