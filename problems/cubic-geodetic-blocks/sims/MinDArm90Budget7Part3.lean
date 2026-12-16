import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group3 : List Nat := [35, 37, 41, 44, 45, 49, 50, 51]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group3_all : group3.all verify = true := by decide
#print axioms group3_all
end MinDArm90Budget7
