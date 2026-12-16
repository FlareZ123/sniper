import GeneralPureSharp59Data

namespace GeneralPureSharp59
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem c3_0 : columnCover cert3[0]! = true := by decide
theorem s3_0 : stepCover cert3 3 cert3[0]! = true := by decide
#print axioms c3_0
#print axioms s3_0

theorem c3_1 : columnCover cert3[1]! = true := by decide
theorem s3_1 : stepCover cert3 3 cert3[1]! = true := by decide
theorem t3_1 : terminalCheck 3 cert3[1]! = true := by decide
#print axioms c3_1
#print axioms s3_1
#print axioms t3_1

theorem c3_2 : columnCover cert3[2]! = true := by decide
theorem s3_2 : stepCover cert3 3 cert3[2]! = true := by decide
theorem t3_2 : terminalCheck 3 cert3[2]! = true := by decide
#print axioms c3_2
#print axioms s3_2
#print axioms t3_2

theorem c3_3 : columnCover cert3[3]! = true := by decide
theorem s3_3 : stepCover cert3 3 cert3[3]! = true := by decide
theorem t3_3 : terminalCheck 3 cert3[3]! = true := by decide
#print axioms c3_3
#print axioms s3_3
#print axioms t3_3

theorem c3_4 : columnCover cert3[4]! = true := by decide
theorem s3_4 : stepCover cert3 3 cert3[4]! = true := by decide
theorem t3_4 : terminalCheck 3 cert3[4]! = true := by decide
#print axioms c3_4
#print axioms s3_4
#print axioms t3_4

theorem c3_5 : columnCover cert3[5]! = true := by decide
theorem s3_5 : stepCover cert3 3 cert3[5]! = true := by decide
theorem t3_5 : terminalCheck 3 cert3[5]! = true := by decide
#print axioms c3_5
#print axioms s3_5
#print axioms t3_5

theorem c3_6 : columnCover cert3[6]! = true := by decide
theorem s3_6 : stepCover cert3 3 cert3[6]! = true := by decide
theorem t3_6 : terminalCheck 3 cert3[6]! = true := by decide
#print axioms c3_6
#print axioms s3_6
#print axioms t3_6

theorem c3_7 : columnCover cert3[7]! = true := by decide
theorem s3_7 : stepCover cert3 3 cert3[7]! = true := by decide
theorem t3_7 : terminalCheck 3 cert3[7]! = true := by decide
#print axioms c3_7
#print axioms s3_7
#print axioms t3_7

end GeneralPureSharp59
