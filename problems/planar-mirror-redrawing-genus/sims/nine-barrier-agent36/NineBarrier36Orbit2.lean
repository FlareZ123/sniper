import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem orbitChunk2 : (List.range' 48 24).all checkOrbit = true := by decide
#print axioms orbitChunk2
end NineBarrier36
