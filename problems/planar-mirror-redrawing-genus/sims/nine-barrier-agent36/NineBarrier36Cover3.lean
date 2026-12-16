import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem coverChunk3 : (List.range' 300 100).all checkCode = true := by decide
#print axioms coverChunk3
end NineBarrier36
