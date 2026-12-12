import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem repChunk3 : (List.range' 24 8).all (fun i => checkState (repCode i)) = true := by decide
#print axioms repChunk3
end NineBarrier36
