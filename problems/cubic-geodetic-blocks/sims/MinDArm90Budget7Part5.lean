import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group5 : List Nat := [97, 98, 99, 104, 133, 134, 138, 140]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group5_all : group5.all verify = true := by decide
#print axioms group5_all
end MinDArm90Budget7
