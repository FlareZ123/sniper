import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group1 : List Nat := [7, 11, 13, 14, 15, 19, 21, 22]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group1_all : group1.all verify = true := by decide
#print axioms group1_all
end MinDArm90Budget7
