import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk2 : (List.range' 200 100).all checkCode = true := by decide
#print axioms coverChunk2
end NineBarrier36
