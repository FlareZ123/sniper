import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group8 : List Nat := [266, 267, 268, 276, 280, 284, 289, 296]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group8_all : group8.all verify = true := by decide
#print axioms group8_all
end MinDArm90Budget7
