import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group2 : List Nat := [23, 25, 26, 27, 28, 29, 30, 31]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group2_all : group2.all verify = true := by decide
#print axioms group2_all
end MinDArm90Budget7
