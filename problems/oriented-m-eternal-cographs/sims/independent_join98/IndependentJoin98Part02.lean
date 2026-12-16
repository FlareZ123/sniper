import IndependentJoin98Base
namespace IndependentJoin98
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk02 : (chunk 0 2).all excluded = true := by decide
#print axioms chunk02
end IndependentJoin98
