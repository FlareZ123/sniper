import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk5 : (List.range' 500 74).all checkCode = true := by decide
#print axioms coverChunk5
end NineBarrier36
