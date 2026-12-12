import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group14 : List Nat := [676, 704, 720, 736, 770, 776, 784, 792]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group14_all : group14.all verify = true := by decide
#print axioms group14_all
end MinDArm90Budget7
