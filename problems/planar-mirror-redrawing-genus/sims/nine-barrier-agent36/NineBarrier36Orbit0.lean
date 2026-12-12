import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem orbitChunk0 : (List.range' 0 24).all checkOrbit = true := by decide
#print axioms orbitChunk0
end NineBarrier36
