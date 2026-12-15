import LoopyConverse5Core
namespace LoopyConverse5
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem smallValues0 : (smallComps 0).map (componentValue (smallBase 0)) = [194148,197968,194104] := by decide
theorem smallValues1 : (smallComps 1).map (componentValue (smallBase 1)) = [195328,193248,197644] := by decide
#print axioms smallValues0
#print axioms smallValues1
end LoopyConverse5
