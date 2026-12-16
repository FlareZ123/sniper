import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group15 : List Nat := [800, 816, 832, 834, 864, 896, 904, 928]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group15_all : group15.all verify = true := by decide
#print axioms group15_all
end MinDArm90Budget7
