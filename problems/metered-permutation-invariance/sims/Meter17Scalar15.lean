import Std

-- Exact scalar inequalities on independently replayable native transfer logs.
-- These are not a formalization of the queue-transfer or mass algorithm.

theorem lower_growth_15347 :
  9483 * (15347 : Nat)^10 < 747312106590 * 9203 * 1000^10 := by decide

theorem finite24 : (44358825997701103377177894109 : Nat) < 45627006207601002054157876368 := by decide

theorem finite27 : (1081703223638133027920395403213 : Nat) < 1119212295834179225383659225216 := by decide

theorem finite30 : (51564188196335112056334867330294521 : Nat) < 51858376147063469898224475432613632 := by decide

#print axioms lower_growth_15347
#print axioms finite24
#print axioms finite27
#print axioms finite30
