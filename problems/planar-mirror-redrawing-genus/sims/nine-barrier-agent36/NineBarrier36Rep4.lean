import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem repChunk4 : (List.range' 32 8).all (fun i => checkState (repCode i)) = true := by decide
#print axioms repChunk4
end NineBarrier36
