import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group16 : List Nat := [960, 992]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group16_all : group16.all verify = true := by decide
#print axioms group16_all
end MinDArm90Budget7
