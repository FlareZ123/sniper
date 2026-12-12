import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group11 : List Nat := [480, 518, 521, 529, 530, 532, 534, 536]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group11_all : group11.all verify = true := by decide
#print axioms group11_all
end MinDArm90Budget7
