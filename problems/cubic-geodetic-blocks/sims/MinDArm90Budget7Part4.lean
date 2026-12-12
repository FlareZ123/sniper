import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group4 : List Nat := [67, 69, 70, 71, 74, 82, 88, 90]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group4_all : group4.all verify = true := by decide
#print axioms group4_all
end MinDArm90Budget7
