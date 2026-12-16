import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk1 : (List.range' 100 100).all checkCode = true := by decide
#print axioms coverChunk1
end NineBarrier36
