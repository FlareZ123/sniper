import GeneralPureSharp59Data

namespace GeneralPureSharp59
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem c4_32 : columnCover cert4[32]! = true := by decide
theorem s4_32 : stepCover cert4 4 cert4[32]! = true := by decide
theorem t4_32 : terminalCheck 4 cert4[32]! = true := by decide
#print axioms c4_32
#print axioms s4_32
#print axioms t4_32

end GeneralPureSharp59
