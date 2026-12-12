import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem repChunk0 : (List.range' 0 8).all (fun i => checkState (repCode i)) = true := by decide
#print axioms repChunk0
end NineBarrier36
