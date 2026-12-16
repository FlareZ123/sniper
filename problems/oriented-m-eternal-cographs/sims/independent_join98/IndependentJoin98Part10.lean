import IndependentJoin98Base
namespace IndependentJoin98
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk10 : (chunk 1 0).all excluded = true := by decide
#print axioms chunk10
end IndependentJoin98
