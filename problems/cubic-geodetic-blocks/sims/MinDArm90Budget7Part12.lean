import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group12 : List Nat := [537, 545, 548, 560, 561, 577, 578, 592]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group12_all : group12.all verify = true := by decide
#print axioms group12_all
end MinDArm90Budget7
