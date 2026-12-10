import IndependentJoin98Base
namespace IndependentJoin98
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk01 : (chunk 0 1).all excluded = true := by decide
#print axioms chunk01
end IndependentJoin98
