import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group7 : List Nat := [194, 196, 198, 208, 224, 226, 259, 265]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group7_all : group7.all verify = true := by decide
#print axioms group7_all
end MinDArm90Budget7
