import Q5FourAgent16Field
import Q5FourAgent16Batch0
import Q5FourAgent16Batch1
import Q5FourAgent16Batch2
import Q5FourAgent16Batch3
import Q5FourAgent16Batch4
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem projective_count : coeffs.length = 781 := by decide
def certs : List (List Nat) := cert0 ++ cert1 ++ cert2 ++ cert3 ++ cert4 ++ cert5 ++ cert6 ++ cert7 ++ cert8 ++ cert9 ++ cert10 ++ cert11 ++ cert12 ++ cert13 ++ cert14 ++ cert15 ++ cert16 ++ cert17 ++ cert18 ++ cert19 ++ cert20 ++ cert21 ++ cert22 ++ cert23 ++ cert24
theorem certificate_count : certs.length = 781 := by decide
def chunks : List (Nat × List (List Nat)) := [(0,cert0), (32,cert1), (64,cert2), (96,cert3), (128,cert4), (160,cert5), (192,cert6), (224,cert7), (256,cert8), (288,cert9), (320,cert10), (352,cert11), (384,cert12), (416,cert13), (448,cert14), (480,cert15), (512,cert16), (544,cert17), (576,cert18), (608,cert19), (640,cert20), (672,cert21), (704,cert22), (736,cert23), (768,cert24)]
theorem cover : (chunks.flatMap fun p => (coeffs.drop p.1).take p.2.length) = coeffs := by decide
theorem all_chunks_checked : (chunks.all fun p => checkChunk p.1 p.2) = true := by
  simp [chunks, chunk0, chunk1, chunk2, chunk3, chunk4, chunk5, chunk6, chunk7, chunk8, chunk9, chunk10, chunk11, chunk12, chunk13, chunk14, chunk15, chunk16, chunk17, chunk18, chunk19, chunk20, chunk21, chunk22, chunk23, chunk24]
#print axioms cover
#print axioms all_chunks_checked
end Q5FourAgent16
