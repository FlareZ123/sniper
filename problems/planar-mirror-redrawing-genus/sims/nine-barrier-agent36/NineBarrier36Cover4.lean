import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk4 : (List.range' 400 100).all checkCode = true := by decide
#print axioms coverChunk4
end NineBarrier36
