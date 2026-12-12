import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group6 : List Nat := [142, 145, 148, 149, 161, 162, 164, 165]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group6_all : group6.all verify = true := by decide
#print axioms group6_all
end MinDArm90Budget7
