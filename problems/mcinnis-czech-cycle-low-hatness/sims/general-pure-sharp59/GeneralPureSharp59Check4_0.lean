import GeneralPureSharp59Data

namespace GeneralPureSharp59
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem c4_0 : columnCover cert4[0]! = true := by decide
theorem s4_0 : stepCover cert4 4 cert4[0]! = true := by decide
#print axioms c4_0
#print axioms s4_0

theorem c4_1 : columnCover cert4[1]! = true := by decide
theorem s4_1 : stepCover cert4 4 cert4[1]! = true := by decide
theorem t4_1 : terminalCheck 4 cert4[1]! = true := by decide
#print axioms c4_1
#print axioms s4_1
#print axioms t4_1

theorem c4_2 : columnCover cert4[2]! = true := by decide
theorem s4_2 : stepCover cert4 4 cert4[2]! = true := by decide
theorem t4_2 : terminalCheck 4 cert4[2]! = true := by decide
#print axioms c4_2
#print axioms s4_2
#print axioms t4_2

theorem c4_3 : columnCover cert4[3]! = true := by decide
theorem s4_3 : stepCover cert4 4 cert4[3]! = true := by decide
theorem t4_3 : terminalCheck 4 cert4[3]! = true := by decide
#print axioms c4_3
#print axioms s4_3
#print axioms t4_3

theorem c4_4 : columnCover cert4[4]! = true := by decide
theorem s4_4 : stepCover cert4 4 cert4[4]! = true := by decide
theorem t4_4 : terminalCheck 4 cert4[4]! = true := by decide
#print axioms c4_4
#print axioms s4_4
#print axioms t4_4

theorem c4_5 : columnCover cert4[5]! = true := by decide
theorem s4_5 : stepCover cert4 4 cert4[5]! = true := by decide
theorem t4_5 : terminalCheck 4 cert4[5]! = true := by decide
#print axioms c4_5
#print axioms s4_5
#print axioms t4_5

theorem c4_6 : columnCover cert4[6]! = true := by decide
theorem s4_6 : stepCover cert4 4 cert4[6]! = true := by decide
theorem t4_6 : terminalCheck 4 cert4[6]! = true := by decide
#print axioms c4_6
#print axioms s4_6
#print axioms t4_6

theorem c4_7 : columnCover cert4[7]! = true := by decide
theorem s4_7 : stepCover cert4 4 cert4[7]! = true := by decide
theorem t4_7 : terminalCheck 4 cert4[7]! = true := by decide
#print axioms c4_7
#print axioms s4_7
#print axioms t4_7

end GeneralPureSharp59
