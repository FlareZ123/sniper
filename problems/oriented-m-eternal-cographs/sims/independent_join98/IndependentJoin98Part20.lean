import IndependentJoin98Base
namespace IndependentJoin98
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk20 : (chunk 2 0).all excluded = true := by decide
#print axioms chunk20
end IndependentJoin98
