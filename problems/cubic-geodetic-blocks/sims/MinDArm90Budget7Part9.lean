import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group9 : List Nat := [297, 304, 322, 324, 328, 330, 352, 360]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group9_all : group9.all verify = true := by decide
#print axioms group9_all
end MinDArm90Budget7
