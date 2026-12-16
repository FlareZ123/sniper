import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group13 : List Nat := [594, 608, 609, 644, 648, 656, 660, 672]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group13_all : group13.all verify = true := by decide
#print axioms group13_all
end MinDArm90Budget7
