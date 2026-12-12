import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem repChunk5 : (List.range' 40 8).all (fun i => checkState (repCode i)) = true := by decide
#print axioms repChunk5
end NineBarrier36
