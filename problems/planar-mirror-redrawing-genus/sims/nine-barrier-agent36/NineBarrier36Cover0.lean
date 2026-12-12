import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk0 : (List.range' 0 100).all checkCode = true := by decide
#print axioms coverChunk0
end NineBarrier36
