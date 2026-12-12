import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem orbitChunk1 : (List.range' 24 24).all checkOrbit = true := by decide
#print axioms orbitChunk1
end NineBarrier36
