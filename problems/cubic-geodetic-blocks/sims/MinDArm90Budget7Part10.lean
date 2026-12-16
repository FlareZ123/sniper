import MinDArm90Budget7Defs
namespace MinDArm90Budget7
def group10 : List Nat := [385, 388, 392, 396, 416, 417, 448, 452]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group10_all : group10.all verify = true := by decide
#print axioms group10_all
end MinDArm90Budget7
