import IndependentJoin98Base
namespace IndependentJoin98
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk00 : (chunk 0 0).all excluded = true := by decide
#print axioms chunk00
end IndependentJoin98
